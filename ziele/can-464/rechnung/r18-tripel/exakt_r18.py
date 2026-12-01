"""Exact check of the feasible vertex of LP(r14) + point 7 + point 8 at the first feasible x (round 18).

Usage: python3 -I exakt_r18.py t,k,q:x ...
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent / 'r14-astra-lp'))
from exakt import solve_lp, exact_point  # noqa: E402
from rechne_r18 import build  # noqa: E402

for arg in sys.argv[1:]:
    cell, x = arg.split(':')
    t, k, q = (int(v) for v in cell.split(','))
    x = int(x)
    m = build(t, q, x, '+P7+P8')
    h, st, data = solve_lp(m)
    point, ok, bad, neg = exact_point(m, h, data)
    print(f'({t},{k},{q}) x={x} (N={q**t+x}) +P7+P8: HiGHS {st}; exact vertex: '
          f'{"all rows hold exactly" if ok else "NOT EXACT: %d rows violated, %d negative" % (len(bad), len(neg))}; '
          f'S = {point.get(("S",), 0)}')
