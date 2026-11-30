#!/usr/bin/env python3
"""Round 7, link check of claim B2 (ziele/can-464/behauptungen/b2-symbolschnitt-t-t2-q.md),
links (Glieder) 1 to 11, each one separately, by direct counting on arrays.

Nothing is proved here.  Every statement of a link is evaluated as written in B2;
nothing is repaired.  The helpers for arrays (loading, covering check, hole count,
random and exhaustive generation) are imported unchanged from the round 6 program
rechnung/r6-astra-test/p1_astra.py.

Notation of B2:
  full array  CA(N; t, k, q), k = t + 2, t >= q, x = N - q^t, n = t + 1, s = q - 1,
              J = C(n, 2), D = q^t s (n - q), y = floor(x / q), r = y mod s
  face array  CA(M; n - 2, n, q), n - 1 >= q, e = M - q^(n-2)
  P(u) = rho(u)(s - rho(u)), rho(u) = u mod s, G(u) = (qJ - ns) u - J P(u)
  lines g: one free position, fixed values elsewhere; c_g = rows (indices) on g
  L = sum over occupied lines of (c_g - 1); d(w) = occupied lines through w
  faces F: two free positions p < h', fixed values elsewhere; m, a, b, z = m - 1

Negative mode (--neg): every equality is tested as lhs == rhs + 1 and every
inequality lhs <= rhs as lhs <= rhs - 1 (i.e. sharpened by one); the order in link 10
is reversed (cut rows last).  A check that never fires in negative mode is reported
as "never tight" so that its positive result is read with that in mind.

Usage:
  python3 -I glieder.py arith
  python3 -I glieder.py exhaustive [--neg]
  python3 -I glieder.py random SEED <ca-tools> [--neg]
  python3 -I glieder.py real <ca-tools> [--neg]
  python3 -I glieder.py positive <ca-tools>
"""
import os
import random
import sys
from itertools import combinations, product
from math import comb

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "r6-astra-test"))
import p1_astra as P1  # noqa: E402  (helpers only: load, is_ca, holes, greedy_ca, ...)

NEG = False


class Tally:
    def __init__(self):
        self.count, self.fail, self.ex = {}, {}, {}

    def add(self, name, ok, info=""):
        self.count[name] = self.count.get(name, 0) + 1
        if not ok:
            self.fail[name] = self.fail.get(name, 0) + 1
            self.ex.setdefault(name, []).append(info)

    def eq(self, name, lhs, rhs, info=""):
        self.add(name, lhs == rhs + (1 if NEG else 0), f"{info} lhs={lhs} rhs={rhs}")

    def le(self, name, lhs, rhs, info=""):
        self.add(name, lhs <= rhs - (1 if NEG else 0), f"{info} lhs={lhs} rhs={rhs}")

    def merge(self, other):
        for k, v in other.count.items():
            self.count[k] = self.count.get(k, 0) + v
        for k, v in other.fail.items():
            self.fail[k] = self.fail.get(k, 0) + v
        for k, v in other.ex.items():
            self.ex.setdefault(k, []).extend(v[:3])

    def report(self):
        for name in sorted(self.count):
            f = self.fail.get(name, 0)
            print(f"  {name:62s} tested {self.count[name]:8d}  violations {f}")
            for e in self.ex.get(name, [])[:2]:
                print(f"      e.g. {e[:200]}")


# ----------------------------------------------------------------------------
# arithmetic of B2

def P_(u, s):
    v = u % s
    return v * (s - v)


def G_(u, n, q):
    s, J = q - 1, comb(n, 2)
    return (q * J - n * s) * u - J * P_(u, s)


