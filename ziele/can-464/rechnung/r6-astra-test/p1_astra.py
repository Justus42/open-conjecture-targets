#!/usr/bin/env python3
"""Falsification test (round 6, program 1) for the inequalities (2) and (1)
proposed in ziele/can-464/versuche/openrouter/r5-astra-ideen.md, section 1.

Everything is counted directly on the words of an array; nothing is proved here.
No inequality is repaired or reinterpreted: each tested statement is written out
below exactly as read, and every place where the text leaves a choice is tested in
all its readings and labelled.

Notation (from the answer): array with n columns, q symbols, strength n - 2,
M = q^(n-2) + e rows, s = q - 1, J = C(n, 2), r_e = e mod s,
H = number of words of [q]^n outside every radius-1 ball around a row.

  (2)       H <= q^n - (1 + n s) M + J [q e - r_e (s - r_e)]           (needs n - 1 >= q)
  (2-face)  H <= q^n - (1 + n s) M + sum over 2-dim coordinate faces with m >= 1 rows
                 of [(a - 1)(b - 1) + m - 1]
            (stated in the answer as an intermediate step of the proof of (2);
             a, b = number of used values on the two free axes)

Full array CA(N; t, t + 2, q), t >= q, N = q^t + x, n = t + 1,
D = q^t (q - 1)(t + 1 - q).  For a column c and symbol sigma the "cut" consists of
the rows with sigma in column c, column c deleted (n = t + 1 columns, M rows).

  (S)       N - M - H(cut) <= n x                       ("Symbolschnitt" step)
  (1e)      t x + (q J - n s) e - J r_e (s - r_e) >= D / q    (1) with e of the cut
  (1)       t x + (q J - n s) y - J r (s - r) >= D / q,   y = floor(x / q), r = y mod s

(S) and (1e) are stated for the rarest symbol of "a column"; they are tested for the
rarest symbol of every column (reading A) and, separately, for every (column, symbol)
(reading B, stronger than claimed; a failure there is reported but is not a
counterexample to the answer).

Duplicate rows: the answer assumes distinct rows.  Every array is tested as given;
the duplicate tests add copies of rows and are labelled "with duplicates".
In (2-face) the face count m counts rows with multiplicity (reading m1) and distinct
words (reading m2); both are reported.

Usage:
  python3 -I p1_astra.py <ca-tools> real        real arrays from table/arrays
  python3 -I p1_astra.py <ca-tools> random SEED random and perturbed arrays
  python3 -I p1_astra.py - exhaustive           exhaustive small cases
  python3 -I p1_astra.py - positive             positive controls
  python3 -I p1_astra.py <ca-tools> negative    negative controls (must FAIL)
"""
import gzip
import os
import random
import sys
from itertools import combinations, product
from math import comb

# ----------------------------------------------------------------------------
# basic objects


def is_ca(rows, t, q):
    k = len(rows[0])
    for T in combinations(range(k), t):
        seen = {tuple(r[p] for p in T) for r in rows}
        if len(seen) != q ** t:
            return False
    return True


def holes(rows, q):
    """H: number of words at distance >= 2 from every row (computed by marking balls)."""
    n = len(rows[0])
    covered = set()
    for r in set(rows):
        covered.add(r)
        for p in range(n):
            for v in range(q):
                if v != r[p]:
                    covered.add(r[:p] + (v,) + r[p + 1:])
    return q ** n - len(covered)


def face_sum(rows, q, distinct):
    """sum over 2-dim faces with m >= 1 rows of (a-1)(b-1) + m - 1."""
    n = len(rows[0])
    src = sorted(set(rows)) if distinct else rows
    total = 0
    for i, j in combinations(range(n), 2):
        faces = {}
        for r in src:
            key = tuple(r[p] for p in range(n) if p != i and p != j)
            faces.setdefault(key, []).append(r)
        for fr in faces.values():
            m = len(fr)
            a = len({r[i] for r in fr})
            b = len({r[j] for r in fr})
            total += (a - 1) * (b - 1) + m - 1
    return total


def rhs2(n, q, M):
    s = q - 1
    J = comb(n, 2)
    e = M - q ** (n - 2)
    re = e % s
    return q ** n - (1 + n * s) * M + J * (q * e - re * (s - re))


