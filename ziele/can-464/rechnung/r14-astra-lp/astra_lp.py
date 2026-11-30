"""Implementation of families 1 to 6 of the LP draft by GPT 6.2 Astra
(ziele/can-464/versuche/openrouter/r13-astra-lp-entwurf.md, SHA-256 215db159...a7c751).

Two models with the same constraint families:
  * full model   (no averaging; used for the integer program and for the positive control)
  * averaged model (orbit averages under column permutations and per-column symbol
    permutations; used for the linear program)

All coefficients and right-hand sides are exact Python ints / Fractions.  Each row carries
an id whose first entry is the family number ("F1" .. "F6", or "B2" for the prefilter).

Variables (names are tuples):
  ('S',)                         support size (number of distinct rows)
  ('M', blk)                     rows of a child block (root: M = S)
  ('L', blk, i, l)               lines with free column i and l rows, empty lines included
  ('F', blk, i, j, m, a, b)      faces with free columns i<j, m rows, a / b values used at i / j
  ('A', blk, d)                  unordered pairs of distinct rows at distance d
  ('Z', 'R', u, d, v)            word profile of the root
  ('Z', blk, u, d, v, l)         word profile of a child, l = rows on the full c-line
  ('G', c, al, j, m, ac, aj, p)  root faces with free {c, j}, type written c first
                                 (ac values at c, aj values at j), p rows with c = al
  ('z', blk), ('th', blk, r)     quotient and residue indicators of E = s z + r
blk is 'R' (root) or ('C', c, al) (child: rows with column c = al, column c deleted).
In the averaged model the column / child indices are dropped (blk is 'R' or 'C').
"""

from fractions import Fraction as Fr
from itertools import combinations, product
from math import comb


# ---------------------------------------------------------------- helpers

def ftypes(q):
    """Face types (m, a, b): 1 <= a, b <= q, max(a, b) <= m <= a b."""
    return [(m, a, b) for a in range(1, q + 1) for b in range(1, q + 1)
            for m in range(max(a, b), a * b + 1)]


def kraw(h, s, p, d):
    """[X^p] (1 + sX)^(h - d) (1 - X)^d."""
    poly = [1]
    for _ in range(h - d):
        poly = [(poly[i] if i < len(poly) else 0) + (s * poly[i - 1] if i >= 1 else 0)
                for i in range(len(poly) + 1)]
    for _ in range(d):
        poly = [(poly[i] if i < len(poly) else 0) - (poly[i - 1] if i >= 1 else 0)
                for i in range(len(poly) + 1)]
    return poly[p] if p < len(poly) else 0


def b2_lhs_ok(t, q, x):
    """Inequality (1) of B2 at x (prefilter).  Returns (ok, lhs, rhs) with rhs = D/q exact."""
    k = t + 2
    n, s = k - 1, q - 1
    J = comb(n, 2)
    D = q ** t * s * (n - q)
    y = x // q
    r = y % s
    lhs = t * x + (q * J - n * s) * y - J * r * (s - r)
    return lhs >= Fr(D, q), lhs, Fr(D, q)


def zidx_root(k, q):
    s = q - 1
    out = []
    for u in (0, 1):
        for d in range(0, k + 1):
            for v in range(0, 2 + k * s):
                if (d == 0) != (v == 0):
                    continue
                if u == 1 and d != k:
                    continue
                out.append((u, d, v))
    return out


def zidx_child(h, q):
    s = q - 1
    out = []
    for u in (0, 1):
        for d in range(0, h + 1):
            for v in range(0, 2 + h * s):
                if (d == 0) != (v == 0):
                    continue
                if u == 1 and d != h:
                    continue
                for l in range(0, q + 1):
                    if l < u:
                        continue
                    out.append((u, d, v, l))
    return out


