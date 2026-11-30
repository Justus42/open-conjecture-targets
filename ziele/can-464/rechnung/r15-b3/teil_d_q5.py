"""Rechnertest B3, part (d): q = 5, e > 0, random samples of strength-3 sets U in Z_5^6 with |U| = 125 + e.
Generators (seed fixed):
  G1  RS OA(125;3,6,5) plus e random extra words (e = 1..8)
  G2  random walk: from the RS OA remove r random words (r = 1..4) and repair greedily without re-adding the removed words (word covering most
      uncovered 3-column tuples, random tie-break) until strength 3 holds; repeat on the result (walk length 12).
Every link of B3 is tested on every sample.  Usage: python3 -I teil_d_q5.py SEED"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from itertools import combinations
import numpy as np
from b3lib import link_data, all_words, strength_ok
from rs_oa import rs_oa_prime

q, n = 5, 6
seed = int(sys.argv[1]) if len(sys.argv) > 1 else 20261130
rng = np.random.default_rng(seed)
W = all_words(q, n)
TS = list(combinations(range(n), 3))
code = lambda A, T: A[:, T[0]].astype(np.int64) * 25 + A[:, T[1]] * 5 + A[:, T[2]]
WC = [code(W, T) for T in TS]

def repair(U, tabu):
    U = [tuple(r) for r in U]
    tabu_idx = np.array([int(np.dot(t, 5 ** np.arange(n - 1, -1, -1))) for t in tabu], dtype=np.int64)
    while True:
        A = np.array(U, dtype=np.int8)
        unc = []
        for T in TS:
            cov = np.zeros(125, bool); cov[code(A, T)] = True
            unc.append(~cov)
        score = sum(u[wc] for u, wc in zip(unc, WC)).astype(np.int64)
        if len(tabu_idx): score[tabu_idx] = -1
        if score.max() <= 0:
            return np.unique(A, axis=0)
        best = np.flatnonzero(score == score.max())
        U.append(tuple(W[rng.choice(best)]))

RS = rs_oa_prime(5)
samples = []
for e in range(1, 9):
    for _ in range(6):
        extra = W[rng.choice(len(W), size=40, replace=False)]
        pool = [tuple(r) for r in RS]
        S = set(pool)
        for r in extra:
            if len(S) == 125 + e: break
            S.add(tuple(r))
        samples.append(('G1', np.array(sorted(S), dtype=np.int8)))
for walk in range(8):
    U = RS.copy()
    for step in range(12):
        r = int(rng.integers(1, 5))
        keep = np.ones(len(U), bool); keep[rng.choice(len(U), size=r, replace=False)] = False
        U = repair(U[keep], [tuple(w) for w in U[~keep]])   # removed words may not be re-added
        if len(U) - 125 > 12:          # keep e small; restart from RS
            U = RS.copy(); continue
        samples.append(('G2', U.copy()))

stats = {}
viol = []
for g, U in samples:
    assert strength_ok(U, q, 3)
    chk, d = link_data(U, q, W=W)
    key = (g, d['e'])
    st = stats.setdefault(key, [0, 0, 0, None])
    st[0] += 1; st[1] = max(st[1], d['H2']); st[2] = d['F']
    ratio = d['H2'] / d['F'] if d['F'] > 0 else None
    if ratio is not None: st[3] = max(st[3] or 0, ratio)
    if not all(chk.values()):
        viol.append((g, d['e'], [k for k, v in chk.items() if not v]))
print(f'seed={seed} samples={len(samples)}')
for (g, e), (cnt, mh, F, rt) in sorted(stats.items()):
    print(f'  {g} e={e:2d}: samples={cnt:3d} max H2={mh:4d} F(e)={F:5d} max H2/F={rt if rt is None else round(rt,4)}')
print('violations:', viol if viol else 'none')
