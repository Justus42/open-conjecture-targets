#!/usr/bin/env python3
"""Independent checks for claim B2 (file behauptungen/b2-symbolschnitt-t-t2-q.md @ 297e032).

Checks, on small cases, every quantity and (in)equality of links 4-8 (slice arrays
CA(M; n-2, n, q)) and links 9-11 incl. the charging procedure of link 10 (whole arrays
CA(N; t, t+2, q)), and recomputes the numbers of links 12-14.

Usage: python3 pd_b2_check.py [seed]
"""
import itertools, random, sys
from math import comb

# ---------------------------------------------------------------- basics

def is_ca(rows, strength, q):
    if not rows:
        return False
    h = len(rows[0])
    for T in itertools.combinations(range(h), strength):
        seen = {tuple(r[i] for i in T) for r in rows}
        if len(seen) != q ** strength:
            return False
    return True


def P(u, s):
    r = u % s
    return r * (s - r)


def A(x, t, q):
    n, s = t + 1, q - 1
    J = comb(n, 2)
    y = x // q
    r = y % s
    return t * x + (q * J - n * s) * y - J * r * (s - r)


def Dq(t, q):
    n, s = t + 1, q - 1
    D = q ** t * s * (n - q)
    assert D % q == 0
    return D // q

# ---------------------------------------------------------------- links 4-8

def slice_quantities(rows, n, q):
    """rows: list of words in Q^n (may contain repeats). Returns dict of all quantities."""
    s = q - 1
    J = comb(n, 2)
    M = len(rows)
    e = M - q ** (n - 2)
    U = set(rows)
    # lines: key (free pos i, word with pos i blanked)
    c = {}
    for w in rows:
        for i in range(n):
            g = (i, w[:i] + (None,) + w[i + 1:])
            c[g] = c.get(g, 0) + 1
    L = sum(v - 1 for v in c.values())
    ell = len(c)
    space = list(itertools.product(range(q), repeat=n))
    d = {}
    for w in space:
        d[w] = sum(1 for i in range(n) if (i, w[:i] + (None,) + w[i + 1:]) in c)
    covered = set()
    for u in U:
        covered.add(u)
        for i in range(n):
            for a in range(q):
                covered.add(u[:i] + (a,) + u[i + 1:])
    H = q ** n - len(covered)
    ball_eq_line = all((w in covered) == (d[w] > 0) for w in space)
    sum_d_out = sum(d[w] for w in space if w not in U)
    sum_C2_out = sum(comb(d[w], 2) for w in space if w not in U)
    # planes
    planes = []  # (orientation, m, a, b)
    for (p, h2) in itertools.combinations(range(n), 2):
        groups = {}
        for w in rows:
            key = tuple(w[j] for j in range(n) if j not in (p, h2))
            groups.setdefault(key, []).append(w)
        rest = [j for j in range(n) if j not in (p, h2)]
        for key in itertools.product(range(q), repeat=n - 2):
            ws = groups.get(key, [])
            m = len(ws)
            a = len({w[p] for w in ws})
            b = len({w[h2] for w in ws})
            planes.append(((p, h2), m, a, b))
    return dict(s=s, J=J, M=M, e=e, U=U, L=L, ell=ell, H=H, ball_eq_line=ball_eq_line,
                sum_d_out=sum_d_out, sum_C2_out=sum_C2_out, planes=planes)


