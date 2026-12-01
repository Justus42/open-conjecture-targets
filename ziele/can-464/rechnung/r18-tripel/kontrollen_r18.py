"""Controls for the round-18 add-on (tripel_lp.py).

Positive: real covering arrays from chrispbsmolen/ca-tools @ 7f522b4 (as in round 14) and three
variants each; every row of  averaged LP (families 1-6) + point 7 + point 8  must hold exactly at the
computed point.  Point 8 is also checked per child (c, alpha) directly on the array.
Negative: deliberately falsified rows must fail on at least one real array.
Sanity: the unordered class sizes add up to C(q^k, 3).

Usage: python3 -I kontrollen_r18.py <path to a ca-tools checkout containing 7f522b4>
"""
import random
import sys
import time
from math import comb
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent / 'r14-astra-lp'))
from astra_lp import build_avg, profile_full, average_point  # noqa: E402
from kontrollen import ARRAYS, load, is_ca, variants  # noqa: E402
import tripel_lp as T  # noqa: E402


def build(t, q, x, falsify=None):
    m = build_avg(t, q, x)
    T.add_point7(m, t, q, x, falsify=falsify)
    T.add_point8(m, t, q, x, falsify=falsify)
    return m


def main():
    repo = sys.argv[1]
    rng = random.Random(20261201)
    for t, q in sorted({(a[0], a[1]) for a in ARRAYS}):
        k = t + 2
        tot = sum(T.unordered_size(k, q, ty) for ty in T.all_utypes(k, q))
        print(f'sanity ({t},{k},{q}): sum of class sizes {tot} == C(q^k,3) {comb(q**k, 3)}: {tot == comb(q**k, 3)};'
              f' {len(T.all_utypes(k, q))} triple classes')
    bad_total = 0
    neg = {}
    for t, q, path, keep in ARRAYS:
        txt, rows = load(repo, path)
        if keep is not None:
            rows = [tuple(r[c] for c in keep) for r in rows]
        print(f'== ({t},{t+2},{q}) {path} cols {keep or "all"} N={len(rows)}')
        for name, R in variants(rows, t, q, rng):
            t0 = time.time()
            assert is_ca(R, t, q), name
            x = len(R) - q ** t
            P = average_point(profile_full(R, q), t, q)
            P.update(T.triple_point(R, q))
            m = build(t, q, x)
            bad, ng, unk = m.evaluate(P)
            new = [r for r in m.rows if r[0][0] in ('P7', 'P8')]
            p8 = T.p8_full_check(R, q, t)
            p8bad = [r for r in p8 if not (r[5] and r[6])]
            slack = min(r[4] - r[3] for r in p8)
            print(f'   {name:20s} N={len(R):4d} x={x:3d} rows {len(m.rows)} (new {len(new)}), vars {len(m.vars)}: '
                  f'violated {len(bad)}, neg {len(ng)}, unknown {len(unk)}; P8 per child violated {len(p8bad)} '
                  f'(min slack of P8b {slack}) [{time.time()-t0:.0f}s]')
            for b in bad[:5]:
                print('      VIOLATED', b)
            bad_total += len(bad) + len(ng) + len(unk) + len(p8bad)
            if name == 'original':
                for fz in ('face-lo', 'ball', 'P8a', 'P8b'):
                    mf = build(t, q, x, falsify=fz)
                    b, _, _ = mf.evaluate(P)
                    neg.setdefault(fz, []).append(((t, q), len(b)))
    print()
    print('NEGATIVE CONTROLS (falsified row, violated rows per real array):')
    for fz, lst in neg.items():
        print('  ', fz, ' '.join(f'({t},{t+2},{q}):{h}' for (t, q), h in lst),
              '-> fires' if any(h for _, h in lst) else '-> DOES NOT FIRE')
    print()
    print('POSITIVE CONTROL:', 'PASSED (no violated row at any real array)' if bad_total == 0 else f'FAILED ({bad_total})')


if __name__ == '__main__':
    main()
