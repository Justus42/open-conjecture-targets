#!/usr/bin/env python3
"""Round 6, program 2: evaluate inequality (1) of the Astra answer
(ziele/can-464/versuche/openrouter/r5-astra-ideen.md, section 1) for all cells
(t, k = t+2, q) with t >= q, and compare with ca-tools data.

Formula (1) as written in the answer:
    n = k-1, J = C(n,2), s = q-1, D = q^t (q-1)(t+1-q)
    t*x + (q*J - n*s)*y - J*r*(s-r) >= D/q,   y = floor(x/q), r = y mod s
Bound of the method (as in the answer's table): q^t + (least x satisfying (1)).

Exact integer arithmetic only. All x are scanned from 0 up to a cutoff X*
beyond which (1) provably holds (see cutoff()), so no monotonicity is assumed.

Usage:
    python3 astra_eq1.py CA_TABLE_CSV LOWER_BOUNDS_CSV            # main run
    python3 astra_eq1.py CA_TABLE_CSV LOWER_BOUNDS_CSV --negative # negative controls
"""
import csv
import sys
from fractions import Fraction
from math import comb

Q_RANGE = range(2, 10)      # 2 <= q <= 9
T_MAX = 10                  # q <= t <= 10
TRUSTED_TIERS = {"CITED", "VERIFIED"}
BRUTE_MAX = 300_000         # brute-force cross-check only for cells with cutoff <= this

# Astra table, transcribed from the answer: (t,k,q): (D/q, check(x0-1), check(x0), x0, bound)
ASTRA = {
    (2, 4, 2): (2, 0, 2, 1, 5),
    (3, 5, 2): (8, 3, 14, 2, 10),
    (4, 6, 2): (24, 23, 27, 3, 19),
    (5, 7, 2): (64, 39, 68, 4, 36),
    (3, 5, 3): (18, 16, 19, 5, 32),
    (4, 6, 4): (192, 189, 193, 22, 279),   # 279 includes the answer's extra argument ("Zusatz")
    (5, 7, 5): (2500, 2483, 2524, 170, 3295),
}
ASTRA_ZUSATZ = {(4, 6, 4)}  # bound in the table is not q^t + x0 by the answer's own note


def params(t, k, q):
    n = k - 1
    J = comb(n, 2)
    s = q - 1
    D = q ** t * (q - 1) * (t + 1 - q)
    return n, J, s, D


def lhs(t, k, q, x):
    n, J, s, D = params(t, k, q)
    y = x // q
    r = y % s
    return t * x + (q * J - n * s) * y - J * r * (s - r)


def rhs_exact(t, k, q):
    n, J, s, D = params(t, k, q)
    return Fraction(D, q)


def holds_int(t, k, q, x):
    """(1) in integers: q*LHS >= D (no division)."""
    n, J, s, D = params(t, k, q)
    return q * lhs(t, k, q, x) >= D