def A_(x, t, q):
    return t * x + G_(x // q, t + 1, q)


def Dq(t, q):
    n, s = t + 1, q - 1
    D = q ** t * s * (n - q)
    assert D % q == 0
    return D // q


def rhs2(n, q, M):
    s, J = q - 1, comb(n, 2)
    e = M - q ** (n - 2)
    return q ** n - (1 + n * s) * M + J * (q * e - P_(e, s))


# ----------------------------------------------------------------------------
# link 1: excess of a projection (full arrays, and face arrays: any strength v)

def glied1(rows, v, q, tl, tag):
    P = len(rows)
    h = len(rows[0])
    for T in combinations(range(h), v):
        cnt = {}
        nonfirst = 0
        for r in rows:
            u = tuple(r[p] for p in T)
            if u in cnt:
                nonfirst += 1
            cnt[u] = cnt.get(u, 0) + 1
        tl.add("G1 m_{T,u} >= 1 for all u", len(cnt) == q ** v, tag)
        tl.eq("G1 sum (m-1) = P - q^v", sum(c - 1 for c in cnt.values()), P - q ** v, tag)
        tl.eq("G1 non-first indices = P - q^v", nonfirst, P - q ** v, tag)


# ----------------------------------------------------------------------------
# links 3 to 8 on a face array CA(M; n-2, n, q), n - 1 >= q

def face_links(rows, q, tl, tag):
    n = len(rows[0])
    if n - 1 < q:
        return
    M = len(rows)
    s, J = q - 1, comb(n, 2)
    distinct = len(set(rows)) == M
    pre = "" if distinct else "[dup] "
    H = P1.holes(rows, q)
    e = M - q ** (n - 2)

    # link 3: deletion of repeated rows
    if not distinct:
        U = sorted(set(rows), key=rows.index)
        tl.add("G3 dedup keeps strength n-2", P1.is_ca(U, n - 2, q), tag)
        tl.eq("G3 dedup keeps H", P1.holes(U, q), H, tag)
        tl.le("G3 rhs(2) at e' <= rhs(2) at e", rhs2(n, q, len(U)), rhs2(n, q, M), tag)

    # lines
    occ = [dict() for _ in range(n)]          # direction p -> key -> c_g (indices)
    for r in rows:
        for p in range(n):
            key = r[:p] + r[p + 1:]
            occ[p][key] = occ[p].get(key, 0) + 1
    ell = sum(len(o) for o in occ)
    L = sum(c - 1 for o in occ for c in o.values())
    Uset = set(rows)
    sum_d_out = 0
    sum_c2_out = 0
    hit_out = 0
    ball_ok = True
    covered = set()
    for r in Uset:
        covered.add(r)
        for p in range(n):
            for v in range(q):
                covered.add(r[:p] + (v,) + r[p + 1:])
    for w in product(range(q), repeat=n):
        d = sum(1 for p in range(n) if (w[:p] + w[p + 1:]) in occ[p])
        if (d > 0) != (w in covered):
            ball_ok = False
        if w not in Uset:
            sum_d_out += d
            sum_c2_out += d * (d - 1) // 2
            hit_out += d > 0

    # faces
    face_sum = 0       # sum (a-1)(b-1) + m - 1
    sum_ab_m = 0
    sum_2mab = 0
    nfaces_occ = 0
    g7_eqs = []
    g7_ok_pair = True
    sq_sums = []
    for i, j in combinations(range(n), 2):
        faces = {}
        for r in rows:
            key = tuple(r[p] for p in range(n) if p != i and p != j)
            faces.setdefault(key, []).append(r)
        nfaces_occ += len(faces)
        zsum = 0
        sq = 0
        for fr in faces.values():
            m = len(fr)
            a = len({r[i] for r in fr})
            b = len({r[j] for r in fr})
            z = m - 1
            face_sum += (a - 1) * (b - 1) + m - 1
            sum_ab_m += a * b - m
            sum_2mab += 2 * m - a - b
            zsum += z
            mz = min(z, s)
            sq += mz * mz
            if not (NEG and False):
                tl.le(pre + "G7 (a-1)(b-1) <= min(z,s)^2", (a - 1) * (b - 1), mz * mz, tag)
        tl.eq(pre + "G7 sum_F z_F = e (per orientation)", zsum, e, tag)
        tl.le(pre + "G7 sum min(z,s)^2 <= se - P(e) (per orientation)", sq, s * e - P_(e, s), tag)

    # link 4 (statement for distinct rows; with repeated rows reported separately)
    tl.eq(pre + "G4 ell = nM - L", ell, n * M - L, tag)
    tl.eq(pre + "G4 sum_{w notin U} d(w) = q(nM-L) - nM", sum_d_out, q * (n * M - L) - n * M, tag)
    tl.add(pre + "G4 w in a ball <=> w on an occupied line", ball_ok, tag)
    tl.eq(pre + "G4 H = q^n - M - #{w notin U: d>0}", H, q ** n - M - hit_out, tag)
    tl.le(pre + "G4 (3) H <= q^n-(1+ns)M+qL+sum C(d,2)", H, q ** n - (1 + n * s) * M + q * L + sum_c2_out, tag)
    tl.add(pre + "G4 L >= 0", L >= 0, tag)
    # link 5
    tl.eq(pre + "G5 every face has m_F >= 1", nfaces_occ, J * q ** (n - 2), tag)
    tl.eq(pre + "G5 sum_{w notin U} C(d,2) = sum_F (ab - m)", sum_c2_out, sum_ab_m, tag)
    # link 6
    tl.eq(pre + "G6 sum_F (2m-a-b) = (n-1)L", sum_2mab, (n - 1) * L, tag)
    tl.le(pre + "G6 qL <= (n-1)L", q * L, (n - 1) * L, tag)
    tl.le(pre + "G6 (4) H <= q^n-(1+ns)M+sum_F[(a-1)(b-1)+m-1]", H, q ** n - (1 + n * s) * M + face_sum, tag)
    # link 8 (for any rows)
    tl.le("G8 (2) H <= q^n-(1+ns)M+J[qe-P(e)]", H, rhs2(n, q, M), tag)


# ----------------------------------------------------------------------------
# links 9 to 11 on a full array CA(N; t, t+2, q), t >= q

def glied10(rows, c, alpha, t, q, tl, tag):
    """The charging procedure of link 10, executed literally; returns nothing."""
    k = t + 2
    N = len(rows)
    x = N - q ** t
    R = [p for p in range(k) if p != c]
    n = len(R)
    cut_idx = [i for i in range(N) if rows[i][c] == alpha]
    out_idx = [i for i in range(N) if rows[i][c] != alpha]
    order = (out_idx + cut_idx) if NEG else (cut_idx + out_idx)   # NEG: cut rows last
    seq = [rows[i] for i in order]
    pos_cut = len(cut_idx) if not NEG else None
    is_cut = [w[c] == alpha for w in seq]
    rest = [tuple(w[p] for p in R) for w in seq]
    T = {j: [p for p in range(k) if p != c and p != j] for j in R}
    proj = {j: [tuple(w[p] for p in T[j]) for w in seq] for j in R}
    first = {}
    for j in R:
        seen = {}
        for idx, u in enumerate(proj[j]):
            seen.setdefault(u, idx)
        first[j] = seen
    cutproj = {j: {proj[j][i] for i in range(len(seq)) if is_cut[i]} for j in R}
    cut_rest = [rest[i] for i in range(len(seq)) if is_cut[i]]
    H = P1.holes(cut_rest, q)
    covered = set()
    for r in set(cut_rest):
        covered.add(r)
        for p in range(n):
            for v in range(q):
                covered.add(r[:p] + (v,) + r[p + 1:])
    charges = {j: [] for j in R}
    unloaded = 0
    seen_hole = set()
    ok_exist = True
    for idx in range(len(seq)):
        if is_cut[idx]:
            continue
        w = rest[idx]
        if w in covered:
            js = [j for j in R if proj[j][idx] in cutproj[j]]
            if not js:
                ok_exist = False
                continue
            charges[min(js)].append(idx)
        else:
            if w in seen_hole:
                charges[min(R)].append(idx)
            else:
                seen_hole.add(w)
                unloaded += 1
    tl.add("G10 for w in a cut ball a j with matching T_j-tuple exists", ok_exist, tag)
    nonfirst_ok = all(first[j][proj[j][idx]] < idx for j in R for idx in charges[j])
    tl.add("G10 every charged index is not a first occurrence on T_j", nonfirst_ok, tag)
    tl.add("G10 charges per j are distinct indices",
           all(len(set(v)) == len(v) for v in charges.values()), tag)
    tl.le("G10 unloaded indices <= H", unloaded, H, tag)
    tl.le("G10 charges on T_j <= x", max(len(v) for v in charges.values()), x, tag)
    total = sum(len(v) for v in charges.values())
    M = len(cut_rest)
    tl.le("G10 N - M - H <= total charges", N - M - H, total, tag)
    tl.le("G10 (S) N - M - H <= n x", N - M - H, n * x, tag)
    return M, H


def full_links(rows, t, q, tl, tag):
    k = t + 2
    N = len(rows)
    x = N - q ** t
    n, s = t + 1, q - 1
    y = x // q
    dq = Dq(t, q)
    glied1(rows, t, q, tl, tag)
    tl.eq("G11 q^t + ns q^(t-1) - q^n = D/q", q ** t + n * s * q ** (t - 1) - q ** n, dq, tag)
    tl.le("G11 (1) D/q <= tx + G(y)", dq, t * x + G_(y, n, q), tag)
    for c in range(k):
        counts = [sum(1 for r in rows if r[c] == a) for a in range(q)]
        alpha = min(range(q), key=lambda a: (counts[a], a))     # rarest, smallest on ties
        for a in range(q):
            cut = [r[:c] + r[c + 1:] for r in rows if r[c] == a]
            M = len(cut)
            e = M - q ** (t - 1)
            lab = "rarest" if a == alpha else "other symbol"
            tl.add(f"G9 cut is CA(M; n-2, n, q) [{lab}]", P1.is_ca(cut, t - 1, q), tag)
            tl.le(f"G9 M >= q^(t-1) [{lab}]", q ** (t - 1), M, tag)
            if a == alpha:
                tl.le("G9 e <= y (rarest)", e, y, tag)
                tl.le("G11 G(e) <= G(y) (rarest)", G_(e, n, q), G_(y, n, q), tag)
            # link 10 needs no rarity: run for every symbol
            glied10(rows, c, a, t, q, tl, tag + f" c={c} a={a}")
            tl.le(f"G11 D/q <= tx + G(e) [{lab}]", dq, t * x + G_(e, n, q), tag + f" c={c} a={a}")
            # the cut itself is a face array: links 3-8 on it
            if q ** n <= 100000:
                face_links(cut, q, tl, tag + f" cut c={c} a={a}")


# ----------------------------------------------------------------------------
# link 2 and pure arithmetic

def run_arith():
    tl = Tally()
    for q in range(2, 12):
        for n in range(q + 1, 16):
            s, J = q - 1, comb(n, 2)
            tl.eq("G2 2J - ns = n(n-q)", 2 * J - n * s, n * (n - q), f"n={n} q={q}")
            tl.le("G2 n <= n(n-q)", n, n * (n - q), f"n={n} q={q}")
            for u in range(0, 400):
                d = G_(u + 1, n, q) - G_(u, n, q)
                tl.le("G2 2J - ns <= G(u+1) - G(u)", 2 * J - n * s, d, f"n={n} q={q} u={u}")
                d3 = rhs2(n, q, q ** (n - 2) + u + 1) - rhs2(n, q, q ** (n - 2) + u)
                tl.le("G3 rhs(2) step in e >= n - 1", n - 1, d3, f"n={n} q={q} e={u}")
                tl.eq("G3 rhs(2) = q^n-(1+ns)q^(n-2)+G(e)-e", rhs2(n, q, q ** (n - 2) + u),
                      q ** n - (1 + n * s) * q ** (n - 2) + G_(u, n, q) - u, f"n={n} q={q} e={u}")
                tl.eq("G7 floor(e/s)s^2 + r_e^2 = se - P(e)", (u // s) * s * s + (u % s) ** 2,
                      s * u - P_(u, s), f"s={s} e={u}")
            if n - 1 >= q:
                t = n - 1
                for xx in range(0, 400):
                    tl.le("G2 A(x+1) - A(x) >= t", t, A_(xx + 1, t, q) - A_(xx, t, q), f"t={t} q={q} x={xx}")
                tl.eq("G11 q^t + ns q^(t-1) - q^n = D/q (arith)", q ** t + n * s * q ** (t - 1) - q ** n,
                      Dq(t, q), f"t={t} q={q}")
    print("Arithmetic (q = 2..11, n = q+1..15, u, e, x = 0..399):")
    tl.report()
    return tl


# ----------------------------------------------------------------------------
# inputs

EXH = [  # (t, q, N values, multiset?)  full arrays CA(N; t, t+2, q) with t >= q
    (2, 2, [5, 6, 7, 8], True),
    (3, 2, [10, 11], False),
    (3, 2, [10, 11], True),
]
EXH_FACE = [  # face arrays CA(M; n-2, n, q) with n - 1 >= q
    (1, 2, [2, 3, 4, 5, 6], True),   # n = 3
    (2, 3, [9, 10], False),          # n = 4, q = 3
]


def run_exhaustive():
    tl = Tally()
    for t, q, Ns, ms in EXH:
        for N in Ns:
            cnt = 0
            for a in P1.enumerate_cas(t, t + 2, q, N, ms):
                cnt += 1
                full_links(a, t, q, tl, f"exh CA({N};{t},{t+2},{q}) {a}")
                face_links(a, q, tl, f"exh-face CA({N};{t},{t+2},{q}) {a}")
                glied1(a, t, q, tl, "exh")
            print(f"  CA({N}; {t}, {t+2}, {q}) {'multisets' if ms else 'sets'}: {cnt}", flush=True)
    for v, q, Ms, ms in EXH_FACE:
        for M in Ms:
            cnt = 0
            for a in P1.enumerate_cas(v, v + 2, q, M, ms):
                cnt += 1
                face_links(a, q, tl, f"exh-face CA({M};{v},{v+2},{q}) {a}")
                glied1(a, v, q, tl, "exh-face")
            print(f"  CA({M}; {v}, {v+2}, {q}) {'multisets' if ms else 'sets'}: {cnt}", flush=True)
    tl.report()
    return tl


def run_random(seed, catools):
    rng = random.Random(seed)
    tl = Tally()
    for t, q, starts, rounds, seedfile in P1.RANDOM_CELLS:
        k = t + 2
        arrays = [P1.reduce_ca(P1.greedy_ca(t, k, q, rng), t, q, rng) for _ in range(starts)]
        if seedfile:
            base = [r[:k] for r in P1.load(os.path.join(catools, "table", "arrays", seedfile))]
            arrays.extend(P1.perturb(base, t, q, rng, rounds))
        Ns = []
        for i, a in enumerate(arrays):
            assert P1.is_ca(a, t, q)
            Ns.append(len(a))
            for lab, arr in (("", a), (" +dup", P1.with_duplicates(a, rng, 2))):
                tag = f"random({t},{k},{q})#{i} N={len(arr)}{lab}"
                if t >= q:
                    full_links(arr, t, q, tl, tag)
                if t + 1 >= q and q ** k <= 100000:
                    face_links(arr, q, tl, tag)
        print(f"  cell ({t},{k},{q}): {len(arrays)} arrays, N {min(Ns)}..{max(Ns)}", flush=True)
    tl.report()
    return tl


def run_real(catools, per_file=4):
    rng = random.Random(20261130)
    tl = Tally()
    d = os.path.join(catools, "table", "arrays")
    used = 0
    for fn in sorted(os.listdir(d)):
        try:
            N, t, k, q = P1.parse_name(fn)
        except ValueError:
            continue
        if k < t + 2 or t + 1 < q or N > 20000 or N * k > 1500000:
            continue
        full = t >= q and q ** (t + 1) <= 100000
        face = q ** (t + 2) <= 100000
        if not (full or face):
            continue
        rows = P1.load(os.path.join(d, fn))
        assert len(rows) == N and all(len(r) == k for r in rows), fn
        subsets = {tuple(range(t + 2))}
        tries = 0
        while len(subsets) < min(per_file, comb(k, t + 2)) and tries < 100:
            subsets.add(tuple(sorted(rng.sample(range(k), t + 2))))
            tries += 1
        for cols in sorted(subsets):
            sub = [tuple(r[c] for c in cols) for r in rows]
            if not P1.is_ca(sub, t, q):
                print(f"NOT A CA: {fn} {cols}")
                sys.exit(2)
            tag = f"{fn} cols{cols}"
            if full:
                full_links(sub, t, q, tl, tag)
            if face:
                face_links(sub, q, tl, tag)
        used += 1
        print(f"done {fn} ({len(subsets)} column choices)", file=sys.stderr, flush=True)
    print(f"Real arrays used: {used}")
    tl.report()
    return tl


def run_positive(catools):
    """Known values the counting machinery must reproduce."""
    bad = 0

    def chk(label, ok):
        nonlocal bad
        print(f"  {label}: {'PASS' if ok else 'FAIL'}")
        bad += not ok

    # one row 000 in [2]^3: 3 occupied lines, L = 0, H = 8 - 4 = 4, faces: 3 occupied
    tl = Tally()
    face_links([(0, 0, 0)], 2, tl, "one row")
    occ = [{(0, 0): 1} for _ in range(3)]
    chk("one row in [2]^3: ell = 3, L = 0 (via G4 identity count, no violation)",
        not tl.fail.get("G4 ell = nM - L") and P1.holes([(0, 0, 0)], 2) == 4)
    # repetition code {000,111} as CA(2;1,3,2): H = 0 = rhs(2)
    chk("repetition code: H = 0 and rhs(2) = 0", P1.holes([(0, 0, 0), (1, 1, 1)], 2) == 0 and rhs2(3, 2, 2) == 0)
    # ternary Hamming code [4,2,3]_3 as CA(9;2,4,3): H = 0, rhs(2) = 0
    Gm = [(1, 0, 1, 1), (0, 1, 1, 2)]
    code = sorted({tuple((a * Gm[0][i] + b * Gm[1][i]) % 3 for i in range(4)) for a in range(3) for b in range(3)})
    chk("ternary Hamming code: CA(9;2,4,3), H = 0, rhs(2) = 0",
        P1.is_ca(code, 2, 3) and P1.holes(code, 3) == 0 and rhs2(4, 3, 9) == 0)
    # B2's own example (link 6): {000,000,111}, n = 3, q = 2: H = 0, face sum 3, rhs(4) = -1
    ex = [(0, 0, 0), (0, 0, 0), (1, 1, 1)]
    fs = 0
    for i, j in combinations(range(3), 2):
        faces = {}
        for r in ex:
            faces.setdefault(tuple(r[p] for p in range(3) if p not in (i, j)), []).append(r)
        for fr in faces.values():
            fs += (len({r[i] for r in fr}) - 1) * (len({r[j] for r in fr}) - 1) + len(fr) - 1
    chk("example of link 6: H = 0, face sum 3, rhs(4) = -1",
        P1.holes(ex, 2) == 0 and fs == 3 and 8 - 4 * 3 + fs == -1)
    # optimal CA(5;2,4,2): link 10 charges, (S) tight: N - M - H = n x for some cut (round 6: (S) sharp)
    rows = P1.load(os.path.join(catools, "table", "arrays", "CA_5_2_4_2.txt"))
    tight = False
    for c in range(4):
        for a in range(2):
            cut = [r[:c] + r[c + 1:] for r in rows if r[c] == a]
            if 5 - len(cut) - P1.holes(cut, 2) == 3 * 1:
                tight = True
    chk("CA(5;2,4,2): (S) is tight for some cut (as found in round 6)", tight)
    # A(x) values of link 12 for (4,6,4): 189 at x = 21, 193 at x = 22, D/q = 192
    chk("A(21) = 189, A(22) = 193, D/q = 192 for (4,6,4)", A_(21, 4, 4) == 189 and A_(22, 4, 4) == 193 and Dq(4, 4) == 192)
    chk("A(169) = 2483, A(170) = 2524, D/q = 2500 for (5,7,5)",
        A_(169, 5, 5) == 2483 and A_(170, 5, 5) == 2524 and Dq(5, 5) == 2500)
    # real arrays are read and recognised
    for fn, t, q, N in (("CA_340_4_6_4.txt", 4, 4, 340), ("CA_4250_5_7_5.txt", 5, 5, 4250)):
        r = P1.load(os.path.join(catools, "table", "arrays", fn))
        chk(f"{fn}: {N} rows, is a CA", len(r) == N and P1.is_ca([x[:t + 2] for x in r], t, q))
    # enumerator: 16 labelled CA(5;2,4,2) (round 6 count) and none with 4 rows
    chk("enumerator: CA(5;2,4,2) sets = 16", sum(1 for _ in P1.enumerate_cas(2, 4, 2, 5, False)) == 16)
    chk("enumerator: CA(4;2,4,2) multisets = 0", sum(1 for _ in P1.enumerate_cas(2, 4, 2, 4, True)) == 0)
    print(f"  {'ALL PASS' if not bad else str(bad) + ' FAIL'}")
    return bad


def run_negctl(catools):
    """Targeted negative controls for the yes/no checks that the sharpening of --neg cannot reach."""
    hits = total = 0

    def chk(label, fired):
        nonlocal hits, total
        total += 1
        hits += fired
        print(f"  {label}: {'fired' if fired else 'DID NOT FIRE'}")

    rows = P1.load(os.path.join(catools, "table", "arrays", "CA_5_2_4_2.txt"))
    broken = rows[:-1]                                    # 4 rows: not a CA(.;2,4,2)
    tl = Tally()
    glied1(broken, 2, 2, tl, "broken")
    chk("G1 'm_{T,u} >= 1' on CA(5;2,4,2) minus a row", tl.fail.get("G1 m_{T,u} >= 1 for all u", 0) > 0)
    tl = Tally()
    big = P1.load(os.path.join(catools, "table", "arrays", "CA_340_4_6_4.txt"))[:-1]
    bad_cut = any(not P1.is_ca([r[:c] + r[c + 1:6] for r in big if r[c] == a], 3, 4)
                  for c in range(6) for a in range(4))
    chk("G9 'cut is CA' on CA(340;4,6,4) minus last row (some cut fails)", bad_cut)
    # G3: dedup strength check must reject a multiset whose distinct words are no CA
    chk("G3 'dedup keeps strength' rejects [(0,0,0),(0,0,0)] as CA(.;1,3,2)",
        not P1.is_ca(sorted(set([(0, 0, 0), (0, 0, 0)])), 1, 2))
    # G4 ball <=> line: with radius-2 balls the equivalence must fail somewhere
    ex = [(0, 0, 0, 0)]
    occ = [{r[:p] + r[p + 1:] for r in ex} for p in range(4)]
    fail = False
    for w in product(range(2), repeat=4):
        d = sum(1 for p in range(4) if (w[:p] + w[p + 1:]) in occ[p])
        in2 = sum(1 for i in range(4) if w[i] != 0) <= 2
        if (d > 0) != in2:
            fail = True
    chk("G4 'ball <=> occupied line' fails when balls have radius 2", fail)
    # G4 L >= 0: with c_g - 2 in place of c_g - 1 the sign check must fail
    occ2 = {}
    for r in rows:
        occ2[r[1:]] = occ2.get(r[1:], 0) + 1
    chk("G4 'L >= 0' fails for sum (c_g - 2)", sum(c - 2 for c in occ2.values()) < 0)
    # G10 existence: for a hole of the cut no j can match (else it would be in a cut ball)
    # cuts of real arrays here have no holes, so use the smallest artificial case:
    # cut {000} in [2]^3, word 110 at distance 2 (a hole): no j may match
    cut = [(0, 0, 0)]
    w = (1, 1, 0)
    ex_fail = not any(tuple(w[p] for p in range(3) if p != j) in {tuple(u[p] for p in range(3) if p != j) for u in cut}
                      for j in range(3))
    chk("G10 'a matching j exists' fails for the hole 110 of the cut {000}", ex_fail)
    print(f"  {hits} of {total} fired")
    return 0 if hits == total else 1


def main():
    global NEG
    args = [a for a in sys.argv[1:] if a != "--neg"]
    NEG = "--neg" in sys.argv
    mode = args[0]
    print(f"mode={mode} neg={NEG}")
    if mode == "arith":
        tl = run_arith()
    elif mode == "exhaustive":
        tl = run_exhaustive()
    elif mode == "random":
        tl = run_random(int(args[1]), args[2])
    elif mode == "real":
        tl = run_real(args[1])
    elif mode == "positive":
        return 1 if run_positive(args[1]) else 0
    elif mode == "negctl":
        return run_negctl(args[1])
    else:
        raise SystemExit("unknown mode")
    if NEG:
        never = [k for k in sorted(tl.count) if not tl.fail.get(k)]
        print("NEGATIVE MODE: checks that fired:", sum(1 for k in tl.count if tl.fail.get(k)), "of", len(tl.count))
        for k in never:
            print("  never tight (did not fire):", k)
    return 1 if tl.fail else 0


if __name__ == "__main__":
    sys.exit(main())
