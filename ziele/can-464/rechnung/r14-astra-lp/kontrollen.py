"""Positive and negative controls for astra_lp.py.

Positive: for real covering arrays from chrispbsmolen/ca-tools (support, no duplicate rows) and for
variants of them (column / symbol permutations, extra random rows, duplicated rows) every row of the
full and of the averaged model must hold exactly at the computed point.
Negative: deliberately falsified rows must fail on at least one real array.

Usage: python3 -I kontrollen.py <path to a ca-tools checkout at 7f522b4>
"""
import hashlib
import random
import subprocess
import sys
from itertools import combinations, product
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from astra_lp import build_full, build_avg, profile_full, average_point  # noqa: E402

CATOOLS_COMMIT = '7f522b458093adc09eda22310bd6a417fa0a7f74'
ARRAYS = [
    # (t, q, file, columns to keep)
    (2, 2, 'table/arrays/CA_5_2_4_2.txt', None),
    (3, 2, 'table/arrays/CA_10_3_5_2_fa048d2c.txt', None),
    (4, 2, 'table/arrays/CA_21_4_6_2_2c6505cd.txt', None),
    (3, 3, 'table/arrays/CA_33_3_6_3.txt', [0, 1, 2, 3, 4]),
    (3, 3, 'table/arrays/CA_33_3_6_3.txt', [1, 2, 3, 4, 5]),
    (4, 3, 'table/arrays/CA_111_4_6_3.txt', None),
    (4, 4, 'table/arrays/CA_340_4_6_4.txt', None),
]


def load(repo, path):
    txt = subprocess.run(['git', '-C', repo, 'show', CATOOLS_COMMIT + ':' + path],
                         check=True, capture_output=True, text=True).stdout
    return txt, [tuple(int(x) for x in line.split()) for line in txt.splitlines() if line.strip()]


def is_ca(rows, t, q):
    k = len(rows[0])
    for cs in combinations(range(k), t):
        if len(set(tuple(r[c] for c in cs) for r in rows)) != q ** t:
            return False
    return True


def variants(rows, t, q, rng):
    k = len(rows[0])
    out = [('original', list(rows))]
    perm = list(range(k))
    rng.shuffle(perm)
    sym = [rng.sample(range(q), q) for _ in range(k)]
    out.append(('permuted', [tuple(sym[c][r[perm[c]]] for c in range(k)) for r in rows]))
    extra = [tuple(rng.randrange(q) for _ in range(k)) for _ in range(3)]
    out.append(('plus 3 random rows', list(rows) + extra))
    out.append(('2 rows duplicated', list(rows) + [rows[0], rows[1]]))
    return out


def main():
    repo = sys.argv[1]
    rng = random.Random(20261130)
    total_bad = 0
    print('ca-tools commit', CATOOLS_COMMIT)
    neg_hits = {}
    for t, q, path, keep in ARRAYS:
        txt, rows = load(repo, path)
        sha = hashlib.sha256(txt.encode()).hexdigest()
        if keep is not None:
            rows = [tuple(r[c] for c in keep) for r in rows]
        assert len(rows[0]) == t + 2
        print(f'== ({t},{t+2},{q}) {path} sha256 {sha[:16]} cols {keep or "all"} N={len(rows)}')
        for name, R in variants(rows, t, q, rng):
            assert is_ca(R, t, q), name
            N = len(R)
            x = N - q ** t
            P = profile_full(R, q)
            full = build_full(t, q, x)
            bad, neg, unk = full.evaluate(P)
            avg = build_avg(t, q, x)
            Pa = average_point(P, t, q)
            bad2, neg2, unk2 = avg.evaluate(Pa)
            fams = sorted(set(r[0][0] for r in full.rows))
            print(f'   {name:20s} N={N:4d} S={P[("S",)]:4d} x={x:3d}  full: {len(full.rows):6d} rows, '
                  f'{len(full.vars):6d} vars, violated {len(bad)}, neg {len(neg)}, unknown {len(unk)} | '
                  f'averaged: {len(avg.rows)} rows, {len(avg.vars)} vars, violated {len(bad2)}, neg {len(neg2)}, unknown {len(unk2)}'
                  f'  families {",".join(fams)}')
            for b in (bad + bad2)[:10]:
                print('      VIOLATED', b)
            if unk or unk2:
                print('      UNKNOWN', (unk + unk2)[:5])
            total_bad += len(bad) + len(neg) + len(unk) + len(bad2) + len(neg2) + len(unk2)
            if name == 'original':
                for fz in ('F2-Zv', 'F3-root', 'F6-eq', 'F6-budget'):
                    m = build_full(t, q, x, falsify=fz)
                    b, _, _ = m.evaluate(P)
                    hit = [r for r in b if r[0][0] == fz[:2]]
                    neg_hits.setdefault(fz, []).append((t, q, path, len(hit)))
    print()
    print('NEGATIVE CONTROLS (falsified row, violated rows per real array):')
    for fz, lst in neg_hits.items():
        print('  ', fz, ' '.join(f'({t},{t+2},{q}):{h}' for t, q, _, h in lst),
              '-> fires' if any(h for *_, h in lst) else '-> DOES NOT FIRE')
    print()
    print('POSITIVE CONTROL:', 'PASSED (no violated row at any real array)' if total_bad == 0 else f'FAILED ({total_bad})')


if __name__ == '__main__':
    main()