class Model:
    def __init__(self):
        self.rows = []          # (rid, {var: coef}, sense, rhs)
        self.vars = {}          # var -> index
        self.integer = set()    # vars that must be integer in the IP
        self.binary = set()

    def var(self, name, integer=True):
        if name not in self.vars:
            self.vars[name] = len(self.vars)
        return name

    def add(self, rid, coeffs, sense, rhs):
        c = {}
        for v, a in coeffs:
            if a == 0:
                continue
            self.var(v)
            c[v] = c.get(v, 0) + a
        c = {v: a for v, a in c.items() if a != 0}
        self.rows.append((rid, c, sense, rhs))

    def evaluate(self, point):
        """Exact check of all rows at a point (dict var -> int/Fraction, missing = 0)."""
        bad = []
        for rid, c, sense, rhs in self.rows:
            lhs = sum(a * point.get(v, 0) for v, a in c.items())
            ok = (lhs <= rhs) if sense == '<=' else (lhs >= rhs) if sense == '>=' else (lhs == rhs)
            if not ok:
                bad.append((rid, lhs, sense, rhs))
        neg = [v for v, val in point.items() if val < 0]
        unknown = [v for v, val in point.items() if val != 0 and v not in self.vars]
        return bad, neg, unknown


# ---------------------------------------------------------------- full model

