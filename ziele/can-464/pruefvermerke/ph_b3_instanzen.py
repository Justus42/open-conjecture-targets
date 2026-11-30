#!/usr/bin/env python3
"""Instance checks for claim B3 (links 1, 2, 5, 6, 7, 8, 9).

Part A  q=3, n=4: exhaustive over all sets U in Q^4 of strength 1 with
        |U| = 3 + e, e = 0..3 (WLOG 0000 in U, translation invariance):
        H_2 <= F(e); for e <= 1 (all sets) and e = 2 (every 50th set)
        additionally (I.7)-(I.12), (I.14) exactly.
Part B  q=5, n=6: sets U of strength 3 with distinct rows (RS-code based,
        perturbed and repaired): (I.7)-(I.14) and H_2 <= F(e) exactly.
Part C  full chain on random covering arrays CA(N;2,5,3) and CA(N;4,7,5),
        with repeated rows allowed: (I.3), (I.4), H_2 <= F(e) (link 8),
        final inequality (B3).
Controls: positive (known OA recognised; CA(11;2,5,3) found by search),
          negative (radius-1 holes against F, false bound F-1).
"""
import itertools
import random
import sys
from fractions import Fraction as Fr
from math import comb

import numpy as np

rng = random.Random(20261130)
FAILS = 0


def report(name, ok, extra=''):
    global FAILS
    print(('OK   ' if ok else 'FAIL ') + name + (('  ' + extra) if extra else ''))
    if not ok:
        FAILS += 1


def F(q, e):
    return q * (3 * q - 4) * e * e - 2 * q * e


# ---------------------------------------------------------------- helpers
def words(q, n):
    return np.indices((q,) * n, dtype=np.int8).reshape(n, -1).T.copy()


def is_ca(rows, strength, q):
    rows = np.asarray(rows)
    k = rows.shape[1]
    for T in itertools.combinations(range(k), strength):
        sub = rows[:, T].astype(np.int64)
        code = np.zeros(len(rows), dtype=np.int64)
        for c in range(strength):
            code = code * q + sub[:, c]
        if len(np.unique(code)) != q ** strength:
            return False
    return True