def check_slice(rows, n, q, distinct_expected):
    """Returns list of violated statements (strings)."""
    Q = slice_quantities(rows, n, q)
    s, J, M, e, L, H = Q['s'], Q['J'], Q['M'], Q['e'], Q['L'], Q['H']
    bad = []
    rhs2 = q ** n - (1 + n * s) * M + J * (q * e - P(e, s))
    if not H <= rhs2:
        bad.append('(2)')
    if e < 0:
        bad.append('e>=0')
    if not Q['ball_eq_line']:
        bad.append('G4 ball<->line')
    if distinct_expected:
        if Q['ell'] != n * M - L:
            bad.append('G4 ell')
        if Q['sum_d_out'] != q * (n * M - L) - n * M:
            bad.append('G4 sum d')
        if not H <= q ** n - (1 + n * s) * M + q * L + Q['sum_C2_out']:
            bad.append('(3)')
        if any(m < 1 for (_, m, _, _) in Q['planes']):
            bad.append('G5 m>=1')
        if Q['sum_C2_out'] != sum(a * b - m for (_, m, a, b) in Q['planes']):
            bad.append('G5 identity')
        if sum(2 * m - a - b for (_, m, a, b) in Q['planes']) != (n - 1) * L:
            bad.append('G6 identity')
    rhs4 = q ** n - (1 + n * s) * M + sum((a - 1) * (b - 1) + m - 1 for (_, m, a, b) in Q['planes'])
    if not H <= rhs4:
        bad.append('(4)' + ('' if distinct_expected else '[dup]'))
    byor = {}
    for (o, m, a, b) in Q['planes']:
        byor.setdefault(o, []).append((m, a, b))
    for o, lst in byor.items():
        if sum(m - 1 for (m, _, _) in lst) != e:
            bad.append('G7 sum z')
        if any((a - 1) * (b - 1) > min(m - 1, s) ** 2 for (m, a, b) in lst if m >= 1):
            bad.append('G7 ab')
        if sum(min(m - 1, s) ** 2 for (m, _, _) in lst) > s * e - P(e, s):
            bad.append('G7 sq')
    return bad, Q

# ---------------------------------------------------------------- links 9-11

def check_whole(rows, t, q, order_seed=None):
    """rows: list of words in Q^k, k=t+2 (repeats allowed). Checks link 9, 10 (incl. procedure), 11, (1)
    for every column c and every symbol alpha (link 10 claims no rarity needed)."""
    k = t + 2
    n, s = t + 1, q - 1
    J = comb(n, 2)
    N = len(rows)
    x = N - q ** t
    y = x // q
    bad = []
    if A(x, t, q) < Dq(t, q):
        bad.append('(1)')
    for cc in range(k):
        freq = [sum(1 for r in rows if r[cc] == a) for a in range(q)]
        rarest = min(range(q), key=lambda a: (freq[a], a))
        R = [j for j in range(k) if j != cc]
        for alpha in range(q):
            sl_idx = [i for i, r in enumerate(rows) if r[cc] == alpha]
            out_idx = [i for i, r in enumerate(rows) if r[cc] != alpha]
            sl = [tuple(rows[i][j] for j in R) for i in sl_idx]
            M = len(sl)
            e = M - q ** (t - 1)
            if not is_ca(sl, t - 1, q):
                bad.append('G9 slice not CA')
                continue
            if alpha == rarest and not (0 <= e <= y):
                bad.append('G9 e<=y')
            # H of slice
            U = set(sl)
            covered = set()
            for u in U:
                covered.add(u)
                for i in range(n):
                    for a in range(q):
                        covered.add(u[:i] + (a,) + u[i + 1:])
            H = q ** n - len(covered)
            if not N - M - H <= n * x:
                bad.append('(S)')
            # procedure of link 10, executed literally
            order = sl_idx + out_idx
            pos = {idx: p for p, idx in enumerate(order)}
            # first occurrences per T_j (positions in R-coordinates: T_j = R minus position jj)
            charges = {jj: set() for jj in range(n)}
            uncharged = 0
            seen_hole = set()
            proj = [{u[:cand] + u[cand + 1:] for u in U} for cand in range(n)]
            for idx in out_idx:
                w = tuple(rows[idx][j] for j in R)
                if w in covered:
                    jj = None
                    for cand in range(n):
                        tw = w[:cand] + w[cand + 1:]
                        if tw in proj[cand]:
                            jj = cand
                            break
                    assert jj is not None
                    charges[jj].add(idx)
                else:
                    if w in seen_hole:
                        charges[0].add(idx)
                    else:
                        seen_hole.add(w)
                        uncharged += 1
            if uncharged > H:
                bad.append('G10 uncharged>H')
            for jj, S in charges.items():
                Tcols = [R[m] for m in range(n) if m != jj]
                first = {}
                for idx in order:
                    key = tuple(rows[idx][j] for j in Tcols)
                    first.setdefault(key, idx)
                nonfirst = {idx for idx in order if first[tuple(rows[idx][j] for j in Tcols)] != idx}
                if len(nonfirst) != x:
                    bad.append('G1 count')
                if not S <= nonfirst:
                    bad.append('G10 charge on first occurrence')
                if len(S) > x:
                    bad.append('G10 >x')
            # link 11 with actual e (any alpha) and with y (rarest)
            if t * x + (q * J - n * s) * e - J * P(e, s) < Dq(t, q):
                bad.append('G11 tx+G(e)')
    return bad

