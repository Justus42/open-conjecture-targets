"""Step 4a: averaged LP (families 1-6) with and without the prefilter (1) of B2.

For each cell: smallest x at which the LP is feasible (x_LP), smallest x at which (1) holds (x_B2),
result x* = smallest x where both hold.  Exact Farkas certificate at x_LP - 1, exact feasible vertex
at x_LP, monotonicity check above.

Usage: python3 -I rechne_lp.py [cells...]   e.g. 4,6,4
Writes zertifikate/lp_<t>_<k>_<q>_x<x>.txt and prints a summary.
"""
import sys
import time
from fractions import Fraction as Fr
from math import lcm
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from astra_lp import build_avg, b2_lhs_ok  # noqa: E402
from exakt import solve_lp, exact_point, farkas, check_farkas  # noqa: E402

LATTE = {(2, 2): 5, (3, 2): 10, (4, 2): 21, (3, 3): 33, (4, 3): 111, (4, 4): 340}
OUT = Path(__file__).resolve().parent / 'zertifikate'


def write_cert(path, t, q, x, cert, comb_c, comb_r):
    den = 1
    for w in cert.values():
        den = lcm(den, w.denominator)
    with open(path, 'w') as f:
        f.write(f'# Farkas certificate, averaged model (families 1-6, without prefilter), t={t} k={t+2} q={q} x={x}\n')
        f.write('# rows: id | weight (exact) ; signs: >=0 on <= rows, <=0 on >= rows, free on == rows\n')
        f.write(f'# common denominator {den}; weighted sum of the rows gives  sum_j c_j z_j  <=/== {comb_r}\n')
        f.write('# with every c_j >= 0 (variables z_j >= 0), hence 0 <= {} : contradiction\n'.format(comb_r))
        for rid, w in sorted(cert.items(), key=lambda kv: str(kv[0])):
            f.write(f'{rid!r} | {w}\n')
        f.write('# combined coefficients (nonzero only)\n')
        for v, a in sorted(comb_c.items(), key=lambda kv: str(kv[0])):
            if a != 0:
                f.write(f'#   {v!r} : {a}\n')


def run(t, q):
    k = t + 2
    latte = LATTE[(t, q)]
    xmax = latte - q ** t
    res = {}
    x_lp = None
    feas = {}
    t0 = time.time()
    for x in range(0, xmax + 1):
        m = build_avg(t, q, x)
        h, st, data = solve_lp(m)
        feas[x] = st
        if st == 'Optimal':
            x_lp = x
            break
        if st != 'Infeasible':
            print(f'  ({t},{k},{q}) x={x}: HiGHS status {st}')
    x_b2 = next(x for x in range(0, 10 ** 6) if b2_lhs_ok(t, q, x)[0])
    res['x_lp'] = x_lp
    res['x_b2'] = x_b2
    print(f'({t},{k},{q}): LP alone first feasible x = {x_lp} (N = {None if x_lp is None else q**t + x_lp}); '
          f'B2 (1) first x = {x_b2} (N = {q**t + x_b2}); [{time.time()-t0:.1f}s]')
    if x_lp is None:
        print('  LP infeasible up to the bar: PROGRAM OR DRAFT WRONG')
        return res
    # exact feasible vertex at x_lp
    m = build_avg(t, q, x_lp)
    h, st, data = solve_lp(m)
    point, ok, bad, neg = exact_point(m, h, data)
    print(f'  exact vertex at x={x_lp}: {"all rows hold exactly" if ok else "NOT EXACT: %d rows violated" % len(bad)}'
          f'; S = {point.get(("S",), 0)}')
    res['point_ok'] = ok
    # exact certificate at x_lp - 1
    if x_lp > 0:
        m = build_avg(t, q, x_lp - 1)
        cert, st = farkas(m)
        if cert is None:
            print(f'  Farkas LP at x={x_lp-1}: {st} (no certificate)')
            res['cert_ok'] = False
        else:
            ok, comb_c, comb_r = check_farkas(m, cert)
            OUT.mkdir(exist_ok=True)
            path = OUT / f'lp_{t}_{k}_{q}_x{x_lp-1}.txt'
            write_cert(path, t, q, x_lp - 1, cert, comb_c, comb_r)
            print(f'  exact Farkas certificate at x={x_lp-1}: {"valid" if ok else "INVALID"}, '
                  f'{len(cert)} rows with nonzero weight, combined rhs {comb_r}; file {path.name}')
            res['cert_ok'] = ok
    # monotonicity above: feasible at x_lp .. xmax ?
    mono = []
    for x in sorted(set([x_lp + 1, x_lp + 2, (x_lp + xmax) // 2, xmax])):
        if x_lp < x <= xmax:
            _, st, _ = solve_lp(build_avg(t, q, x))
            mono.append((x, st))
    print('  above x_LP:', ', '.join(f'x={x}: {st}' for x, st in mono))
    xs = max(x_lp, x_b2)
    N = q ** t + xs
    print(f'  RESULT with prefilter: x* = {xs}, N >= {N}; bar {latte}: {"ok" if N <= latte else "VIOLATED"}')
    if x_b2 > x_lp:
        ok1, lhs, rhs = b2_lhs_ok(t, q, xs - 1)
        print(f'  certificate at x={xs-1} is (1) of B2: lhs {lhs} < {rhs}')
    res['N'] = N
    return res


def main():
    cells = [(2, 2), (3, 2), (4, 2), (3, 3), (4, 3), (4, 4)]
    if len(sys.argv) > 1:
        cells = [tuple(int(a) for a in c.split(','))[0::2] for c in sys.argv[1:]]
    import highspy
    print('highspy', highspy.__version__ if hasattr(highspy, '__version__') else '?')
    for t, q in cells:
        run(t, q)


if __name__ == '__main__':
    main()
