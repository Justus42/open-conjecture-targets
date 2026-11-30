"""Step 4b: integer program on the full (non-averaged) model, families 1-6, no prefilter.

For a cell: first the LP relaxation of the full model (cross-check against the averaged LP),
then for x = x_start, x_start + 1, ... the IP feasibility problem with HiGHS, total budget
`budget` seconds for the cell.  An integer point that HiGHS finds is checked exactly row by row.
Infeasibility of the IP is HiGHS's floating-point verdict; no exact certificate (see report).

Usage: python3 -I rechne_ip.py t,k,q [budget_seconds]
"""
import sys
import time
from fractions import Fraction as Fr
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from astra_lp import build_full, build_avg  # noqa: E402
from exakt import solve_lp  # noqa: E402

LATTE = {(2, 2): 5, (3, 2): 10, (4, 2): 21, (3, 3): 33, (4, 3): 111, (4, 4): 340}


def first_feasible_lp(builder, t, q, xmax):
    for x in range(0, xmax + 1):
        _, st, _ = solve_lp(builder(t, q, x))
        if st == 'Optimal':
            return x
    return None


def main():
    t, k, q = (int(a) for a in sys.argv[1].split(','))
    budget = float(sys.argv[2]) if len(sys.argv) > 2 else 1800.0
    latte = LATTE[(t, q)]
    xmax = latte - q ** t
    t0 = time.time()
    x_avg = first_feasible_lp(build_avg, t, q, xmax)
    x_full = first_feasible_lp(build_full, t, q, xmax)
    print(f'({t},{k},{q}): LP averaged first feasible x = {x_avg}, LP full model first feasible x = {x_full} '
          f'[{time.time()-t0:.1f}s]', flush=True)
    x = x_full if x_full is not None else 0
    while x <= xmax:
        left = budget - (time.time() - t0)
        if left <= 5:
            print(f'  budget exhausted before x={x}: IP result open (>= {q**t + x} not decided)')
            break
        m = build_full(t, q, x)
        t1 = time.time()
        h, st, data = solve_lp(m, integer=True, time_limit=left)
        dt = time.time() - t1
        print(f'  x={x} (N={q**t+x}): HiGHS MIP status {st} [{dt:.1f}s]', flush=True)
        if st == 'Optimal':
            names = data[0]
            sol = h.getSolution().col_value
            point = {names[j]: Fr(round(v)) for j, v in enumerate(sol) if round(v) != 0}
            maxdev = max(abs(v - round(v)) for v in sol)
            bad, neg, unk = m.evaluate(point)
            print(f'  integer point at x={x}: rounding deviation {maxdev:.2e}; exact check: '
                  f'{"all rows hold" if not bad and not neg else "%d rows violated" % len(bad)}; S = {point.get(("S",))}')
            N = q ** t + x
            print(f'  RESULT IP: smallest feasible x = {x} given infeasibility below (HiGHS), N >= {N}; '
                  f'bar {latte}: {"ok" if N <= latte else "VIOLATED"}')
            break
        if st != 'Infeasible':
            print(f'  IP at x={x} not decided ({st}); stop')
            break
        x += 1
    print(f'  total {time.time()-t0:.1f}s')


if __name__ == '__main__':
    main()