# ---------------------------------------------------------------- generators

def random_ca(h, strength, q, rng, extra_dups=0, stop_prob=0.0):
    words = list(itertools.product(range(q), repeat=h))
    rows = words + [rng.choice(words) for _ in range(extra_dups)]
    rng.shuffle(rows)
    Ts = list(itertools.combinations(range(h), strength))
    keyof = [[(ti, tuple(r[i] for i in T)) for ti, T in enumerate(Ts)] for r in rows]
    cnt = {}
    for ks in keyof:
        for kk in ks:
            cnt[kk] = cnt.get(kk, 0) + 1
    alive = [True] * len(rows)
    order = list(range(len(rows)))
    rng.shuffle(order)
    for i in order:
        if stop_prob and rng.random() < stop_prob:
            continue
        if all(cnt[kk] > 1 for kk in keyof[i]):
            alive[i] = False
            for kk in keyof[i]:
                cnt[kk] -= 1
    return [rows[i] for i in range(len(rows)) if alive[i]]

# ---------------------------------------------------------------- main

def numbers():
    out = []
    cells = [(4, 4), (5, 5), (2, 2), (3, 2), (4, 2), (5, 2), (3, 3)]
    for (t, q) in cells:
        n, s = t + 1, q - 1
        J = comb(n, 2)
        dq = Dq(t, q)
        x0 = 0
        while A(x0, t, q) < dq:
            x0 += 1
        # monotonicity check of A on a range
        mono = all(A(x + 1, t, q) - A(x, t, q) >= t for x in range(0, 5 * x0 + 50))
        out.append((t, t + 2, q, J, q * J - n * s, dq, A(x0 - 1, t, q) if x0 else None, A(x0, t, q), x0, q ** t + x0, mono))
    return out


