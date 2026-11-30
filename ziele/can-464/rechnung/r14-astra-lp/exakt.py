"""HiGHS interface and exact (rational) post-processing.

* solve_lp(model): float LP feasibility (zero objective) with HiGHS.
* exact_point(model): exact vertex from the HiGHS basis, checked row by row with Fractions.
* farkas(model): exact Farkas certificate y (one weight per row) with
      y_i >= 0 on '<=' rows, y_i <= 0 on '>=' rows, y_i free on '==' rows,
      sum_i y_i A_ij >= 0 for every variable j (all variables are >= 0),
      sum_i y_i b_i = -1 < 0,
  obtained from a vertex of the Farkas LP and re-solved exactly from its basis.
* check_farkas(model, y): independent exact check of such a certificate.
"""
from fractions import Fraction as Fr

import highspy
import numpy as np

INF = highspy.kHighsInf


def _highs(ncol, collo, colhi, rows, rowlo, rowhi, integer=None, time_limit=None, threads=None):
    h = highspy.Highs()
    h.setOptionValue('output_flag', False)
    if time_limit:
        h.setOptionValue('time_limit', float(time_limit))
    if threads:
        h.setOptionValue('threads', int(threads))
    lp = highspy.HighsLp()
    lp.num_col_ = ncol
    lp.num_row_ = len(rows)
    lp.col_cost_ = np.zeros(ncol)
    lp.col_lower_ = np.array([(-INF if v is None else float(v)) for v in collo])
    lp.col_upper_ = np.array([(INF if v is None else float(v)) for v in colhi])
    lp.row_lower_ = np.array([(-INF if v is None else float(v)) for v in rowlo])
    lp.row_upper_ = np.array([(INF if v is None else float(v)) for v in rowhi])
    # CSC
    cols = [[] for _ in range(ncol)]
    for i, r in enumerate(rows):
        for j, a in r.items():
            cols[j].append((i, a))
    start, index, value = [0], [], []
    for j in range(ncol):
        for i, a in sorted(cols[j]):
            index.append(i)
            value.append(float(a))
        start.append(len(index))
    lp.a_matrix_.format_ = highspy.MatrixFormat.kColwise
    lp.a_matrix_.start_ = np.array(start, dtype=np.int32)
    lp.a_matrix_.index_ = np.array(index, dtype=np.int32)
    lp.a_matrix_.value_ = np.array(value)
    if integer is not None:
        lp.integrality_ = [highspy.HighsVarType.kInteger if f else highspy.HighsVarType.kContinuous for f in integer]
    h.passModel(lp)
    return h


def _bounds(model):
    names = list(model.vars)
    idx = {v: i for i, v in enumerate(names)}
    rows, lo, hi = [], [], []
    for rid, c, sense, rhs in model.rows:
        rows.append({idx[v]: a for v, a in c.items()})
        lo.append(rhs if sense in ('>=', '==') else None)
        hi.append(rhs if sense in ('<=', '==') else None)
    return names, idx, rows, lo, hi


def solve_lp(model, integer=False, time_limit=None, threads=None):
    names, idx, rows, lo, hi = _bounds(model)
    collo = [0] * len(names)
    colhi = [1 if v in model.binary and integer else None for v in names]
    h = _highs(len(names), collo, colhi, rows, lo, hi,
               integer=[True] * len(names) if integer else None, time_limit=time_limit, threads=threads)
    h.run()
    st = h.getModelStatus()
    return h, h.modelStatusToString(st), (names, idx, rows, lo, hi, collo, colhi)


def _solve_square(eqs, unknowns):
    """eqs: list of (dict var->Fraction, rhs Fraction); exact Gauss-Jordan elimination."""
    eqs = [(dict(c), Fr(r)) for c, r in eqs]
    sol = {}
    pivots = []
    remaining = list(range(len(eqs)))
    unk = set(unknowns)
    while remaining:
        # choose the sparsest remaining equation with a nonzero coefficient
        best = None
        for e in remaining:
            c = eqs[e][0]
            if c:
                if best is None or len(c) < len(eqs[best][0]):
                    best = e
        if best is None:
            for e in remaining:
                if eqs[e][1] != 0:
                    raise ValueError('inconsistent system')
            break
        c, r = eqs[best]
        piv = min(c, key=lambda v: 0)  # any variable
        # prefer a variable with the smallest column count among remaining equations
        pa = c[piv]
        remaining.remove(best)
        for e in remaining:
            ce, re_ = eqs[e]
            if piv in ce:
                f = ce[piv] / pa
                for v, a in c.items():
                    nv = ce.get(v, 0) - f * a
                    if nv == 0:
                        ce.pop(v, None)
                    else:
                        ce[v] = nv
                eqs[e] = (ce, re_ - f * r)
        pivots.append((piv, c, r))
    for piv, c, r in reversed(pivots):
        val = r - sum(a * sol.get(v, 0) for v, a in c.items() if v != piv)
        sol[piv] = val / c[piv]
    for v in unk:
        sol.setdefault(v, Fr(0))
    return sol


