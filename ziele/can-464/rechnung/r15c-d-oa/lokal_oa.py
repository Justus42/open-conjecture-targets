"""Runde 15c (q = 5 only): start = OA(125;3,6,5) (doubly-extended RS [6,3,4]_5) plus e random words.
Derived from rechnung/r15b-d-lokal/lokal.py (Runde 15b); only the start and the reporting changed.
Mode 'vortest': per e build one start and report whether a swap move exists (no search).
Original description of the search:
Runde 15b, Punkt 3: local search for sets U in Z_q^n (n = q+1) of strength n-3 with |U| = q^(n-3) + e
that maximise H_2 (number of words at distance >= 3 from U), compared with F(e) = q(3q-4)e^2 - 2qe of claim B3.
Moves: swap (add a word outside U, remove a word of U whose (n-3)-tuples stay covered); simulated annealing on H_2.
Starts: greedy random covering far from any fixed array, thinned to size q^(n-3)+e.
Stops immediately and reports if H_2 > F(e).
Usage: python3 -I lokal_oa.py 5 e_min e_max seconds_per_e seed [restarts] [neg|vortest]"""
import sys, time, math
from itertools import combinations, product
import numpy as np

q, emin, emax, secs, seed = (int(a) for a in sys.argv[1:6])
restarts = int(sys.argv[6]) if len(sys.argv) > 6 else 4
NEG = len(sys.argv) > 7 and sys.argv[7] == 'neg'
VORTEST = len(sys.argv) > 7 and sys.argv[7] == 'vortest'
assert q == 5   # negative control: test the false bound F(e) - 1
rng = np.random.default_rng(seed)
n = q + 1; v = n - 3
W = np.array(list(product(range(q), repeat=n)), dtype=np.int16)
NW = len(W)
pw = q ** np.arange(n - 1, -1, -1)
# radius-2 balls as index arrays
offs = []
for r in range(3):
    for pos in combinations(range(n), r):
        for vals in product(range(1, q), repeat=r):
            d = np.zeros(n, dtype=np.int16); d[list(pos)] = vals; offs.append(d)
offs = np.array(offs)
BALL = np.array([((W[i] + offs) % q) @ pw for i in range(NW)], dtype=np.int32)          # NW x |B_2|
TS = list(combinations(range(n), v))
TC = np.stack([j * q ** v + (W[:, T] @ (q ** np.arange(v - 1, -1, -1))) for j, T in enumerate(TS)], axis=1).astype(np.int32)
NT = len(TS) * q ** v
# RS reference for q = 5 (only to report the overlap with the doubly-extended RS code)
RSset = set()
if q == 5:
    cols = [[pow(a, i, 5) if not (a == 0 and i == 0) else 1 for i in range(3)] for a in range(5)] + [[0, 0, 1]]
    G = np.array(cols).T
    RSset = {int(((np.array(c) @ G) % 5) @ pw) for c in product(range(5), repeat=3)}

def F(e): return q * (3 * q - 4) * e * e - 2 * q * e - (1 if NEG else 0)

class State:
    def __init__(self, U):
        self.inU = np.zeros(NW, bool); self.cnt = np.zeros(NW, np.int32); self.tc = np.zeros(NT, np.int32)
        self.U = []; self.pos = {}
        for w in U: self.add(w)
        self.H2 = int((self.cnt == 0).sum())
    def add(self, w):
        b = BALL[w]; lost = int((self.cnt[b] == 0).sum()); self.cnt[b] += 1; self.tc[TC[w]] += 1
        self.inU[w] = True; self.pos[w] = len(self.U); self.U.append(w); return -lost
    def remove(self, w):
        b = BALL[w]; self.cnt[b] -= 1; gained = int((self.cnt[b] == 0).sum()); self.tc[TC[w]] -= 1
        self.inU[w] = False; i = self.pos.pop(w); last = self.U.pop()
        if last != w: self.U[i] = last; self.pos[last] = i
        return gained
    def removable(self, w): return bool((self.tc[TC[w]] >= 2).all())