def build_full(t, q, x, families=(1, 2, 3, 4, 5, 6), falsify=None):
    """Full (non-averaged) model.  falsify: name of a deliberately wrong row (negative control)."""
    k = t + 2
    s = q - 1
    n = k - 1
    m_ = Model()
    T = ftypes(q)
    cols = list(range(k))
    blocks = ['R'] + [('C', c, al) for c in cols for al in range(q)]

    def bcols(blk):
        return cols if blk == 'R' else [i for i in cols if i != blk[1]]

    def Mterm(blk):
        return ('S',) if blk == 'R' else ('M', blk)

    def zl(blk):
        return zidx_root(k, q) if blk == 'R' else zidx_child(k - 1, q)

    def Z(blk, idx):
        return ('Z', blk) + tuple(idx)

    def zuvd(idx):
        return idx[0], idx[1], idx[2]

    S = ('S',)
    m_.var(S)
    for blk in blocks:
        h = len(bcols(blk))
        M = Mterm(blk)
        m_.var(M)
        Ec = [(M, 1)]                     # E = M - q^(h-2)
        Ek = q ** (h - 2)
        for i in bcols(blk):
            for l in range(q + 1):
                m_.var(('L', blk, i, l))
        for i, j in combinations(bcols(blk), 2):
            for f in T:
                m_.var(('F', blk, i, j) + f)
        for d in range(1, h + 1):
            m_.var(('A', blk, d))
        for idx in zl(blk):
            m_.var(Z(blk, idx))
        m_.var(('z', blk))
        for r in range(s):
            m_.var(('th', blk, r))
            m_.binary.add(('th', blk, r))

        bh = 1 + h * s
        zs = zl(blk)
        # ---------------- family 1
        if 1 in families:
            m_.add(('F1', 'Enonneg', blk), Ec, '>=', Ek)
            for i in bcols(blk):
                m_.add(('F1', 'Lcount', blk, i), [(('L', blk, i, l), 1) for l in range(q + 1)], '==', q ** (h - 1))
                m_.add(('F1', 'Lrows', blk, i), [(('L', blk, i, l), l) for l in range(q + 1)] + [(M, -1)], '==', 0)
            for i, j in combinations(bcols(blk), 2):
                m_.add(('F1', 'Fcount', blk, i, j), [(('F', blk, i, j) + f, 1) for f in T], '==', q ** (h - 2))
                m_.add(('F1', 'Frows', blk, i, j), [(('F', blk, i, j) + f, f[0]) for f in T] + [(M, -1)], '==', 0)
        # ---------------- family 2
        if 2 in families:
            m_.add(('F2', 'Z1', blk), [(Z(blk, z), 1) for z in zs], '==', q ** h)
            m_.add(('F2', 'Zu', blk), [(Z(blk, z), z[0]) for z in zs] + [(M, -1)], '==', 0)
            m_.add(('F2', 'Zd', blk), [(Z(blk, z), z[1]) for z in zs]
                   + [(('L', blk, i, l), -q) for i in bcols(blk) for l in range(1, q + 1)], '==', 0)
            m_.add(('F2', 'Zd2', blk), [(Z(blk, z), comb(z[1], 2)) for z in zs]
                   + [(('F', blk, i, j) + f, -f[1] * f[2]) for i, j in combinations(bcols(blk), 2) for f in T], '==', 0)
            vcoef = bh + 1 if falsify == 'F2-Zv' else bh
            m_.add(('F2', 'Zv', blk), [(Z(blk, z), z[2]) for z in zs] + [(M, -vcoef)], '==', 0)
            m_.add(('F2', 'Zv2', blk), [(Z(blk, z), comb(z[2], 2)) for z in zs]
                   + [(('A', blk, 1), -q), (('A', blk, 2), -2)], '==', 0)
        # ---------------- family 3
        if 3 in families:
            m_.add(('F3', 'pairs-lines', blk), [(('L', blk, i, l), comb(l, 2)) for i in bcols(blk) for l in range(q + 1)]
                   + [(('A', blk, 1), -1)], '==', 0)
            m_.add(('F3', 'pairs-faces', blk), [(('F', blk, i, j) + f, comb(f[0], 2)) for i, j in combinations(bcols(blk), 2) for f in T]
                   + [(('A', blk, 1), -(h - 1)), (('A', blk, 2), -1)], '==', 0)
            if blk == 'R':
                xf = x if falsify == 'F3-root' else x + 1
                for i, j in combinations(bcols(blk), 2):
                    # 2 sum C(m,2) F <= (x+1) E,   E = S - q^t
                    m_.add(('F3', 'root-conc', i, j), [(('F', blk, i, j) + f, 2 * comb(f[0], 2)) for f in T] + [(S, -xf)],
                           '<=', -xf * q ** t)
            for p in range(1, h + 1):
                m_.add(('F3', 'delsarte', blk, p), [(M, comb(h, p) * s ** p)]
                       + [(('A', blk, d), 2 * kraw(h, s, p, d)) for d in range(1, h + 1)], '>=', 0)
        # ---------------- family 4
        if 4 in families:
            m_.add(('F4', 'theta1', blk), [(('th', blk, r), 1) for r in range(s)], '==', 1)
            m_.add(('F4', 'Esplit', blk), Ec + [(('z', blk), -s)] + [(('th', blk, r), -r) for r in range(s)], '==', Ek)
            for i, j in combinations(bcols(blk), 2):
                # sum min(m-1,s)^2 F <= s E - sum r(s-r) th
                m_.add(('F4', 'conc', blk, i, j), [(('F', blk, i, j) + f, min(f[0] - 1, s) ** 2) for f in T]
                       + [(M, -s)] + [(('th', blk, r), r * (s - r)) for r in range(s)], '<=', -s * Ek)
            # sum_{i<j} sum_F (2m - a - b) F = (h-1) L+,  L+ = sum (l-1) L_{i,l}, l > 0
            m_.add(('F4', 'Lplus', blk), [(('F', blk, i, j) + f, 2 * f[0] - f[1] - f[2]) for i, j in combinations(bcols(blk), 2) for f in T]
                   + [(('L', blk, i, l), -(h - 1) * (l - 1)) for i in bcols(blk) for l in range(1, q + 1)], '==', 0)
            # H <= q^h - b_h M + C(h,2) [q E - sum r(s-r) th]   (needs h - 1 >= q)
            if h - 1 >= q:
                m_.add(('F4', 'H', blk), [(Z(blk, z), 1) for z in zs if z[1] == 0]
                       + [(M, bh - comb(h, 2) * q)] + [(('th', blk, r), comb(h, 2) * r * (s - r)) for r in range(s)],
                       '<=', q ** h - comb(h, 2) * q * Ek)
    # ---------------- cross-block rows
    if 1 in families:
        m_.add(('F1', 'Smin'), [(S, 1)], '>=', q ** t)
        m_.add(('F1', 'Smax'), [(S, 1)], '<=', q ** t + x)
        for c in cols:
            m_.add(('F1', 'Msum', c), [(('M', ('C', c, al)), 1) for al in range(q)] + [(S, -1)], '==', 0)
    # Gamma variables
    for c in cols:
        for al in range(q):
            for j in cols:
                if j == c:
                    continue
                for f in T:
                    for p in range(0, min(q, f[0]) + 1):
                        m_.var(('G', c, al, j) + f + (p,))

    def root_face(c, j, f):
        """root face variable for free {c, j}, type f written c first."""
        m, ac, aj = f
        return ('F', 'R', c, j, m, ac, aj) if c < j else ('F', 'R', j, c, m, aj, ac)

    if 5 in families:
        for c in cols:
            # faces / lines with c fixed
            for i, j in combinations([i for i in cols if i != c], 2):
                for f in T:
                    m_.add(('F5', 'Fmarg', c, i, j) + f, [(('F', ('C', c, al), i, j) + f, 1) for al in range(q)]
                           + [(('F', 'R', i, j) + f, -1)], '==', 0)
            for j in cols:
                if j == c:
                    continue
                for p in range(q + 1):
                    m_.add(('F5', 'Lmarg', c, j, p), [(('L', ('C', c, al), j, p), 1) for al in range(q)]
                           + [(('L', 'R', j, p), -1)], '==', 0)
            # Gamma
            for j in cols:
                if j == c:
                    continue
                for f in T:
                    ps = range(0, min(q, f[0]) + 1)
                    for al in range(q):
                        m_.add(('F5', 'Gsum', c, al, j) + f, [(('G', c, al, j) + f + (p,), 1) for p in ps]
                               + [(root_face(c, j, f), -1)], '==', 0)
                    m_.add(('F5', 'Gsigma', c, j) + f, [(('G', c, al, j) + f + (p,), 1) for al in range(q) for p in ps if p > 0]
                           + [(root_face(c, j, f), -f[1])], '==', 0)
                    m_.add(('F5', 'Grows', c, j) + f, [(('G', c, al, j) + f + (p,), p) for al in range(q) for p in ps]
                           + [(root_face(c, j, f), -f[0])], '==', 0)
                for al in range(q):
                    for p in range(q + 1):
                        m_.add(('F5', 'GL', c, al, j, p), [(('G', c, al, j) + f + (p,), 1) for f in T if p <= min(q, f[0])]
                               + [(('L', ('C', c, al), j, p), -1)], '==', 0)
        # pairs
        for d in range(1, k):
            m_.add(('F5', 'Amarg', d), [(('A', ('C', c, al), d), 1) for c in cols for al in range(q)]
                   + [(('A', 'R', d), -(k - d))], '==', 0)
        # Z-l marginal and the root histogram
        zr = set(zidx_root(k, q))
        zc = zidx_child(k - 1, q)
        for c in cols:
            for al in range(q):
                for l in range(q + 1):
                    m_.add(('F5', 'Zl', c, al, l), [(Z(('C', c, al), z), 1) for z in zc if z[3] == l]
                           + [(('L', 'R', c, l), -1)], '==', 0)
            pre = {}
            for z in zc:
                u, d, v, l = z
                img = (u, d + (1 if l > 0 else 0), v + l - u)
                pre.setdefault(img, []).append(z)
            for img in zidx_root(k, q):
                m_.add(('F5', 'Zmap', c) + img, [(Z(('C', c, al), z), 1) for al in range(q) for z in pre.get(img, [])]
                       + [(Z('R', img), -1)], '==', 0)
            for img, zz in pre.items():
                if img not in zr:
                    m_.add(('F5', 'Zmap-out', c) + img, [(Z(('C', c, al), z), 1) for al in range(q) for z in zz], '==', 0)
    if 6 in families:
        zc = zidx_child(k - 1, q)
        for c in cols:
            for al in range(q):
                blk = ('C', c, al)
                Cterms = [(('G', c, al, j) + f + (p,), f[0] - p) for j in cols if j != c for f in T
                          for p in range(1, min(q, f[0]) + 1)]
                if falsify == 'F6-eq':
                    lhs = [(Z(blk, z), z[3] * z[1]) for z in zc]          # wrong: l d instead of (l-u) d
                else:
                    lhs = [(Z(blk, z), (z[3] - z[0]) * z[1]) for z in zc]
                m_.add(('F6', 'Ceq', c, al), lhs + [(v, -a) for v, a in Cterms], '==', 0)
                H = [(Z(blk, z), 1) for z in zc if z[1] == 0]
                for j0 in cols:
                    if j0 == c:
                        continue
                    hole = [(('G', c, al, j0) + f + (0,), f[0] - 1) for f in T]
                    # S - M - H <= C + hole
                    m_.add(('F6', 'budget-lo', c, al, j0), [(S, 1), (('M', blk), -1)] + [(v, -a) for v, a in H]
                           + [(v, -a) for v, a in Cterms] + [(v, -a) for v, a in hole], '<=', 0)
                    nn = n - 1 if falsify == 'F6-budget' else n
                    m_.add(('F6', 'budget-hi', c, al, j0), Cterms + hole + [(S, -nn)], '<=', -nn * q ** t)
    return m_