def lhs1(t, q, x, e_or_y):
    n = t + 1
    s = q - 1
    J = comb(n, 2)
    r = e_or_y % s
    return t * x + (q * J - n * s) * e_or_y - J * r * (s - r)


def dq(t, q):
    # D / q, D = q^t (q - 1)(t + 1 - q); exact integer
    return q ** (t - 1) * (q - 1) * (t + 1 - q)


# ----------------------------------------------------------------------------
# the tests on one array


class Tally:
    def __init__(self):
        self.count = {}
        self.fail = {}
        self.examples = {}

    def add(self, name, ok, info):
        self.count[name] = self.count.get(name, 0) + 1
        if not ok:
            self.fail[name] = self.fail.get(name, 0) + 1
            self.examples.setdefault(name, []).append(info)

    def report(self, out=sys.stdout):
        for name in sorted(self.count):
            f = self.fail.get(name, 0)
            print(f"  {name:38s} tested {self.count[name]:8d}  violations {f}", file=out)
            for ex in self.examples.get(name, [])[:5]:
                print(f"      e.g. {ex}", file=out)


def test_2(rows, q, tag, tally, prefix=""):
    """(2) and (2-face) on an array of strength n-2 in n columns (caller checks strength)."""
    n = len(rows[0])
    if n - 1 < q:
        return None
    M = len(rows)
    H = holes(rows, q)
    R = rhs2(n, q, M)
    tally.add(prefix + "(2)", H <= R, f"{tag}: n={n} q={q} M={M} H={H} rhs={R}")
    base = q ** n - (1 + n * (q - 1)) * M
    for distinct, lab in ((False, "m1"), (True, "m2")):
        F = face_sum(rows, q, distinct)
        tally.add(prefix + f"(2-face,{lab})", H <= base + F,
                  f"{tag}: n={n} q={q} M={M} H={H} rhs={base + F}")
    return H, R


def test_full(rows, t, q, tag, tally, prefix="", every_symbol=True):
    """(S), (1e), (1) on a CA(N; t, t+2, q) with t >= q, plus (2) on every cut."""
    k = t + 2
    N = len(rows)
    x = N - q ** t
    n = t + 1
    y = x // q
    v1 = lhs1(t, q, x, y)
    tally.add(prefix + "(1)", v1 >= dq(t, q), f"{tag}: t={t} q={q} N={N} lhs={v1} D/q={dq(t, q)}")
    for c in range(k):
        cuts = {}
        for r in rows:
            cuts.setdefault(r[c], []).append(r[:c] + r[c + 1:])
        counts = {sym: len(cuts.get(sym, [])) for sym in range(q)}
        rare = min(counts.values())
        for sym in range(q):
            cut = cuts.get(sym, [])
            M = len(cut)
            if M == 0:
                continue
            is_rare = (M == rare)
            if not is_rare and not every_symbol:
                continue
            e = M - q ** (t - 1)
            H = holes(cut, q)
            # (2) on the cut (the cut is a CA of strength t-1 = n-2 in n columns)
            R = rhs2(n, q, M)
            lab = "rarest" if is_rare else "other"
            tally.add(prefix + f"(2) on cut, {lab}", H <= R,
                      f"{tag}: col={c} sym={sym} M={M} H={H} rhs={R}")
            okS = (N - M - H <= n * x)
            le = lhs1(t, q, x, e)
            ok1e = le >= dq(t, q)
            if is_rare:
                tally.add(prefix + "(S) rarest [A]", okS, f"{tag}: col={c} sym={sym} N-M-H={N - M - H} nx={n * x}")
                tally.add(prefix + "(1e) rarest [A]", ok1e, f"{tag}: col={c} sym={sym} e={e} lhs={le}")
                tally.add(prefix + "e <= y for rarest", e <= y, f"{tag}: col={c} e={e} y={y}")
            tally.add(prefix + "(S) every symbol [B]", okS, f"{tag}: col={c} sym={sym} N-M-H={N - M - H} nx={n * x}")
            tally.add(prefix + "(1e) every symbol [B]", ok1e, f"{tag}: col={c} sym={sym} e={e} lhs={le}")


def with_duplicates(rows, rng, how_many):
    out = list(rows)
    for _ in range(how_many):
        out.append(rng.choice(rows))
    return out


# ----------------------------------------------------------------------------
# inputs