def analyse(U, q):
    """Exact quantities of links 0,3,5,6 for a set U (distinct rows) in Q^n."""
    U = np.unique(np.asarray(U, dtype=np.int8), axis=0)
    n = U.shape[1]
    Mn = len(U)
    W = words(q, n)
    D = (W[:, None, :] != U[None, :, :]).sum(axis=2)  # |W| x |U|
    mind = D.min(axis=1)
    inV = mind >= 2
    d2 = (D == 2).sum(axis=1)
    V = int(inV.sum())
    H2 = int((mind >= 3).sum())
    Sd = int(d2[inV].sum())
    SC = int((d2[inV] * (d2[inV] - 1) // 2).sum())
    DU = (U[:, None, :] != U[None, :, :]).sum(axis=2)
    iu = np.triu_indices(Mn, 1)
    pd = DU[iu]
    P = {dl: int((pd == dl).sum()) for dl in range(1, n + 1)}
    e = Mn - q ** (n - 3)

    def Qsum(sz, base):
        tot = 0
        for B in itertools.combinations(range(n), sz):
            if sz == 0:
                cnts = np.array([Mn])
            else:
                sub = U[:, B].astype(np.int64)
                code = np.zeros(Mn, dtype=np.int64)
                for c in range(sz):
                    code = code * q + sub[:, c]
                cnts = np.bincount(code, minlength=q ** sz)
            if cnts.min() < base:
                return None
            r = cnts - base
            tot += int((r * (r - 1) // 2).sum())
        return tot
    Q3 = Qsum(n - 3, 1)
    Q2 = Qsum(n - 4, q)
    return dict(n=n, M=Mn, e=e, V=V, H2=H2, Sd=Sd, SC=SC, P=P, Q3=Q3, Q2=Q2)


def check_links(a, q, tag, verbose=False):
    """Return list of violated statements (empty = all fine)."""
    bad = []
    e, P, s = a['e'], a['P'], q - 1
    if a['Q3'] is None or a['Q2'] is None:
        return ['not a CA of strength n-3']
    # (I.7)
    i7 = Fr(a['V']) - Fr(4, q + 1) * a['Sd'] + Fr(8, q * q - 1) * a['SC']
    if not a['H2'] <= i7:
        bad.append('I.7')
    if not a['V'] <= q ** q * s - q * q * e + q * P[1] + 2 * P[2]:
        bad.append('I.8')
    if not a['Sd'] >= q * (q + 1) // 2 * s * s * (q ** (q - 2) + e) - 2 * q * (q - 1) * P[1] \
            - 2 * (2 * q - 3) * P[2] - 6 * P[3]:
        bad.append('I.9')
    if not a['SC'] <= q * (q - 1) * (q - 2) * P[1] + (3 * q * q - 8 * q + 6) * P[2] \
            + 6 * (q - 2) * P[3] + 6 * P[4]:
        bad.append('I.10')
    if comb(q, 2) * P[1] + (q - 1) * P[2] + P[3] != comb(q + 1, 3) * e + a['Q3']:
        bad.append('I.11 eq')
    if not a['Q3'] <= comb(q + 1, 3) * comb(e, 2):
        bad.append('I.11 Q3')
    if comb(q, 3) * P[1] + comb(q - 1, 2) * P[2] + (q - 2) * P[3] + P[4] != \
            comb(q + 1, 4) * (q ** (q - 3) * comb(q, 2) + q * e) + a['Q2']:
        bad.append('I.12 eq')
    if not a['Q2'] <= comb(q + 1, 4) * comb(e, 2):
        bad.append('I.12 Q2')
    i14 = (-q * (q + 2) * e + Fr(48, q * q - 1) * a['Q2'] + Fr(q * (9 * q - 7), q + 1) * P[1]
           + Fr(18 * q * q - 32 * q + 22, q * q - 1) * P[2] + Fr(24, q + 1) * P[3])
    if not a['H2'] <= i14:
        bad.append('I.14')
    if not a['H2'] <= F(q, e):
        bad.append('I.13')
    if verbose:
        print('   %s e=%d H2=%d F=%d I14=%s' % (tag, e, a['H2'], F(q, e), i14))
    return bad


# ============================================================ Part A (q=3)
def partA():
    q, n = 3, 4
    W = words(q, n)
    NW = len(W)
    dist = (W[:, None, :] != W[None, :, :]).sum(axis=2)
    ball2 = [sum(1 << j for j in range(NW) if dist[i, j] <= 2) for i in range(NW)]
    full = (1 << NW) - 1
    colsym = [[sum(1 << i for i in range(NW) if W[i, c] == a) for a in range(q)] for c in range(n)]
    # column masks: bit (c*q+a) set if word has symbol a in column c
    cm = [sum(1 << (c * q + int(W[i, c])) for c in range(n)) for i in range(NW)]
    allcols = (1 << (n * q)) - 1
    # negative control: radius-1 holes vs F(e)
    ball1 = [sum(1 << j for j in range(NW) if dist[i, j] <= 1) for i in range(NW)]
    for e in range(0, 4):
        size = q + e
        cnt = 0
        maxH = -1
        viol = 0
        neg_hits = 0
        detail_bad = 0
        for rest in itertools.combinations(range(1, NW), size - 1):
            S = (0,) + rest
            c = 0
            for i in S:
                c |= cm[i]
            if c != allcols:
                continue
            cnt += 1
            cov = 0
            cov1 = 0
            for i in S:
                cov |= ball2[i]
                cov1 |= ball1[i]
            H2 = NW - bin(cov).count('1')
            H1 = NW - bin(cov1).count('1')
            maxH = max(maxH, H2)
            if H2 > F(q, e):
                viol += 1
            if H1 > F(q, e):
                neg_hits += 1
            if e <= 1 or (e == 2 and cnt % 50 == 0):
                a = analyse(W[list(S)], q)
                if a['H2'] != H2:
                    detail_bad += 1
                if check_links(a, q, 'A'):
                    detail_bad += 1
        report('A q=3 e=%d exhaustive H2<=F(e)' % e, viol == 0,
               'sets=%d maxH2=%d F=%d' % (cnt, maxH, F(q, e)))
        if e <= 2:
            report('A q=3 e=%d %s (I.7)-(I.14)' % (e, 'exhaustive' if e <= 1 else 'every 50th set'),
                   detail_bad == 0)
        print('   NEG-CONTROL radius-1 holes > F(e): %s (%d sets)' % (
            'detected' if neg_hits else 'MISSED', neg_hits))


# ============================================================ Part B (q=5)
def rs_code_q5():
    """Doubly extended RS code [6,3,4] over GF(5): an OA(125;3,6,5)."""
    q = 5
    rows = []
    for a, b, c in itertools.product(range(q), repeat=3):
        w = [(a + b * t + c * t * t) % q for t in range(q)] + [c]
        rows.append(w)
    return np.array(rows, dtype=np.int8)


def repair(rows, q, strength, n):
    rows = [tuple(r) for r in rows]
    S = set(rows)
    while True:
        missing = []
        arr = np.array(sorted(S), dtype=np.int8)
        for T in itertools.combinations(range(n), strength):
            have = set(map(tuple, arr[:, T].tolist()))
            for z in itertools.product(range(q), repeat=strength):
                if z not in have:
                    missing.append((T, z))
        if not missing:
            return np.array(sorted(S), dtype=np.int8)
        T, z = rng.choice(missing)
        w = [rng.randrange(q) for _ in range(n)]
        for c, a in zip(T, z):
            w[c] = a
        S.add(tuple(w))


def partB(trials):
    q, n = 5, 6
    C = rs_code_q5()
    report('B positive control: RS code is OA(125;3,6,5)', is_ca(C, 3, q) and len(np.unique(C, axis=0)) == 125)
    a0 = analyse(C, q)
    report('B RS code e=0: links hold', not check_links(a0, q, 'B0', True))
    worst = {}
    neg = 0
    for t in range(trials):
        shift = np.array([rng.randrange(q) for _ in range(n)], dtype=np.int8)
        perm = rng.sample(range(n), n)
        base = (C[:, perm] + shift) % q
        mode = t % 3
        rows = [tuple(r) for r in base]
        if mode == 0:      # add random words
            for _ in range(rng.randrange(1, 12)):
                rows.append(tuple(rng.randrange(q) for _ in range(n)))
        elif mode == 1:    # delete codewords then repair
            rng.shuffle(rows)
            rows = rows[rng.randrange(1, 15):]
        else:              # replace symbols in some rows then repair
            rows = [list(r) for r in rows]
            for _ in range(rng.randrange(1, 10)):
                r = rng.randrange(len(rows))
                rows[r][rng.randrange(n)] = rng.randrange(q)
            rows = [tuple(r) for r in rows]
        U = repair(np.unique(np.array(rows, dtype=np.int8), axis=0), q, 3, n)
        a = analyse(U, q)
        bad = check_links(a, q, 'B')
        if bad:
            report('B trial %d' % t, False, str(bad) + ' e=%d H2=%d' % (a['e'], a['H2']))
        e = a['e']
        worst[e] = max(worst.get(e, -1), a['H2'])
        if a['H2'] > F(q, e) - F(q, e) - 1:   # negative control: false bound H2 <= -1
            neg += 1
    report('B %d random strength-3 sets, all links (I.7)-(I.14)' % trials, FAILS == 0,
           'max H2 by e: ' + str(dict(sorted(worst.items()))))
    print('   NEG-CONTROL false bound H2<=-1: %s (%d/%d)' % ('detected' if neg else 'MISSED', neg, trials))


# ============================================================ Part C (full chain)
def random_ca(q, t, k, extra_rows):
    """Greedy-repaired random CA with repeated rows allowed."""
    rows = [[rng.randrange(q) for _ in range(k)] for _ in range(extra_rows)]
    arr = np.array(rows, dtype=np.int8).reshape(-1, k)
    for T in itertools.combinations(range(k), t):
        have = set(map(tuple, arr[:, T].tolist())) if len(arr) else set()
        add = []
        for z in itertools.product(range(q), repeat=t):
            if z not in have:
                w = [rng.randrange(q) for _ in range(k)]
                for c, a in zip(T, z):
                    w[c] = a
                add.append(w)
        if add:
            arr = np.vstack([arr, np.array(add, dtype=np.int8)]) if len(arr) else np.array(add, dtype=np.int8)
    if rng.random() < 0.5 and len(arr):  # duplicate some rows on purpose
        dup = arr[rng.sample(range(len(arr)), min(5, len(arr)))]
        arr = np.vstack([arr, dup])
    return arr


def chain_check(A, q):
    t, k, n = q - 1, q + 2, q + 1
    N = len(A)
    x = N - q ** t
    y = x // q
    bad = []
    if x < 0:
        bad.append('x<0')
    for c in range(k):
        col = np.bincount(A[:, c], minlength=q)
        for alpha in np.flatnonzero(col == col.min()):
            S = A[A[:, c] == alpha]
            R = [j for j in range(k) if j != c]
            Sw = S[:, R]
            M = len(S)
            e = M - q ** (t - 1)
            if not (0 <= e <= y):
                bad.append('I.3')
            if not is_ca(Sw, n - 3, q):
                bad.append('cut strength')
            W = words(q, n)
            Uset = np.unique(Sw, axis=0)
            D = (W[:, None, :] != Uset[None, :, :]).sum(axis=2)
            H2 = int((D.min(axis=1) >= 3).sum())
            if not N - M - H2 <= comb(n, 2) * x:
                bad.append('I.4')
            if not H2 <= F(q, e):
                bad.append('H2<=F(e) with repeats (link 8)')
            if not (comb(n, 2) - 1) * x + F(q, e) + e >= q ** (q - 2) * (q - 1):
                bad.append('I.15')
    L = (comb(n, 2) - 1) * x + q * (3 * q - 4) * y * y - (2 * q - 1) * y
    if not L >= q ** (q - 2) * (q - 1):
        bad.append('B3')
    return bad, N


def anneal_ca(q, t, k, N, iters):
    """Simple local search for CA(N;t,k,q); returns array or None."""
    A = np.array([[rng.randrange(q) for _ in range(k)] for _ in range(N)], dtype=np.int8)
    Ts = list(itertools.combinations(range(k), t))

    def uncovered(A):
        u = 0
        for T in Ts:
            u += q ** t - len(set(map(tuple, A[:, T].tolist())))
        return u
    cur = uncovered(A)
    for it in range(iters):
        if cur == 0:
            return A
        r, c, v = rng.randrange(N), rng.randrange(k), rng.randrange(q)
        old = A[r, c]
        if old == v:
            continue
        A[r, c] = v
        new = uncovered(A)
        if new <= cur or rng.random() < 0.02:
            cur = new
        else:
            A[r, c] = old
    return A if cur == 0 else None


def partC(trials3, trials5):
    # positive control: search finds CA(11;2,5,3)
    found = None
    for _ in range(50):
        found = anneal_ca(3, 2, 5, 11, 20000)
        if found is not None:
            break
    report('C positive control: local search finds CA(11;2,5,3)', found is not None and is_ca(found, 2, 3))
    if found is not None:
        bad, _ = chain_check(found, 3)
        report('C chain on found CA(11;2,5,3)', not bad, str(bad))
        badneg, _ = chain_check(found[1:], 3)   # 10 rows, no longer a CA
        print('   NEG-CONTROL chain checker on 10-row non-CA: %s %s' % (
            'detected' if badneg else 'MISSED', sorted(set(badneg))))
    # search for CA(10;2,5,3) (claim says none exists); Suche only
    hit10 = None
    for _ in range(50):
        hit10 = anneal_ca(3, 2, 5, 10, 20000)
        if hit10 is not None:
            break
    report('C search CA(10;2,5,3) finds nothing (Suche)', hit10 is None)
    # near-tight q=3 arrays from local search, N = 11..14, repeated rows allowed
    nbad = 0
    got = 0
    for N in range(11, 15):
        for _ in range(15):
            A = anneal_ca(3, 2, 5, N, 20000)
            if A is None:
                continue
            got += 1
            bad, _ = chain_check(A, 3)
            if bad:
                nbad += 1
                print('   q=3 N=%d violated %s' % (N, sorted(set(bad))))
    report('C q=3 %d near-tight CAs (N=11..14) from local search: full chain' % got, nbad == 0)
    for q, trials in ((3, trials3), (5, trials5)):
        nbad = 0
        Ns = []
        for i in range(trials):
            A = random_ca(q, q - 1, q + 2, rng.randrange(0, 3 * q ** (q - 1)))
            assert is_ca(A, q - 1, q)
            bad, N = chain_check(A, q)
            Ns.append(N)
            if bad:
                nbad += 1
                print('   q=%d N=%d violated %s' % (q, N, sorted(set(bad))))
        report('C q=%d %d random CAs: (I.3),(I.4),H2<=F(e),(I.15),(B3)' % (q, trials), nbad == 0,
               'N range %d..%d' % (min(Ns), max(Ns)))


if __name__ == '__main__':
    part = sys.argv[1] if len(sys.argv) > 1 else 'ABC'
    if 'A' in part:
        partA()
    if 'B' in part:
        partB(int(sys.argv[2]) if len(sys.argv) > 2 else 150)
    if 'C' in part:
        partC(200, 15)
    print('TOTAL FAILS:', FAILS)
