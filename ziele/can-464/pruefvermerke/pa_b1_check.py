"""Independent checks for claim B1 (counting bound for CAN(t, t+2, q)).

Reviewer A. Checks links 2, 4, 5, 7, 9, 10, 11, the full inequality (S)/(F) on
actual covering arrays, and the arithmetic of links 14-16. Includes a positive
control (known CAN(2,4,2) = 5 recovered by exhaustive search) and negative
controls (deliberately wrong formulas / non-covering arrays must be flagged).
Pure Python, exact integer / Fraction arithmetic.
"""
import itertools as it
import random
import sys
from fractions import Fraction as F
from math import comb

random.seed(20261129)
FAIL = []


def check(cond, msg):
    if not cond:
        FAIL.append(msg)
    return cond


def dist(u, w):
    return sum(a != b for a, b in zip(u, w))


def ball(r, q):
    out = [tuple(r)]
    for p in range(len(r)):
        for v in range(q):
            if v != r[p]:
                w = list(r); w[p] = v; out.append(tuple(w))
    return out


def I_formula(d, k, q):
    b = 1 + k * (q - 1)
    return {0: b, 1: q, 2: 2}.get(d, 0)


# ---------- Link 4: |B_i ∩ B_j| depends only on d ----------
def link4(k, q, formula, pairs=None):
    words = list(it.product(range(q), repeat=k))
    bad = 0
    it_pairs = pairs if pairs is not None else it.product(words, repeat=2)
    for u, w in it_pairs:
        inter = sum(1 for z in ball(u, q) if dist(z, w) <= 1)
        if inter != formula(dist(u, w), k, q):
            bad += 1
    return bad


n4 = 0
for k in range(1, 6):
    for q in range(2, 5):
        if q ** k > 1100:
            continue
        bad = link4(k, q, I_formula)
        n4 += 1
        check(bad == 0, f"link4 k={k} q={q}: {bad} mismatches")
print(f"link4: exhaustive over {n4} (k,q) grids (k<=5, q<=4, all ordered word pairs), "
      f"mismatches total: {len([f for f in FAIL if f.startswith('link4')])}")
# negative control: wrong value at d=2 must be detected
neg = link4(4, 3, lambda d, k, q: 1 if d == 2 else I_formula(d, k, q))
print(f"link4 negative control (I=1 at d=2): {neg} mismatches flagged (must be >0)")
check(neg > 0, "link4 negative control did not fire")

# ---------- Link 5: a_ij = C(k-d, t) for k = t+2 ----------
n5 = 0
for t in range(1, 4):
    k = t + 2
    for q in range(2, 4 if t == 3 else 5):
        words = list(it.product(range(q), repeat=k))
        Ts = list(it.combinations(range(k), t))
        for u, w in it.product(words, repeat=2):
            a = sum(1 for T in Ts if all(u[p] == w[p] for p in T))
            d = dist(u, w)
            n5 += 1
            check(a == comb(k - d, t) if k - d >= t else a == 0, f"link5 t={t} q={q} {u} {w}")
            exp = {0: comb(k, t), 1: t + 1, 2: 1}.get(d, 0)
            check(a == exp, f"link5-table t={t} q={q} {u} {w}")
print(f"link5: {n5} ordered pairs checked (t<=3, k=t+2, q<=4 resp. 3); failures: "
      f"{len([f for f in FAIL if f.startswith('link5')])}")
# negative control: claim a = C(k-d, t-1) must be flagged
u, w = (0,) * 5, (1, 1, 0, 0, 0)
Ts = list(it.combinations(range(5), 3))
a = sum(1 for T in Ts if all(u[p] == w[p] for p in T))
print(f"link5 negative control: a={a}, wrong formula C(3,2)={comb(3,2)} -> flagged={a != comb(3,2)}")
check(a != comb(3, 2), "link5 negative control did not fire")