def _exact_from_basis(h, ncol, collo, colhi, rows, lo, hi):
    basis = h.getBasis()
    BS = highspy.HighsBasisStatus
    fixed = {}
    basic = []
    for j, st in enumerate(basis.col_status):
        if st == BS.kBasic:
            basic.append(j)
        elif st == BS.kLower:
            fixed[j] = Fr(collo[j])
        elif st == BS.kUpper:
            fixed[j] = Fr(colhi[j])
        else:  # kZero / kNonbasic
            fixed[j] = Fr(0)
    eqs = []
    for i, st in enumerate(basis.row_status):
        if st == BS.kBasic:
            continue
        if st == BS.kLower:
            val = lo[i]
        elif st == BS.kUpper:
            val = hi[i]
        else:
            val = lo[i] if lo[i] is not None else (hi[i] if hi[i] is not None else 0)
        c = {j: Fr(a) for j, a in rows[i].items() if j not in fixed}
        r = Fr(val) - sum(Fr(a) * fixed[j] for j, a in rows[i].items() if j in fixed)
        eqs.append((c, r))
    sol = _solve_square(eqs, basic)
    x = dict(fixed)
    x.update(sol)
    return x


def exact_point(model, h, data):
    names, idx, rows, lo, hi, collo, colhi = data
    x = _exact_from_basis(h, len(names), collo, colhi, rows, lo, hi)
    point = {names[j]: v for j, v in x.items() if v != 0}
    bad, neg, unk = model.evaluate(point)
    return point, (not bad and not neg and not unk), bad, neg


def farkas(model, threads=None):
    """Exact Farkas certificate for {rows, all vars >= 0}; None if the Farkas LP is infeasible."""
    names, idx, rows, lo, hi = _bounds(model)
    m = len(model.rows)
    # Farkas LP: variables y_i, constraints per primal column j: sum_i A_ij y_i >= 0; sum b_i y_i = -1
    ylo, yhi = [], []
    for rid, c, sense, rhs in model.rows:
        ylo.append(0 if sense == '<=' else None)
        yhi.append(0 if sense == '>=' else None)
    frows = [dict() for _ in range(len(names))]
    for i, (rid, c, sense, rhs) in enumerate(model.rows):
        for v, a in c.items():
            frows[idx[v]][i] = a
    flo = [0] * len(names)
    fhi = [None] * len(names)
    norm = {i: rhs for i, (rid, c, sense, rhs) in enumerate(model.rows) if rhs != 0}
    frows.append(norm)
    flo.append(-1)
    fhi.append(-1)
    h = _highs(m, ylo, yhi, frows, flo, fhi, threads=threads)
    h.run()
    st = h.modelStatusToString(h.getModelStatus())
    if st != 'Optimal':
        return None, st
    y = _exact_from_basis(h, m, ylo, yhi, frows, flo, fhi)
    cert = {model.rows[i][0]: v for i, v in y.items() if v != 0}
    return cert, st


def check_farkas(model, cert):
    """Independent exact check.  Returns (ok, combined coefficients, combined rhs)."""
    byid = {rid: (c, sense, rhs) for rid, c, sense, rhs in model.rows}
    comb_c = {}
    comb_r = Fr(0)
    for rid, w in cert.items():
        c, sense, rhs = byid[rid]
        if sense == '<=' and w < 0:
            return False, None, None
        if sense == '>=' and w > 0:
            return False, None, None
        for v, a in c.items():
            comb_c[v] = comb_c.get(v, 0) + w * a
        comb_r += w * rhs
    ok = all(a >= 0 for a in comb_c.values()) and comb_r < 0
    return ok, comb_c, comb_r