# ---------------------------------------------------------------- averaged model

def build_avg(t, q, x, families=(1, 2, 3, 4, 5, 6), prefilter=False):
    """Averaged model.  Variables are orbit averages; blk is 'R' or 'C'."""
    k = t + 2
    s = q - 1
    n = k - 1
    m_ = Model()
    T = ftypes(q)
    S = ('S',)
    m_.var(S)
    info = {'R': (k, S), 'C': (k - 1, ('M', 'C'))}
    for blk, (h, M) in info.items():
        m_.var(M)
        Ek = q ** (h - 2)
        bh = 1 + h * s
        zs = zidx_root(k, q) if blk == 'R' else zidx_child(h, q)
        Z = lambda z, blk=blk: ('Z', blk) + tuple(z)
        L = lambda l, blk=blk: ('L', blk, l)
        F = lambda f, blk=blk: ('F', blk) + f
        A = lambda d, blk=blk: ('A', blk, d)
        for l in range(q + 1):
            m_.var(L(l))
        for f in T:
            m_.var(F(f))
        for d in range(1, h + 1):
            m_.var(A(d))
        for z in zs:
            m_.var(Z(z))
        m_.var(('z', blk))
        for r in range(s):
            m_.var(('th', blk, r))
        Hh = comb(h, 2)
        # symmetry of averaged faces
        for (mm, a, b) in T:
            if a < b:
                m_.add(('SYM', blk, mm, a, b), [(F((mm, a, b)), 1), (F((mm, b, a)), -1)], '==', 0)
        if 1 in families:
            m_.add(('F1', 'Enonneg', blk), [(M, 1)], '>=', Ek)
            m_.add(('F1', 'Lcount', blk), [(L(l), 1) for l in range(q + 1)], '==', q ** (h - 1))
            m_.add(('F1', 'Lrows', blk), [(L(l), l) for l in range(q + 1)] + [(M, -1)], '==', 0)
            m_.add(('F1', 'Fcount', blk), [(F(f), 1) for f in T], '==', q ** (h - 2))
            m_.add(('F1', 'Frows', blk), [(F(f), f[0]) for f in T] + [(M, -1)], '==', 0)
        if 2 in families:
            m_.add(('F2', 'Z1', blk), [(Z(z), 1) for z in zs], '==', q ** h)
            m_.add(('F2', 'Zu', blk), [(Z(z), z[0]) for z in zs] + [(M, -1)], '==', 0)
            m_.add(('F2', 'Zd', blk), [(Z(z), z[1]) for z in zs] + [(L(l), -q * h) for l in range(1, q + 1)], '==', 0)
            m_.add(('F2', 'Zd2', blk), [(Z(z), comb(z[1], 2)) for z in zs] + [(F(f), -Hh * f[1] * f[2]) for f in T], '==', 0)
            m_.add(('F2', 'Zv', blk), [(Z(z), z[2]) for z in zs] + [(M, -bh)], '==', 0)
            m_.add(('F2', 'Zv2', blk), [(Z(z), comb(z[2], 2)) for z in zs] + [(A(1), -q), (A(2), -2)], '==', 0)
        if 3 in families:
            m_.add(('F3', 'pairs-lines', blk), [(L(l), h * comb(l, 2)) for l in range(q + 1)] + [(A(1), -1)], '==', 0)
            m_.add(('F3', 'pairs-faces', blk), [(F(f), Hh * comb(f[0], 2)) for f in T] + [(A(1), -(h - 1)), (A(2), -1)], '==', 0)
            if blk == 'R':
                m_.add(('F3', 'root-conc'), [(F(f), 2 * comb(f[0], 2)) for f in T] + [(S, -(x + 1))], '<=', -(x + 1) * q ** t)
            for p in range(1, h + 1):
                m_.add(('F3', 'delsarte', blk, p), [(M, comb(h, p) * s ** p)] + [(A(d), 2 * kraw(h, s, p, d)) for d in range(1, h + 1)], '>=', 0)
        if 4 in families:
            m_.add(('F4', 'theta1', blk), [(('th', blk, r), 1) for r in range(s)], '==', 1)
            m_.add(('F4', 'Esplit', blk), [(M, 1), (('z', blk), -s)] + [(('th', blk, r), -r) for r in range(s)], '==', Ek)
            m_.add(('F4', 'conc', blk), [(F(f), min(f[0] - 1, s) ** 2) for f in T] + [(M, -s)]
                   + [(('th', blk, r), r * (s - r)) for r in range(s)], '<=', -s * Ek)
            m_.add(('F4', 'Lplus', blk), [(F(f), Hh * (2 * f[0] - f[1] - f[2])) for f in T]
                   + [(L(l), -(h - 1) * h * (l - 1)) for l in range(1, q + 1)], '==', 0)
            if h - 1 >= q:
                m_.add(('F4', 'H', blk), [(Z(z), 1) for z in zs if z[1] == 0] + [(M, bh - Hh * q)]
                       + [(('th', blk, r), Hh * r * (s - r)) for r in range(s)], '<=', q ** h - Hh * q * Ek)
    if 1 in families:
        m_.add(('F1', 'Smin'), [(S, 1)], '>=', q ** t)
        m_.add(('F1', 'Smax'), [(S, 1)], '<=', q ** t + x)
        m_.add(('F1', 'Msum'), [(('M', 'C'), q), (S, -1)], '==', 0)
    G = lambda f, p: ('G',) + f + (p,)
    for f in T:
        for p in range(0, min(q, f[0]) + 1):
            m_.var(G(f, p))
    if 5 in families:
        for f in T:
            m_.add(('F5', 'Fmarg') + f, [(('F', 'C') + f, q), (('F', 'R') + f, -1)], '==', 0)
        for p in range(q + 1):
            m_.add(('F5', 'Lmarg', p), [(('L', 'C', p), q), (('L', 'R', p), -1)], '==', 0)
        for f in T:
            ps = range(0, min(q, f[0]) + 1)
            m_.add(('F5', 'Gsum') + f, [(G(f, p), 1) for p in ps] + [(('F', 'R') + f, -1)], '==', 0)
            m_.add(('F5', 'Gsigma') + f, [(G(f, p), q) for p in ps if p > 0] + [(('F', 'R') + f, -f[1])], '==', 0)
            m_.add(('F5', 'Grows') + f, [(G(f, p), q * p) for p in ps] + [(('F', 'R') + f, -f[0])], '==', 0)
        for p in range(q + 1):
            m_.add(('F5', 'GL', p), [(G(f, p), 1) for f in T if p <= min(q, f[0])] + [(('L', 'C', p), -1)], '==', 0)
        for d in range(1, k):
            m_.add(('F5', 'Amarg', d), [(('A', 'C', d), k * q), (('A', 'R', d), -(k - d))], '==', 0)
        zc = zidx_child(k - 1, q)
        zr = set(zidx_root(k, q))
        for l in range(q + 1):
            m_.add(('F5', 'Zl', l), [(('Z', 'C') + z, 1) for z in zc if z[3] == l] + [(('L', 'R', l), -1)], '==', 0)
        pre = {}
        for z in zc:
            u, d, v, l = z
            pre.setdefault((u, d + (1 if l > 0 else 0), v + l - u), []).append(z)
        for img in zidx_root(k, q):
            m_.add(('F5', 'Zmap') + img, [(('Z', 'C') + z, q) for z in pre.get(img, [])] + [(('Z', 'R') + img, -1)], '==', 0)
        for img, zz in pre.items():
            if img not in zr:
                m_.add(('F5', 'Zmap-out') + img, [(('Z', 'C') + z, 1) for z in zz], '==', 0)
    if 6 in families:
        zc = zidx_child(k - 1, q)
        Cterms = [(G(f, p), n * (f[0] - p)) for f in T for p in range(1, min(q, f[0]) + 1)]
        m_.add(('F6', 'Ceq'), [(('Z', 'C') + z, (z[3] - z[0]) * z[1]) for z in zc] + [(v, -a) for v, a in Cterms], '==', 0)
        H = [(('Z', 'C') + z, 1) for z in zc if z[1] == 0]
        hole = [(G(f, 0), f[0] - 1) for f in T]
        m_.add(('F6', 'budget-lo'), [(S, 1), (('M', 'C'), -1)] + [(v, -a) for v, a in H]
               + [(v, -a) for v, a in Cterms] + [(v, -a) for v, a in hole], '<=', 0)
        m_.add(('F6', 'budget-hi'), Cterms + hole + [(S, -n)], '<=', -n * q ** t)
    return m_


