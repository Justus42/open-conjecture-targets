#!/usr/bin/env python3
"""Brute-force check of the ball/sphere table of link 4 (n = q+1).

For q = 3, 5, 7 all words w in Q^n are enumerated (numpy); u = 0 and u' is a
word with delta nonzero leading coordinates (value 1). Additionally a second
choice of u' (random nonzero values, random positions) checks that the values
depend only on delta. Positive control: |B_1| = q^2 and |S_2| = C(n,2)(q-1)^2
must be reproduced. Negative control: a deliberately altered table entry must
be reported as mismatch.
"""
import itertools
import random
from math import comb

import numpy as np


def table_formula(q):
    return {
        1: (q, q * (q - 1), q * (q - 1) * (q - 2)),
        2: (2, 2 * q - 3, 3 * q * q - 8 * q + 6),
        3: (0, 3, 6 * (q - 2)),
        4: (0, 0, 6),
    }


def all_words(q, n):
    idx = np.indices((q,) * n, dtype=np.int8).reshape(n, -1).T
    return idx


def counts(W, u, v):
    du = (W != u).sum(axis=1)
    dv = (W != v).sum(axis=1)
    return (int(((du <= 1) & (dv <= 1)).sum()),
            int(((du <= 1) & (dv == 2)).sum()),
            int(((du == 2) & (dv == 2)).sum()))


def run(q, formula, rng):
    n = q + 1
    W = all_words(q, n)
    u = np.zeros(n, dtype=np.int8)
    du = (W != u).sum(axis=1)
    ok = int((du <= 1).sum()) == q * q and int((du == 2).sum()) == comb(n, 2) * (q - 1) ** 2
    print('  q=%d positive control |B1|=%d |S2|=%d -> %s' % (
        q, int((du <= 1).sum()), int((du == 2).sum()), 'OK' if ok else 'FAIL'))
    mism = 0
    for delta in range(1, n + 1):
        exp = formula.get(delta, (0, 0, 0))
        for trial in range(3):
            v = np.zeros(n, dtype=np.int8)
            if trial == 0:
                pos = list(range(delta))
                vals = [1] * delta
            else:
                pos = rng.sample(range(n), delta)
                vals = [rng.randrange(1, q) for _ in pos]
            uu = np.array([rng.randrange(q) for _ in range(n)], dtype=np.int8) if trial == 2 else u
            v = uu.copy()
            for p, a in zip(pos, vals):
                v[p] = (v[p] + a) % q
            got = counts(W, uu, v)
            got_sw = counts(W, v, uu)
            # symmetry claim: B1(u) cap S2(u') vs B1(u') cap S2(u)
            if got != exp or got_sw != exp:
                mism += 1
                print('    MISMATCH q=%d delta=%d trial=%d got=%s swapped=%s expected=%s' % (
                    q, delta, trial, got, got_sw, exp))
    return ok, mism


rng = random.Random(20261130)
total = 0
for q in (3, 5, 7):
    ok, mism = run(q, table_formula(q), rng)
    print('q=%d: mismatches=%d' % (q, mism))
    total += mism + (0 if ok else 1)

# negative control: altered entry must be detected
bad = table_formula(5)
bad[2] = (2, 2 * 5 - 3, 3 * 25 - 8 * 5 + 5)
_, mism = run(5, bad, rng)
print('NEG-CONTROL', 'detected' if mism > 0 else 'MISSED', '(altered S2 cap S2 entry at delta=2, q=5)')
print('TOTAL FAILS:', total)