def main():
    seed = int(sys.argv[1]) if len(sys.argv) > 1 else 1
    rng = random.Random(seed)
    print('== numbers (links 12-14)')
    print('(t,k,q) J qJ-ns D/q A(x0-1) A(x0) x0 q^t+x0 monotone')
    for row in numbers():
        print(row)
    for (t, q, xs) in [(4, 4, (21, 22)), (5, 5, (169, 170))]:
        for x in xs:
            y = x // q
            print(f't={t} q={q} x={x}: y={y} r={y % (q - 1)} A={A(x, t, q)} D/q={Dq(t, q)}')

    print('== controls')
    # negative control: link 6's own example violates (4) when repeats are kept
    bad, _ = check_slice([(0, 0, 0), (0, 0, 0), (1, 1, 1)], 3, 2, distinct_expected=False)
    print('neg control (4) on 000,000,111:', bad, '-> fires' if '(4)[dup]' in bad else '-> DOES NOT FIRE')
    # negative control: a non-CA is rejected
    print('neg control is_ca on 3 rows t=2:', is_ca([(0, 0, 0, 0), (1, 1, 1, 1), (0, 1, 0, 1)], 2, 2))
    # negative control: whole-array checker must flag (1) for a fake array with too few rows
    fake = [w for w in itertools.product(range(2), repeat=4)][:4]
    print('neg control check_whole on 4 non-CA rows (2,4,2):', sorted(set(check_whole(fake, 2, 2))))
    # positive control: brute force recovers CAN(2,4,2)=5
    words = list(itertools.product(range(2), repeat=4))
    found = {N: any(is_ca(list(c), 2, 2) for c in itertools.combinations(words, N)) for N in (4, 5)}
    print('pos control CAN(2,4,2): CA with 4 rows exists:', found[4], '; with 5 rows:', found[5])

    print('== exhaustive slices n=3,q=2 and n=4,q=2 (all subsets)')
    for (n, q) in [(3, 2), (4, 2)]:
        words = list(itertools.product(range(q), repeat=n))
        tested = 0; viol = {}
        for mask in range(1, 1 << len(words)):
            rows = [words[i] for i in range(len(words)) if mask >> i & 1]
            if not is_ca(rows, n - 2, q):
                continue
            tested += 1
            bad, _ = check_slice(rows, n, q, True)
            for b in bad:
                viol[b] = viol.get(b, 0) + 1
        print(f'n={n} q={q}: {tested} CAs, violations: {viol}')

    print('== random slices (distinct rows and with repeats)')
    for (n, q, reps) in [(4, 3, 300), (5, 2, 300), (5, 3, 80), (5, 4, 15), (6, 3, 10), (6, 5, 2)]:
        viol = {}; tested = 0; sizes = []
        for it in range(reps):
            dups = 0 if it % 2 == 0 else rng.randint(1, q ** (n - 2))
            sp = rng.choice([0.0, 0.0, 0.3])
            rows = random_ca(n, n - 2, q, rng, extra_dups=dups, stop_prob=sp)
            distinct = len(set(rows)) == len(rows)
            bad, Q = check_slice(rows, n, q, distinct)
            tested += 1; sizes.append(len(rows))
            for b in bad:
                viol[b] = viol.get(b, 0) + 1
        print(f'n={n} q={q}: {tested} arrays, M in [{min(sizes)},{max(sizes)}], violations: {viol}')

    print('== exhaustive whole arrays (t,k,q)=(2,4,2), all subsets')
    words = list(itertools.product(range(2), repeat=4))
    tested = 0; viol = {}; minN = 99
    for mask in range(1, 1 << 16):
        rows = [words[i] for i in range(16) if mask >> i & 1]
        if len(rows) > 9 or not is_ca(rows, 2, 2):
            continue
        tested += 1; minN = min(minN, len(rows))
        for b in check_whole(rows, 2, 2):
            viol[b] = viol.get(b, 0) + 1
    print(f'{tested} CAs with N<=9, min N={minN}, violations: {viol}')

    print('== random whole arrays')
    for (t, q, reps) in [(2, 2, 300), (3, 2, 200), (3, 3, 40), (4, 2, 40), (4, 3, 6), (4, 4, 2)]:
        viol = {}; sizes = []
        for it in range(reps):
            dups = 0 if it % 2 == 0 else rng.randint(1, q ** (t - 1))
            sp = rng.choice([0.0, 0.0, 0.2])
            rows = random_ca(t + 2, t, q, rng, extra_dups=dups, stop_prob=sp)
            rng.shuffle(rows)
            sizes.append(len(rows))
            for b in check_whole(rows, t, q):
                viol[b] = viol.get(b, 0) + 1
        x0 = 0
        while A(x0, t, q) < Dq(t, q):
            x0 += 1
        print(f'(t,k,q)=({t},{t+2},{q}): {reps} arrays, N in [{min(sizes)},{max(sizes)}], bound q^t+x0={q**t+x0}, violations: {viol}')


if __name__ == '__main__':
    main()