# ---------- Link 2: Bonferroni with repeated members ----------
for _ in range(2000):
    W = 12
    fam = [frozenset(random.sample(range(W), random.randint(0, W))) for _ in range(random.randint(1, 7))]
    if random.random() < 0.3:
        fam.append(fam[0])
    lhs = sum(len(A) for A in fam) - sum(len(A & B) for A, B in it.combinations(fam, 2))
    check(lhs <= len(frozenset().union(*fam)) <= W, "link2")
print("link2: 2000 random families (with duplicates) ok" if not [f for f in FAIL if f == 'link2'] else "link2 FAIL")


# ---------- Link 7: c = 1/2 iff q <= t+1 ----------
for t in range(1, 60):
    for q in range(2, 3 * t + 10):
        k = t + 2; b = 1 + k * (q - 1); C = comb(k, t)
        c = min(F(1, 2), F(t + 1, q), F(C, b))
        check((c == F(1, 2)) == (q <= t + 1), f"link7 t={t} q={q}")
        if t >= q:
            check(F(t + 1, q) > F(1, 2) and F(C, b) > F(1, 2), f"link7a t={t} q={q}")
        check(C == (t + 2) * (t + 1) // 2, "C formula")
        check(b * q ** t - q ** k == q ** t * (q - 1) * (t + 1 - q), f"D identity t={t} q={q}")
print("link7/7a/D-identity: grid t<60, q<3t+10 checked")


# ---------- Links 3, 8, 9, 10, 11 and (S) on actual arrays ----------
def analyse(rows, t, q):
    k = t + 2; N = len(rows); b = 1 + k * (q - 1); C = comb(k, t)
    c = min(F(1, 2), F(t + 1, q), F(C, b))
    Ts = list(it.combinations(range(k), t))
    is_ca = all(len({tuple(r[p] for p in T) for r in rows}) == q ** t for T in Ts)
    P = sum(len(set(ball(r1, q)) & set(ball(r2, q))) for r1, r2 in it.combinations(rows, 2))
    A = sum(sum(1 for T in Ts if all(r1[p] == r2[p] for p in T)) for r1, r2 in it.combinations(rows, 2))
    A2 = 0; maxT = 0
    for T in Ts:
        cnt = {}
        for r in rows:
            key = tuple(r[p] for p in T); cnt[key] = cnt.get(key, 0) + 1
        s = sum(comb(m, 2) for m in cnt.values()); A2 += s; maxT = max(maxT, s)
    x = N - q ** t
    res = dict(is_ca=is_ca, P_ok=P >= b * N - q ** k, link9=A == A2,
               link8=A >= c * P, link10=(x >= 0 and maxT <= x * (x + 1) // 2),
               link11=(x >= 0 and A <= C * x * (x + 1) // 2),
               S=(x >= 0 and c * (b * N - q ** k) <= F(C * x * (x + 1), 2)))
    return res


def verify_ca(rows, t, q, tag):
    r = analyse(rows, t, q)
    for key in ("P_ok", "link9", "link8", "link10", "link11", "S"):
        check(r[key], f"{tag} {key} rows={rows}")
    return r


# Positive control + exhaustive: t=2, k=4, q=2, N=4..6 (multisets of rows)
words = list(it.product(range(2), repeat=4))
found = {}
for N in (4, 5, 6):
    nca = 0
    for rows in it.combinations_with_replacement(words, N):
        Ts = it.combinations(range(4), 2)
        if all(len({(r[a], r[b]) for r in rows}) == 4 for a, b in Ts):
            nca += 1
            verify_ca(list(rows), 2, 2, f"exh(2,4,2,N={N})")
    found[N] = nca
print(f"positive control (2,4,2): #CA multisets by N = {found}; known CAN(2,4,2)=5 -> "
      f"{'recovered' if found[4] == 0 and found[5] > 0 else 'NOT recovered'}")
check(found[4] == 0 and found[5] > 0, "positive control failed")

# exhaustive: t=1, k=3, q=3, N=3..5
words = list(it.product(range(3), repeat=3)); cnt = 0
for N in (3, 4, 5):
    for rows in it.combinations_with_replacement(words, N):
        if all(len({r[p] for r in rows}) == 3 for p in range(3)):
            verify_ca(list(rows), 1, 3, f"exh(1,3,3,N={N})"); cnt += 1
print(f"exhaustive (1,3,3), N=3..5: {cnt} CAs checked")

# random CAs by greedy completion: (3,5,2), (2,4,3), (3,5,3), (2,4,4)
def random_ca(t, q, extra):
    k = t + 2; Ts = list(it.combinations(range(k), t)); rows = []
    need = {(T, u) for T in Ts for u in it.product(range(q), repeat=t)}
    while need:
        T, u = random.choice(sorted(need))
        r = [random.randrange(q) for _ in range(k)]
        for p, v in zip(T, u):
            r[p] = v
        rows.append(tuple(r))
        need -= {(T2, tuple(r[p] for p in T2)) for T2 in Ts}
    for _ in range(extra):
        rows.append(random.choice(rows) if random.random() < 0.5 else tuple(random.randrange(q) for _ in range(k)))
    return rows

nr = 0
for (t, q, reps) in ((3, 2, 300), (2, 3, 300), (3, 3, 60), (2, 4, 100), (1, 5, 300)):
    for _ in range(reps):
        rows = random_ca(t, q, random.randint(0, 4))
        r = verify_ca(rows, t, q, f"rand({t},{t+2},{q})"); nr += 1
        check(r["is_ca"], "generator produced non-CA")
print(f"random CAs checked: {nr}")

# tight-ish: OA(9;2,4,3) plus duplicates (x small) — (S) and link10 at the edge
oa = [(a, b, (a + b) % 3, (a + 2 * b) % 3) for a in range(3) for b in range(3)]
for extra in range(0, 5):
    for _ in range(30):
        rows = oa + [random.choice(oa) for _ in range(extra)]
        verify_ca(rows, 2, 3, "oa+dup")
print("OA(9;2,4,3) + duplicate rows: checked")

# negative control: non-covering arrays must violate link10/11
bad_rows = [(0, 0, 0, 0)] * 5
r = analyse(bad_rows, 2, 2)
print(f"negative control (5 identical rows, (2,4,2)): is_ca={r['is_ca']} link10={r['link10']} "
      f"link11={r['link11']} -> flagged={not r['link10'] and not r['link11']}")
check(not r["link10"] and not r["link11"], "negative control (non-CA) did not fire")

# ---------- Links 14-16 ----------
def bound(t, q):
    k = t + 2; b = 1 + k * (q - 1); C = comb(k, t); D = b * q ** t - q ** k
    g = lambda x: C * x * (x + 1) - b * x - D
    x = 0
    while g(x) < 0:
        x += 1
    return q ** t + x, b, C, D, g

for (t, q, claim, x1) in ((4, 4, 264, 7), (5, 5, 3150, 24)):
    Nmin, b, C, D, g = bound(t, q)
    print(f"({t},{t+2},{q}): b={b} C={C} D={D} g({x1})={g(x1)} g({x1+1})={g(x1+1)} "
          f"first x with g>=0: {Nmin - q**t} -> bound N>={Nmin} (claim {claim})")
    check(Nmin == claim and g(x1) < 0 <= g(x1 + 1), f"link15/16 ({t},{q})")
    # link 14 convexity claim: g<0 on all integers 0..x1
    check(all(g(x) < 0 for x in range(x1 + 1)), "link14 convexity")

# sanity table vs small known exact values (exhaustive above for (2,4,2))
print("bound table (t, q): N >=", {(t, q): bound(t, q)[0] for t in range(1, 6) for q in range(2, t + 2)})

print("FAILURES:", len(FAIL))
for f in FAIL[:20]:
    print("  ", f)
sys.exit(1 if FAIL else 0)