def holds_frac(t, k, q, x):
    """(1) with rational RHS, second independent evaluation path."""
    n, J, s, D = params(t, k, q)
    y = Fraction(x // q)
    r = (x // q) % s
    val = Fraction(t * x) + Fraction(q * J - n * s) * y - Fraction(J * r * (s - r))
    return val >= Fraction(D, q)


def cutoff(t, k, q):
    """X* such that (1) holds for every x >= X*.
    With A = qJ - ns > 0 (needs A > 0, asserted), y >= (x - q + 1)/q and
    r(s-r) <= floor(s^2/4):  q*LHS >= q*t*x + A*(x-q+1) - q*J*floor(s^2/4).
    So q*LHS >= D whenever (q*t + A)*x >= D + A*(q-1) + q*J*floor(s^2/4)."""
    n, J, s, D = params(t, k, q)
    A = q * J - n * s
    assert A > 0, (t, k, q, A)
    num = D + A * (q - 1) + q * J * ((s * s) // 4)
    den = q * t + A
    return -(-num // den)  # ceil


def classes(t, k, q):
    """Exact closed form, no monotonicity in x assumed.
    Write x = q*y + i (0 <= i < q) and r = y mod s. For fixed (r, i), q*LHS is
    q*(t*i) + q*(t*q + A)*y - q*J*r*(s-r), strictly increasing in y (t*q + A > 0).
    So inside each class the failing y are exactly y = r (mod s), 0 <= y < Y(r,i).
    Returns list of (r, i, Y)."""
    n, J, s, D = params(t, k, q)
    A = q * J - n * s
    assert t * q + A > 0
    out = []
    for r in range(s):
        for i in range(q):
            num = D - q * t * i + q * J * r * (s - r)
            den = q * (t * q + A)
            Y = max(0, -(-num // den))
            out.append((r, i, Y))
    return out


def closed_form(t, k, q):
    """x0, number of failing x, largest failing x (or -1)."""
    n, J, s, D = params(t, k, q)
    x0 = None
    nfail = 0
    maxfail = -1
    for r, i, Y in classes(t, k, q):
        ymin = Y + ((r - Y) % s)                  # least y >= Y with y = r (mod s)
        cand = q * ymin + i
        x0 = cand if x0 is None else min(x0, cand)
        cnt = 0 if Y <= r else (Y - 1 - r) // s + 1   # #{y < Y, y = r mod s}
        nfail += cnt
        if cnt:
            ylast = r + (cnt - 1) * s
            maxfail = max(maxfail, q * ylast + i)
    return x0, nfail, maxfail


def failing_list_closed(t, k, q):
    out = []
    s = q - 1
    for r, i, Y in classes(t, k, q):
        out.extend(q * y + i for y in range(r, Y, s))
    return sorted(out)


def first_and_failures(pred, X):
    """least x in [0,X] with pred(x), and all x in [0,X] with not pred(x)."""
    fail = [x for x in range(0, X + 1) if not pred(x)]
    x0 = next(x for x in range(0, X + 1) if pred(x))
    return x0, fail


def scan(t, k, q, holds=holds_int):
    X = cutoff(t, k, q)
    x0, fail = first_and_failures(lambda x: holds(t, k, q, x), X)
    # sanity: beyond the cutoff nothing may fail (checked on a stretch of length X+q*q)
    extra = [x for x in range(X + 1, 2 * X + q * q + 1) if not holds(t, k, q, x)]
    assert not extra, ("cutoff wrong", t, k, q, extra[:5])
    return x0, fail, X


def load_upper(path):
    """min N per (t,q,k) over trusted tiers; upper bound for k uses rows with k' >= k."""
    best = {}
    best_all = {}
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            key = (int(row["t"]), int(row["v"]), int(row["k"]))
            N = int(row["N"])
            best_all[key] = min(best_all.get(key, N), N)
            if row["tier"] in TRUSTED_TIERS:
                best[key] = min(best.get(key, N), N)
    return best, best_all


def upper_for(best, t, q, k):
    """(value, k_source) with k_source >= k; deleting columns keeps a CA."""
    cands = [(N, kk) for (tt, qq, kk), N in best.items() if tt == t and qq == q and kk >= k]
    if not cands:
        return None, None
    return min(cands)


def load_lower(path):
    rows = []
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            rows.append((int(row["t"]), int(row["v"]), int(row["k_min"]), int(row["k_max"]),
                         int(row["bound"]), row["rule"]))
    return rows


def lower_for(rows, t, q, k):
    c = [(b, rule) for (tt, qq, a, bmax, b, rule) in rows if tt == t and qq == q and a <= k <= bmax]
    return max(c) if c else (None, None)


def cells():
    for q in Q_RANGE:
        for t in range(q, T_MAX + 1):
            yield (t, t + 2, q)


def compress(xs):
    """list of ints -> 'a-b, c, ...'"""
    out = []
    for x in xs:
        if out and out[-1][1] == x - 1:
            out[-1][1] = x
        else:
            out.append([x, x])
    return ", ".join(str(a) if a == b else f"{a}-{b}" for a, b in out)


def zero_sum_is_ca(t, q):
    """brute check that the zero-sum code is a CA(q^(t+1); t, t+2, q) (small t, q)."""
    from itertools import product, combinations
    k = t + 2
    rows = [w + ((-sum(w)) % q,) for w in product(range(q), repeat=k - 1)]
    for cols in combinations(range(k), t):
        seen = {tuple(r[c] for c in cols) for r in rows}
        if len(seen) != q ** t:
            return False
    return True


def positive_controls(best, lows):
    ok = True
    # P0: trivial upper bound q^(t+1) (zero-sum code) checked by brute force on small cases
    for (t, q) in [(2, 2), (3, 2), (3, 3), (4, 3), (4, 4), (5, 5)]:
        z = zero_sum_is_ca(t, q)
        print(f"P0 zero-sum code is CA(q^(t+1); {t}, {t+2}, {q}):", "OK" if z else "FAIL")
        ok &= z
    # P1: hand-computed values (computed by hand in the report, not taken from the answer)
    hand = {((2, 4, 2), 0): 0, ((2, 4, 2), 1): 2, ((4, 6, 4), 21): 189, ((4, 6, 4), 22): 193}
    for ((t, k, q), x), v in hand.items():
        got = lhs(t, k, q, x)
        print(f"P1 hand LHS{(t, k, q)} x={x}: expected {v}, got {got}", "OK" if got == v else "FAIL")
        ok &= got == v
    # P2: known exact value CAN(2,4,2)=5 must be reproduced by the bound (and not exceeded)
    x0, _, _ = scan(2, 4, 2)
    print(f"P2 bound(2,4,2) = {4 + x0}, known CAN(2,4,2) = 5", "OK" if 4 + x0 == 5 else "FAIL")
    ok &= 4 + x0 == 5
    # P3: data reading finds known rows (values from round-5 stand-wache)
    for (t, q, k), v in {(4, 4, 6): 340, (5, 5, 7): 4250, (2, 2, 4): 5}.items():
        got, _ = upper_for(best, t, q, k)
        print(f"P3 upper CAN({t},{k},{q}) = {got}, expected {v}", "OK" if got == v else "FAIL")
        ok &= got == v
    for (t, q, k), v in {(4, 4, 6): 257, (5, 5, 7): 3126}.items():
        got, _ = lower_for(lows, t, q, k)
        print(f"P3 lower CAN({t},{k},{q}) = {got}, expected {v}", "OK" if got == v else "FAIL")
        ok &= got == v
    # P4: closed form == brute-force scan (integer path and fraction path) on every cell
    #     whose cutoff is at most BRUTE_MAX; the closed form is used for all cells.
    nb = 0
    for (t, k, q) in cells():
        if cutoff(t, k, q) > BRUTE_MAX:
            continue
        nb += 1
        xi, fi, X = scan(t, k, q, holds_int)
        xf, ff, _ = scan(t, k, q, holds_frac)
        x0c, nc, mc = closed_form(t, k, q)
        fc = failing_list_closed(t, k, q)
        same = xi == xf == x0c and fi == ff == fc and nc == len(fi) and mc == (fi[-1] if fi else -1)
        if not same:
            print("P4 FAIL", (t, k, q), xi, xf, x0c, len(fi), len(ff), nc)
            ok = False
    print(f"P4 closed form == brute scan (int and fraction) on {nb} cells:", "OK" if ok else "FAIL")
    return ok


def evaluate(best, best_all, lows, out=print):
    refuted = []
    rows = []
    for (t, k, q) in cells():
        x0, nfail, maxfail = closed_form(t, k, q)
        X = cutoff(t, k, q)
        assert maxfail < X + 1 or maxfail == -1
        bound = q ** t + x0
        n_above = nfail - x0          # all x < x0 fail by definition of x0
        above = failing_list_closed(t, k, q) if 0 < n_above and nfail <= 10**6 else None
        above = [x for x in above if x > x0] if above is not None else None
        U, kU = upper_for(best, t, q, k)
        Uall, _ = upper_for(best_all, t, q, k)
        L, rule = lower_for(lows, t, q, k)
        exact = U is not None and L is not None and U == L
        verdict = []
        # trivial upper bound: zero-sum code over Z_q, q^(t+1) rows, t+2 columns,
        # every t+1 columns uniform -> CA(q^(t+1); t, t+2, q). Own derivation, see report.
        Utriv = q ** (t + 1)
        if bound > Utriv:
            verdict.append("A0: bound > q^(t+1)")
        if maxfail >= 0 and q ** t + maxfail >= Utriv:
            verdict.append("B0: (1) fails at some N >= q^(t+1)")
        if U is not None and bound > U:
            verdict.append("A: bound > upper")
        if U is not None:
            if maxfail >= 0 and q ** t + maxfail >= U:
                verdict.append(f"B: (1) fails at some N>=upper (largest failing x={maxfail})")
        if Uall is not None and Uall != U and bound > Uall:
            verdict.append(f"A*: bound > upper incl. untrusted tiers ({Uall})")
        if verdict:
            refuted.append(((t, k, q), verdict))
        rows.append(dict(cell=(t, k, q), Dq=rhs_exact(t, k, q), c0=(lhs(t, k, q, x0 - 1) if x0 > 0 else None),
                         c1=lhs(t, k, q, x0), x0=x0, bound=bound, X=X, above=above, n_above=n_above, maxfail=maxfail, U=U, kU=kU, L=L,
                         rule=rule, exact=exact, verdict=verdict))
    out("| (t,k,q) | D/q | LHS(x0-1), LHS(x0) | x0 | Schranke q^t+x0 | untere (ca-tools) | obere (ca-tools, k'>=k) | x>x0 mit (1) falsch | Befund |")
    out("|---|---:|---:|---:|---:|---:|---:|---|---|")
    for r in rows:
        U = "–" if r["U"] is None else (f"{r['U']}" + ("" if r["kU"] == r["cell"][1] else f" (k'={r['kU']})"))
        L = "–" if r["L"] is None else f"{r['L']} ({r['rule']})"
        if r["n_above"] == 0:
            ab = "keine"
        elif r["above"] is not None and r["n_above"] <= 12:
            ab = compress(r["above"])
        else:
            ab = f"{r['n_above']} Werte, größtes {r['maxfail']}"
        c0 = "–" if r["c0"] is None else r["c0"]
        v = "; ".join(r["verdict"]) if r["verdict"] else ("ok" if r["U"] is not None else "ok (nur q^(t+1))")
        out(f"| {r['cell']} | {r['Dq']} | {c0}, {r['c1']} | {r['x0']} | {r['bound']} | {L} | {U} | {ab} | {v} |")
    return rows, refuted


def compare_astra(rows, astra=ASTRA, out=print):
    dev = []
    by = {r["cell"]: r for r in rows}
    for cell, (Dq, c0, c1, x0, bound) in astra.items():
        r = by[cell]
        mine_bound = r["bound"]
        diffs = []
        if r["Dq"] != Dq: diffs.append(f"D/q {Dq} vs {r['Dq']}")
        if r["c0"] != c0: diffs.append(f"LHS(x0-1) {c0} vs {r['c0']}")
        if r["c1"] != c1: diffs.append(f"LHS(x0) {c1} vs {r['c1']}")
        if r["x0"] != x0: diffs.append(f"x0 {x0} vs {r['x0']}")
        if bound != mine_bound:
            tag = " (Zusatz der Antwort, nicht aus (1))" if cell in ASTRA_ZUSATZ and bound == mine_bound + 1 else ""
            diffs.append(f"Schranke {bound} vs {mine_bound}{tag}")
        out(f"Astra {cell}: " + ("; ".join(diffs) if diffs else "gleich"))
        if diffs and not (cell in ASTRA_ZUSATZ and len(diffs) == 1 and bound == mine_bound + 1):
            dev.append((cell, diffs))
    return dev


def negative_controls(best, best_all, lows):
    """Each control must make the detector fire."""
    ok = True
    sink = lambda *a, **k: None
    # N1: inflate RHS (D/q -> D): bounds must exceed known upper bounds somewhere
    real_params = params

    def fake_params(t, k, q):
        n, J, s, D = real_params(t, k, q)
        return n, J, s, D * q
    globals()["params"] = fake_params
    try:
        _, refuted = evaluate(best, best_all, lows, out=sink)
    finally:
        globals()["params"] = real_params
    print(f"N1 RHS times q: detector fires in {len(refuted)} cells", "OK" if refuted else "FAIL")
    ok &= bool(refuted)
    # N2: fake upper bound below the bound for (4,6,4)
    fake = dict(best); fake[(4, 4, 6)] = 270
    for kk in range(7, 30):
        if (4, 4, kk) in fake:
            fake[(4, 4, kk)] = max(fake[(4, 4, kk)], 270)
    _, refuted = evaluate(fake, fake, lows, out=sink)
    hit = any(c == (4, 6, 4) for c, _ in refuted)
    print("N2 fake upper 270 for (4,6,4): detector fires", "OK" if hit else "FAIL")
    ok &= hit
    # N3: mutated Astra row must be reported as deviation
    rows, _ = evaluate(best, best_all, lows, out=sink)
    mut = dict(ASTRA); mut[(3, 5, 3)] = (18, 16, 19, 6, 33)
    dev = compare_astra(rows, mut, out=sink)
    hit = any(c == (3, 5, 3) for c, _ in dev)
    print("N3 mutated Astra row (3,5,3): deviation reported", "OK" if hit else "FAIL")
    ok &= hit
    # N4: non-monotone toy predicate must show failures above x0 (scan does not stop at x0)
    toy = lambda x: x in (3, 4, 7) or x >= 9
    x02, fail2 = first_and_failures(toy, 11)
    hit = x02 == 3 and [x for x in fail2 if x > x02] == [5, 6, 8]
    print("N4 non-monotone toy: failures above x0 found", "OK" if hit else "FAIL")
    ok &= hit
    return ok


def main():
    best, best_all = load_upper(sys.argv[1])
    lows = load_lower(sys.argv[2])
    if "--negative" in sys.argv:
        ok = negative_controls(best, best_all, lows)
        print("NEGATIVE CONTROLS:", "ALL FIRED" if ok else "SOME DID NOT FIRE")
        sys.exit(0 if ok else 1)
    print("## Positive controls")
    pc = positive_controls(best, lows)
    print("POSITIVE CONTROLS:", "OK" if pc else "FAIL")
    if not pc:
        sys.exit(1)
    print("\n## Evaluation of (1), cells (t, t+2, q), 2<=q<=9, q<=t<=10\n")
    rows, refuted = evaluate(best, best_all, lows)
    print("\n## Comparison with the Astra table\n")
    dev = compare_astra(rows)
    print("\n## Summary")
    print(f"cells: {len(rows)}; cells with ca-tools upper bound: {sum(r['U'] is not None for r in rows)}")
    print(f"refutation findings: {len(refuted)}")
    for c, v in refuted:
        print("  ", c, "; ".join(v))
    nm = [r["cell"] for r in rows if r["n_above"] > 0]
    print(f"cells where (1) fails at some x > x0 (non-monotone): {len(nm)} {nm}")
    print(f"deviations from Astra table (besides the stated Zusatz): {len(dev)} {dev}")


if __name__ == "__main__":
    main()