# ---------------------------------------------------------------- profiles of a concrete array

def profile_full(rows, q):
    """Exact values of all full-model variables for the support of an array."""
    rows = sorted(set(tuple(r) for r in rows))
    k = len(rows[0])
    s = q - 1
    P = {}

    def add(key, val=1):
        P[key] = P.get(key, 0) + val

    P[('S',)] = len(rows)
    cols = list(range(k))
    blocks = [('R', cols, rows)]
    for c in cols:
        for al in range(q):
            sub = [tuple(r[i] for i in cols if i != c) for r in rows if r[c] == al]
            blocks.append((('C', c, al), [i for i in cols if i != c], sub))
    # root line counts (needed for the child l index)
    rootline = {}
    for c in cols:
        cnt = {}
        for r in rows:
            key = r[:c] + r[c + 1:]
            cnt[key] = cnt.get(key, 0) + 1
        rootline[c] = cnt
    for blk, bc, R in blocks:
        h = len(bc)
        if blk != 'R':
            P[('M', blk)] = len(R)
        M = len(R)
        assert len(set(R)) == M
        lines = {}
        for ii, i in enumerate(bc):
            cnt = {}
            for r in R:
                key = r[:ii] + r[ii + 1:]
                cnt[key] = cnt.get(key, 0) + 1
            lines[ii] = cnt
            hist = {}
            for v in cnt.values():
                hist[v] = hist.get(v, 0) + 1
            for l, nb in hist.items():
                add(('L', blk, i, l), nb)
            add(('L', blk, i, 0), q ** (h - 1) - len(cnt))
        for (ii, i), (jj, j) in combinations(list(enumerate(bc)), 2):
            faces = {}
            for r in R:
                key = tuple(r[x] for x in range(h) if x not in (ii, jj))
                faces.setdefault(key, []).append(r)
            assert len(faces) == q ** (h - 2), ("face without row", blk, i, j)
            for fr in faces.values():
                m = len(fr)
                a = len(set(r[ii] for r in fr))
                b = len(set(r[jj] for r in fr))
                add(('F', blk, i, j, m, a, b))
        for r1, r2 in combinations(R, 2):
            d = sum(1 for a, b in zip(r1, r2) if a != b)
            add(('A', blk, d))
        Rs = set(R)
        for w in product(range(q), repeat=h):
            u = 1 if w in Rs else 0
            d = 0
            v = u
            for ii in range(h):
                cnt = lines[ii].get(w[:ii] + w[ii + 1:], 0)
                if cnt > 0:
                    d += 1
                v += cnt - u
            if blk == 'R':
                add(('Z', 'R', u, d, v))
            else:
                c = blk[1]
                l = rootline[c].get(w, 0)
                add(('Z', blk, u, d, v, l))
        E = M - q ** (h - 2)
        P[('z', blk)] = E // s
        P[('th', blk, E % s)] = 1
    # Gamma: root faces with free {c, j}
    for c, j in product(cols, cols):
        if c == j:
            continue
        faces = {}
        for r in rows:
            key = tuple(r[x] for x in cols if x not in (c, j))
            faces.setdefault(key, []).append(r)
        for fr in faces.values():
            m = len(fr)
            ac = len(set(r[c] for r in fr))
            aj = len(set(r[j] for r in fr))
            for al in range(q):
                p = sum(1 for r in fr if r[c] == al)
                add(('G', c, al, j, m, ac, aj, p))
    return {key: v for key, v in P.items() if v != 0}


