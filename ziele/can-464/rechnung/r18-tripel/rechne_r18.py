"""Round 18: smallest x with a feasible LP for  LP(r14) + add-ons, with and without prefilter (1) of B2.

Variants:  base = families 1-6 (round 14);  +P7 = point 7;  +P8 = point 8 (forms a and b);  +P7+P8.
Floating point verdicts of HiGHS (no exact certificate in this round).

Usage: python3 -I rechne_r18.py [t,k,q ...]
"""
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent / 'r14-astra-lp'))
from astra_lp import build_avg, b2_lhs_ok  # noqa: E402
from exakt import solve_lp  # noqa: E402
import tripel_lp as T  # noqa: E402

CELLS = [(2, 2), (3, 2), (4, 2), (3, 3), (4, 3), (4, 4)]
BAR_TRUE = {(2, 2): 5, (3, 2): 10, (4, 2): 21, (3, 3): 33}          # never above
BAR_LP = {(2, 2): 5, (3, 2): 10, (4, 2): 20, (3, 3): 30, (4, 3): 92, (4, 4): 275}   # never below
UPPER = {(2, 2): 5, (3, 2): 10, (4, 2): 21, (3, 3): 33, (4, 3): 111, (4, 4): 340}

VARIANTS = {
    'base': ((), ()),
    '+P7': (('atoms', 'faces', 'ball'), ()),
    '+P8': ((), ('P8a', 'P8b')),
    '+P8b': ((), ('P8b',)),
    '+P7+P8': (('atoms', 'faces', 'ball'), ('P8a', 'P8b')),
}


def build(t, q, x, var):
    p7, p8 = VARIANTS[var]
    m = build_avg(t, q, x)
    if p7:
        T.add_point7(m, t, q, x, parts=p7)
    if p8:
        if 'P8a' in p8 and not p7:
            T.add_point7(m, t, q, x, parts=())          # only declares the Y variables (unconstrained >= 0)
        T.add_point8(m, t, q, x, which=p8)
    return m


def first_feasible(t, q, var):
    k = t + 2
    x0 = BAR_LP[(t, q)] - q ** t - 1
    log = []
    for x in range(max(x0, 0), UPPER[(t, q)] - q ** t + 1):
        m = build(t, q, x, var)
        _, st, _ = solve_lp(m)
        log.append((x, st))
        if st == 'Optimal':
            return x, log, len(m.rows), len(m.vars)
        if st != 'Infeasible':
            log.append((x, 'UNCLEAR ' + st))
    return None, log, None, None


def main():
    cells = CELLS
    if len(sys.argv) > 1:
        cells = [tuple(int(v) for v in a.split(','))[::2] for a in sys.argv[1:]]
    for t, q in cells:
        k = t + 2
        x_b2 = next(x for x in range(0, 10 ** 6) if b2_lhs_ok(t, q, x)[0])
        print(f'({t},{k},{q}): (1) of B2 first holds at x = {x_b2} (N = {q**t + x_b2})')
        for var in VARIANTS:
            t0 = time.time()
            x, log, nr, nv = first_feasible(t, q, var)
            if x is None:
                print(f'  {var:7s}: infeasible up to the upper value {UPPER[(t, q)]}: VIOLATION')
                continue
            N = q ** t + x
            Np = q ** t + max(x, x_b2)
            flags = []
            if (t, q) in BAR_TRUE and max(N, Np) > BAR_TRUE[(t, q)]:
                flags.append('ABOVE TRUE VALUE')
            if min(N, Np) < BAR_LP[(t, q)] and var != 'base':
                flags.append('BELOW LP VALUE')
            if any(s.startswith('UNCLEAR') for _, s in log):
                flags.append('unclear statuses: ' + str([l for l in log if str(l[1]).startswith('UNCLEAR')]))
            print(f'  {var:7s}: without prefilter N >= {N:4d} | with prefilter (1) N >= {Np:4d} '
                  f'| first feasible x = {x}, checked x = {log[0][0]}..{log[-1][0]} | rows {nr}, vars {nv} '
                  f'[{time.time()-t0:.1f}s] {" ".join(flags)}')
        sys.stdout.flush()


if __name__ == '__main__':
    main()