def load(path):
    op = gzip.open if path.endswith(".gz") else open
    rows = []
    with op(path, "rt") as f:
        for line in f:
            if line.strip():
                rows.append(tuple(int(v) for v in line.split()))
    return rows


def parse_name(fn):
    base = fn.split(".")[0]
    parts = base.split("_")
    N, t, k, q = (int(v) for v in parts[1:5])
    return N, t, k, q


def real_arrays(catools, max_words=100000, max_rows=60000):
    """All files with k >= t + 2 and t + 1 >= q, within size limits (q^(t+2) words, N, N*k)."""
    d = os.path.join(catools, "table", "arrays")
    for fn in sorted(os.listdir(d)):
        try:
            N, t, k, q = parse_name(fn)
        except ValueError:
            continue
        if k < t + 2 or q ** (t + 2) > max_words or N > max_rows or N * k > 3000000:
            continue
        if t + 1 < q:       # neither (2) (needs t + 1 >= q) nor (1) (needs t >= q) applies
            continue
        yield fn, N, t, k, q


def run_real(catools):
    tally = Tally()   # projections whose rows are pairwise distinct
    proj = Tally()    # projections onto t+2 columns that contain repeated rows
    dup = Tally()     # distinct projections with about 5 percent copies added
    rng = random.Random(20261130)
    used = []
    for fn, N, t, k, q in real_arrays(catools):
        rows = load(os.path.join(catools, "table", "arrays", fn))
        assert len(rows) == N and all(len(r) == k for r in rows), fn
        # column choices: all (t+2)-subsets if few, else 8 random ones plus the first
        if comb(k, t + 2) <= 8:
            subsets = list(combinations(range(k), t + 2))
        else:
            subsets = {tuple(range(t + 2))}
            while len(subsets) < 8:
                subsets.add(tuple(sorted(rng.sample(range(k), t + 2))))
            subsets = sorted(subsets)
        for cols in subsets:
            sub = [tuple(r[c] for c in cols) for r in rows]
            if not is_ca(sub, t, q):
                print(f"NOT A CA: {fn} cols {cols}")
                return 2
            tag = f"{fn} cols{cols}"
            distinct = len(set(sub)) == len(sub)
            tl = tally if distinct else proj
            if t + 1 >= q:
                test_2(sub, q, tag, tl)
            if t >= q:
                test_full(sub, t, q, tag, tl)
            if distinct and t >= q:
                d = with_duplicates(sub, rng, max(1, N // 20))
                test_full(d, t, q, tag + " +dup", dup)
            if distinct and t + 1 >= q:
                d = with_duplicates(sub, rng, max(1, N // 20))
                test_2(d, q, tag + " +dup", dup)
        used.append(f"{fn} ({len(subsets)} column choices)")
        print(f"done {fn}", file=sys.stderr, flush=True)
    print("Arrays used:")
    for u in used:
        print("  " + u)
    print("Column choices whose rows are pairwise distinct:")
    tally.report()
    print("Column choices whose projection has repeated rows (as projected, no copies added):")
    proj.report()
    print("Distinct column choices with copies of rows added (about 5 percent):")
    dup.report()
    return 1 if (tally.fail or proj.fail or dup.fail) else 0


# ----------------------------------------------------------------------------
# random covering arrays: greedy construction, reduction, perturbation


def all_words(n, q):
    return list(product(range(q), repeat=n))


def greedy_ca(t, k, q, rng, start=None, samples=40):
    tsets = list(combinations(range(k), t))
    rows = list(start or [])
    unc = set()
    have = {T: set() for T in tsets}
    for r in rows:
        for T in tsets:
            have[T].add(tuple(r[p] for p in T))
    for T in tsets:
        for u in product(range(q), repeat=t):
            if u not in have[T]:
                unc.add((T, u))
    while unc:
        T0, u0 = rng.choice(sorted(unc))
        best, bestgain = None, -1
        for _ in range(samples):
            w = [rng.randrange(q) for _ in range(k)]
            for p, v in zip(T0, u0):
                w[p] = v
            w = tuple(w)
            gain = sum(1 for T in tsets if (T, tuple(w[p] for p in T)) in unc)
            if gain > bestgain:
                best, bestgain = w, gain
        rows.append(best)
        for T in tsets:
            unc.discard((T, tuple(best[p] for p in T)))
    return rows


def reduce_ca(rows, t, q, rng):
    k = len(rows[0])
    tsets = list(combinations(range(k), t))
    cnt = {}
    for r in rows:
        for T in tsets:
            key = (T, tuple(r[p] for p in T))
            cnt[key] = cnt.get(key, 0) + 1
    order = list(range(len(rows)))
    rng.shuffle(order)
    keep = [True] * len(rows)
    for i in order:
        r = rows[i]
        if all(cnt[(T, tuple(r[p] for p in T))] >= 2 for T in tsets):
            keep[i] = False
            for T in tsets:
                cnt[(T, tuple(r[p] for p in T))] -= 1
    return [r for r, kp in zip(rows, keep) if kp]


def perturb(rows, t, q, rng, rounds):
    best = rows
    cur = rows
    for _ in range(rounds):
        cur = list(cur)
        for _ in range(rng.randint(1, 3)):
            cur.pop(rng.randrange(len(cur)))
        cur = greedy_ca(t, len(rows[0]), q, rng, start=cur)
        cur = reduce_ca(cur, t, q, rng)
        if len(cur) <= len(best):
            best = cur
        yield cur


RANDOM_CELLS = [  # (t, q, number of greedy starts, perturbation rounds, seed file or None)
    (2, 2, 30, 30, "CA_5_2_4_2.txt"),
    (3, 2, 30, 30, "CA_10_3_5_2_fa048d2c.txt"),
    (4, 2, 20, 30, "CA_21_4_6_2_2c6505cd.txt"),
    (5, 2, 10, 20, "CA_42_5_7_2_51a17b07.txt"),
    (2, 3, 20, 20, "CA_9_2_4_3.txt"),        # only (2) applies (t + 1 >= q)
    (3, 3, 10, 30, "CA_33_3_6_3.txt"),
    (4, 3, 5, 15, "CA_111_4_6_3.txt"),
    (3, 4, 5, 10, "CA_64_3_6_4.txt"),        # only (2) applies
    (4, 4, 3, 10, "CA_340_4_6_4.txt"),
]


def run_random(catools, seed):
    rng = random.Random(seed)
    tally = Tally()
    dup = Tally()
    sizes = {}
    for t, q, starts, rounds, seedfile in RANDOM_CELLS:
        k = t + 2
        arrays = []
        for _ in range(starts):
            a = reduce_ca(greedy_ca(t, k, q, rng), t, q, rng)
            arrays.append(a)
        if seedfile and catools != "-":
            base = load(os.path.join(catools, "table", "arrays", seedfile))
            base = [r[:k] for r in base]
            arrays.extend(perturb(base, t, q, rng, rounds))
        for i, a in enumerate(arrays):
            assert is_ca(a, t, q)
            sizes.setdefault((t, k, q), []).append(len(a))
            tag = f"random({t},{k},{q})#{i} N={len(a)}"
            if t + 1 >= q:
                test_2(a, q, tag, tally)
                test_2(with_duplicates(a, rng, 2), q, tag + " +dup", dup)
            if t >= q:
                test_full(a, t, q, tag, tally)
                test_full(with_duplicates(a, rng, 2), t, q, tag + " +dup", dup)
    print(f"Random arrays, seed {seed}:")
    for key in sorted(sizes):
        v = sizes[key]
        print(f"  cell {key}: {len(v)} arrays, N from {min(v)} to {max(v)}")
    print("As constructed (every added row covers a new tuple, so rows are distinct):")
    tally.report()
    print("With 2 duplicate rows added:")
    dup.report()
    return 1 if (tally.fail or dup.fail) else 0


# ----------------------------------------------------------------------------
# exhaustive enumeration of all covering arrays of a given size


def enumerate_cas(t, k, q, N, multiset):
    words = all_words(k, q)
    tsets = list(combinations(range(k), t))
    W = len(words)
    proj = [[tuple(w[p] for p in T) for T in tsets] for w in words]
    # last word index that covers (T, u)
    lastidx = {}
    for i, w in enumerate(words):
        for ti in range(len(tsets)):
            lastidx[(ti, proj[i][ti])] = i
    cov = [dict() for _ in tsets]
    chosen = []

    def rec(start):
        d = len(chosen)
        R = N - d
        missing = 0
        for ti in range(len(tsets)):
            m = q ** t - len(cov[ti])
            if m > R:
                return
        if R == 0:
            yield list(chosen)
            return
        # every uncovered (T, u) must still be reachable
        for ti in range(len(tsets)):
            if len(cov[ti]) < q ** t:
                for u in product(range(q), repeat=t):
                    if u not in cov[ti] and lastidx[(ti, u)] < start:
                        return
        for i in range(start, W):
            chosen.append(words[i])
            for ti in range(len(tsets)):
                u = proj[i][ti]
                cov[ti][u] = cov[ti].get(u, 0) + 1
            yield from rec(i if multiset else i + 1)
            for ti in range(len(tsets)):
                u = proj[i][ti]
                cov[ti][u] -= 1
                if cov[ti][u] == 0:
                    del cov[ti][u]
            chosen.pop()

    yield from rec(0)


EXHAUSTIVE = [  # (t, q, N values, multiset?)
    (1, 2, [2, 3, 4, 5, 6], True),     # (2) with n = 3 (strength 1); (1) needs t >= q: no
    (2, 2, [5, 6, 7, 8], True),        # (2) n = 4 and (1), (S), (1e)
    (2, 3, [9, 10], False),            # (2) n = 4, q = 3
    (3, 2, [10, 11], False),           # (2) n = 5 and (1), (S), (1e), distinct rows
    (3, 2, [10, 11], True),            # same with repeated rows allowed
]


def run_exhaustive():
    tally = Tally()
    for t, q, Ns, multiset in EXHAUSTIVE:
        k = t + 2
        for N in Ns:
            cnt = 0
            for a in enumerate_cas(t, k, q, N, multiset):
                cnt += 1
                tag = f"exh({t},{k},{q}) N={N} {'multi' if multiset else 'set'} {a}"
                pre = "multi " if multiset else ""
                if t + 1 >= q:
                    test_2(a, q, tag, tally, prefix=pre)
                if t >= q:
                    test_full(a, t, q, tag, tally, prefix=pre)
            print(f"  CA({N}; {t}, {k}, {q}) {'multisets' if multiset else 'sets of distinct rows'}: {cnt}")
            sys.stdout.flush()
    tally.report()
    return 1 if tally.fail else 0


# ----------------------------------------------------------------------------
# controls


def run_positive():
    """Known cases the tool must reproduce exactly."""
    bad = 0
    # 1. ternary Hamming code [4,2,3]_3: perfect (H = 0), OA(9; 2, 4, 3) -> (2) tight: rhs = 0
    G = [(1, 0, 1, 1), (0, 1, 1, 2)]
    code = sorted({tuple((a * G[0][i] + b * G[1][i]) % 3 for i in range(4))
                   for a in range(3) for b in range(3)})
    H = holes(code, 3)
    R = rhs2(4, 3, 9)
    ok = len(code) == 9 and is_ca(code, 2, 3) and H == 0 and R == 0
    print(f"  ternary Hamming code: |C|={len(code)} CA(9;2,4,3)={is_ca(code, 2, 3)} H={H} rhs(2)={R}  {'PASS' if ok else 'FAIL'}")
    bad += not ok
    # 2. binary repetition code {000, 111}: perfect, CA(2; 1, 3, 2): H = 0, rhs(2) = 8 - 4*2 + 3*0 = 0
    rep = [(0, 0, 0), (1, 1, 1)]
    H = holes(rep, 2)
    R = rhs2(3, 2, 2)
    ok = is_ca(rep, 1, 2) and H == 0 and R == 0
    print(f"  binary repetition code: H={H} rhs(2)={R}  {'PASS' if ok else 'FAIL'}")
    bad += not ok
    # 3. hand-computed hole count: single row 0000 in [2]^4 -> covered 5, H = 11
    H = holes([(0, 0, 0, 0)], 2)
    ok = H == 11
    print(f"  single row in [2]^4: H={H} (expected 11)  {'PASS' if ok else 'FAIL'}")
    bad += not ok
    # 4. exhaustive enumerator: known counts of labelled CA(5; 2, 4, 2) as sets.
    #    CAN(2,4,2) = 5 and the optimal array is unique up to isomorphism (CKRS §5.1);
    #    the number of labelled copies is computed here by applying all column
    #    permutations and symbol flips to one known array and must equal the count found.
    known = [(0, 0, 0, 0), (1, 1, 1, 0), (1, 1, 0, 1), (1, 0, 1, 1), (0, 1, 1, 1)]
    from itertools import permutations
    orbit = set()
    for perm in permutations(range(4)):
        for flips in product(range(2), repeat=4):
            orbit.add(tuple(sorted(tuple(r[perm[i]] ^ flips[i] for i in range(4)) for r in known)))
    found = {tuple(sorted(a)) for a in enumerate_cas(2, 4, 2, 5, False)}
    ok = found == orbit and is_ca(known, 2, 2)
    print(f"  enumerator CA(5;2,4,2): found {len(found)}, orbit of known array {len(orbit)}  {'PASS' if ok else 'FAIL'}")
    bad += not ok
    # 5. no CA(4; 2, 4, 2) exists (CAN = 5): enumerator must find none
    n4 = sum(1 for _ in enumerate_cas(2, 4, 2, 4, True))
    ok = n4 == 0
    print(f"  enumerator CA(4;2,4,2) multisets: {n4} (expected 0)  {'PASS' if ok else 'FAIL'}")
    bad += not ok
    return 1 if bad else 0


def run_negative(catools):
    """Deliberately wrong statements must be flagged; a wrong array must be rejected."""
    hits = 0
    total = 0
    # N1: (1) sharpened by 1 (D/q + 1) must fail at the optimal CA(5; 2, 4, 2) (lhs = D/q there)
    rows = load(os.path.join(catools, "table", "arrays", "CA_5_2_4_2.txt"))
    x = len(rows) - 4
    v = lhs1(2, 2, x, x // 2)
    total += 1
    flag = not (v >= dq(2, 2) + 1)
    hits += flag
    print(f"  N1 (1) with D/q+1 at CA(5;2,4,2): lhs={v}, D/q+1={dq(2, 2) + 1} -> {'flagged' if flag else 'NOT flagged'}")
    # N2: (S) with n x replaced by (n - 1) x = t x at the optimal CA(5; 2, 4, 2): must be flagged
    rows = load(os.path.join(catools, "table", "arrays", "CA_5_2_4_2.txt"))
    N, t, q = len(rows), 2, 2
    x = N - q ** t
    flag = False
    for c in range(4):
        for sym in range(2):
            cut = [r[:c] + r[c + 1:] for r in rows if r[c] == sym]
            if N - len(cut) - holes(cut, q) > t * x:
                flag = True
    total += 1
    hits += flag
    print(f"  N2 (S) with t*x instead of n*x at CA(5;2,4,2): {'flagged' if flag else 'NOT flagged'}")
    # N3: (2) without the J[...] term (pure sphere packing) on the cuts of CA(21; 4, 6, 2)
    rows = load(os.path.join(catools, "table", "arrays", "CA_21_4_6_2_2c6505cd.txt"))
    flag = False
    for c in range(6):
        for sym in range(2):
            cut = [r[:c] + r[c + 1:] for r in rows if r[c] == sym]
            if holes(cut, 2) > 2 ** 5 - (1 + 5) * len(cut):
                flag = True
    total += 1
    hits += flag
    print(f"  N3 (2) without face term on cuts of CA(21;4,6,2): {'flagged' if flag else 'NOT flagged'}")
    # N4: covering check rejects the 340-row array with its last row removed
    flag = not is_ca(rows_340_minus := load(os.path.join(catools, "table", "arrays", "CA_340_4_6_4.txt"))[:-1], 4, 4)
    total += 1
    hits += flag
    print(f"  N4 CA(340;4,6,4) minus last row rejected as CA: {'flagged' if flag else 'NOT flagged'}")
    # N5: the tally machinery itself reports a violation when fed a false statement
    tl = Tally()
    tl.add("dummy", False, "x")
    flag = tl.fail.get("dummy") == 1
    total += 1
    hits += flag
    print(f"  N5 tally counts a violation: {'flagged' if flag else 'NOT flagged'}")
    print(f"  {hits} of {total} negative controls flagged")
    return 0 if hits == total else 1


def main():
    catools, mode = sys.argv[1], sys.argv[2]
    if mode == "real":
        return run_real(catools)
    if mode == "random":
        return run_random(catools, int(sys.argv[3]))
    if mode == "exhaustive":
        return run_exhaustive()
    if mode == "positive":
        return run_positive()
    if mode == "negative":
        return run_negative(catools)
    raise SystemExit("unknown mode")


if __name__ == "__main__":
    sys.exit(main())