def average_point(P, t, q):
    """Orbit average of a full point, in the variable names of the averaged model."""
    k = t + 2
    A = {}

    def add(key, val):
        A[key] = A.get(key, 0) + val

    nch = k * q
    for key, val in P.items():
        tag = key[0]
        if tag == 'S':
            add(key, Fr(val))
        elif tag == 'M':
            add(('M', 'C'), Fr(val, nch))
        elif tag == 'L':
            blk = key[1]
            h = k if blk == 'R' else k - 1
            add(('L', 'R' if blk == 'R' else 'C', key[3]), Fr(val, h * (1 if blk == 'R' else nch)))
        elif tag == 'F':
            blk = key[1]
            h = k if blk == 'R' else k - 1
            m, a, b = key[4:]
            den = 2 * comb(h, 2) * (1 if blk == 'R' else nch)
            bb = 'R' if blk == 'R' else 'C'
            add(('F', bb, m, a, b), Fr(val, den))
            add(('F', bb, m, b, a), Fr(val, den))
        elif tag == 'A':
            blk = key[1]
            add(('A', 'R' if blk == 'R' else 'C', key[2]), Fr(val, 1 if blk == 'R' else nch))
        elif tag == 'Z':
            blk = key[1]
            if blk == 'R':
                add(key, Fr(val))
            else:
                add(('Z', 'C') + key[2:], Fr(val, nch))
        elif tag == 'G':
            add(('G',) + key[4:], Fr(val, nch * (k - 1)))
        elif tag in ('z', 'th'):
            blk = key[1]
            bb = 'R' if blk == 'R' else 'C'
            add((tag, bb) + key[2:], Fr(val, 1 if blk == 'R' else nch))
        else:
            raise ValueError(key)
    return {key: v for key, v in A.items() if v != 0}