def greedy_start(M):
    """random greedy covering, padded with random words or thinned to M words; None if it cannot be thinned"""
    S = State([])
    order = rng.permutation(NW)
    while (S.tc == 0).any():
        sc = (S.tc[TC] == 0).sum(axis=1); sc[S.inU] = -1
        best = np.flatnonzero(sc == sc.max()); S.add(int(rng.choice(best)))
    while len(S.U) < M:                      # greedy cover smaller than M: pad with random words
        w = int(rng.integers(NW))
        if not S.inU[w]: S.add(w)
    while len(S.U) > M:
        cand = [w for w in S.U if S.removable(w)]
        if not cand: return None
        S.remove(int(rng.choice(cand)))
    S.H2 = int((S.cnt == 0).sum())
    return S if len(S.U) == M else None

def oa_start(M):
    """RS OA plus M - 125 distinct random words outside it"""
    U = list(RSset)
    extra = [int(w) for w in rng.permutation(NW) if int(w) not in RSset][:M - len(U)]
    S = State(U + extra)
    return S

def swap_possible(S, tries=2000):
    """is there a word outside U and a removable word of U (after adding it)?"""
    for _ in range(tries):
        win = int(rng.integers(NW))
        if S.inU[win]: continue
        S.add(win)
        ok = any(w != win and S.removable(w) for w in S.U)
        S.remove(win)
        if ok: return True
    return False

def anneal(S, e, deadline):
    best = S.H2; T0 = 2.0; it = 0; t0 = time.time()
    while time.time() < deadline:
        it += 1
        frac = (time.time() - t0) / max(1e-9, deadline - t0)
        T = T0 * (1 - frac) + 0.05
        win = int(rng.integers(NW))
        if S.inU[win]: continue
        d = S.add(win)
        out = None
        for _ in range(30):
            w = S.U[int(rng.integers(len(S.U)))]
            if w != win and S.removable(w): out = w; break
        if out is None: S.remove(win); continue
        d += S.remove(out)
        if d >= 0 or rng.random() < math.exp(d / T):
            S.H2 += d
            if S.H2 > best: best = S.H2
            if S.H2 > F(e):
                return best, it, True
        else:
            S.remove(win); S.add(out)
    return best, it, False

print(f'q={q} n={n} strength={v} seed={seed} seconds_per_e={secs} restarts={restarts} vortest={VORTEST}', flush=True)
if VORTEST:
    for e in range(emin, emax + 1):
        t0 = time.time(); S = oa_start(q ** v + e)
        ok = (S.tc > 0).all() and len(S.U) == q ** v + e
        print(f'  e={e:2d}: start set built={ok} size={len(S.U)} H2={S.H2} swap move possible={swap_possible(S)} ({time.time()-t0:.1f}s)', flush=True)
    sys.exit(0)
for e in range(emin, emax + 1):
    M = q ** v + e
    overall = -1; tot_it = 0; starts = 0; rs_overlap = []
    deadline_e = time.time() + secs
    for r in range(restarts):
        S = None
        S = oa_start(M)
        starts += 1
        if S.H2 > F(e):
            print(f'  e={e}: VIOLATION at start H2={S.H2} > F(e)={F(e)}; U=', sorted(S.U)); sys.exit(2)
        best, it, viol = anneal(S, e, time.time() + (deadline_e - time.time()) / (restarts - r))
        tot_it += it; overall = max(overall, best)
        if RSset: rs_overlap.append(len(RSset & set(S.U)))
        # consistency: recompute H2 from scratch
        assert S.H2 == int((S.cnt == 0).sum()) and (S.tc > 0).all() and len(S.U) == M
        if viol:
            print(f'  e={e}: VIOLATION H2={S.H2} > F(e)={F(e)}; U=', sorted(S.U)); sys.exit(2)
    ratio = overall / F(e) if F(e) > 0 else float('nan')
    extra = f' overlap with RS at end: {rs_overlap}' if RSset else ''
    print(f'  e={e:2d} M={M} max H2={overall} F(e)={F(e)} max H2/F={ratio:.4f} starts={starts} moves={tot_it}{extra}', flush=True)
