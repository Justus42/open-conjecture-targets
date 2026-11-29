#!/usr/bin/env python3
"""Link check for claim B1 (can-464, round 2): evaluate every inequality of the
proof chain separately on real covering arrays read from a local ca-tools clone.

For each array (N rows, k = t + 2 columns, q symbols) the program
  - verifies the covering property independently (every t-set, every tuple),
  - computes directly, by enumerating words and column sets:
      |B_i| (link 1), sum |B_i|, P = sum_{i<j} |B_i & B_j|, |union B_i| (links 2, 3),
      I_ij versus the distance formula (link 4),
      a_ij versus binom(k - d, t) (link 5),
      a_ij >= c * I_ij for every pair (link 6),
      A >= c*P >= c*(bN - q^k) (link 8),
      A = sum_T sum_u binom(m_Tu, 2) (link 9),
      sum_u binom(m_Tu, 2) <= x(x+1)/2 for each T (link 10),
      A <= binom(k, t) x(x+1)/2 (link 11) and the final inequality (S).
Exact integer / Fraction arithmetic. Prints PASS/FAIL per link.

Usage: python3 -I glied_kontrolle.py /path/to/ca-tools [--negative]
--negative corrupts each array (last row removed) and must report a covering FAIL.
"""
import sys
from fractions import Fraction
from itertools import combinations, product
from math import comb

# (file under table/arrays, t, q, columns to keep or None, note)
ARRAYS = [
    ("CA_5_2_4_2.txt", 2, 2, None, "optimal, CAN(2,4,2)=5"),
    ("CA_10_3_5_2_fa048d2c.txt", 3, 2, None, "optimal, CAN(3,5,2)=10"),
    ("CA_21_4_6_2_2c6505cd.txt", 4, 2, None, "optimal, CAN(4,6,2)=21"),
    ("CA_341_8_10_2.txt", 8, 2, None, "optimal, CAN(8,10,2)=341"),
    ("CA_33_3_6_3.txt", 3, 3, [0, 1, 2, 3, 4], "first 5 of 6 columns; optimal, CAN(3,5,3)=33"),
    ("CA_340_4_6_4.txt", 4, 4, None, "target cell, best known, not known optimal"),
]


def load(path, keep):
    rows = []
    with open(path) as f:
        for line in f:
            if line.strip():
                r = tuple(int(v) for v in line.split())
                rows.append(tuple(r[c] for c in keep) if keep else r)
    return rows


def ball(r, q):
    out = {r}
    for p in range(len(r)):
        for v in range(q):
            if v != r[p]:
                out.add(r[:p] + (v,) + r[p + 1:])
    return out


def check(rows, t, q, report):
    k = t + 2
    N = len(rows)
    assert all(len(r) == k for r in rows), "column count"
    b = 1 + k * (q - 1)
    C = comb(k, t)
    c = min(Fraction(1, 2), Fraction(t + 1, q), Fraction(C, b))
    x = N - q ** t
    tsets = list(combinations(range(k), t))
    res = {}

    # covering property and multiplicities m_Tu
    covered = True
    sum_T = 0
    link10 = True
    for T in tsets:
        m = {}
        for r in rows:
            u = tuple(r[p] for p in T)
            m[u] = m.get(u, 0) + 1
        if len(m) != q ** t:
            covered = False
        s = sum(comb(v, 2) for v in m.values())
        sum_T += s
        if x < 0 or s > Fraction(x * (x + 1), 2):
            link10 = False
    res["CA property (0.1)"] = covered
    res["N >= q^t (10)"] = x >= 0

    balls = [ball(r, q) for r in rows]
    res["|B_i| = b (1)"] = all(len(B) == b for B in balls)
    S1 = sum(len(B) for B in balls)
    union = set().union(*balls)
    P = 0
    A = 0
    l4 = l5 = l6 = True
    Iform = {0: b, 1: q, 2: 2}
    for i, j in combinations(range(N), 2):
        I = len(balls[i] & balls[j])
        d = sum(1 for p in range(k) if rows[i][p] != rows[j][p])
        a = sum(1 for T in tsets if all(rows[i][p] == rows[j][p] for p in T))
        P += I
        A += a
        if I != Iform.get(d, 0):
            l4 = False
        if a != comb(k - d, t):
            l5 = False
        if a < c * I:
            l6 = False
    res["Bonferroni S1-P <= |union| <= q^k (2)"] = S1 - P <= len(union) <= q ** k
    res["P >= bN - q^k (3)"] = P >= b * N - q ** k
    res["I_ij by distance (4)"] = l4
    res["a_ij = C(k-d,t) (5)"] = l5
    res["a_ij >= c I_ij (6)"] = l6
    res["A >= cP >= c(bN-q^k) (8)"] = A >= c * P >= c * (b * N - q ** k)
    res["A = sum_T sum_u C(m,2) (9)"] = A == sum_T
    res["per T: sum C(m,2) <= x(x+1)/2 (10)"] = link10
    res["A <= C x(x+1)/2 (11)"] = x >= 0 and A <= Fraction(C * x * (x + 1), 2)
    res["final (S) (12)"] = x >= 0 and c * (b * N - q ** k) <= Fraction(C * x * (x + 1), 2)
    report(f"  N={N} t={t} k={k} q={q} b={b} C={C} c={c} x={x}")
    report(f"  sum|B_i|={S1} P={P} |union|={len(union)} q^k={q**k} bN-q^k={b*N-q**k}")
    report(f"  A={A} c*P={c*P} C*x(x+1)/2={Fraction(C*x*(x+1),2)}")
    return res


def main():
    root = sys.argv[1]
    negative = "--negative" in sys.argv[2:]
    fails = 0
    for name, t, q, keep, note in ARRAYS:
        rows = load(f"{root}/table/arrays/{name}", keep)
        if negative:
            rows = rows[:-1]
        print(f"== {name} ({note}){' NEGATIVE: last row removed' if negative else ''}")
        res = check(rows, t, q, print)
        for key, ok in res.items():
            print(f"  {'PASS' if ok else 'FAIL'}  {key}")
            fails += not ok
    print(f"FAILURES: {fails}")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
