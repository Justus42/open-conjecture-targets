#!/usr/bin/env python3
"""Program 1: positive control of the final formula of claim B1 (can-464, round 2).

Bound: for t >= 1, q >= 2, k = t + 2, b = 1 + k(q-1), C = binom(t+2, 2),
c = min(1/2, (t+1)/q, C/b): every CA(N; t, t+2, q) has N = q^t + x, x >= 0, with
    c * (b*N - q^k) <= C * x(x+1)/2.
The program returns L(t, q) = q^t + (least x >= 0 satisfying this) and compares it
with known values: it must never exceed the true value (or a known upper bound).

Exact rational arithmetic only. Reads ca-tools tables read-only from a local clone.

Usage: python3 -I p1_schlussformel.py /path/to/ca-tools [--negative]
"""
import csv
import sys
from fractions import Fraction
from math import comb


NEGATIVE = False  # --negative: deliberately wrong constant c = 1 (must produce FAIL)


def bound(t, q):
    k = t + 2
    b = 1 + k * (q - 1)
    C = comb(k, 2)
    c = min(Fraction(1, 2), Fraction(t + 1, q), Fraction(C, b))
    if NEGATIVE:
        c = Fraction(1)
    x = 0
    while c * (b * (q ** t + x) - q ** k) > Fraction(C * x * (x + 1), 2):
        x += 1
    return q ** t + x, c


# Known values from the literature (independent of ca-tools), with sources.
LITERATURE = {
    (2, 2): (5, "Katona; Kleitman-Spencer 1973"),
    (3, 2): (10, "Sloane 1993 / Johnson-Entringer 1989"),
    (2, 3): (9, "OA(9; 2, 4, 3) exists, trivially >= 9"),
    (3, 3): (33, "ca-tools seed (SBA balca CAK(32;3,3)=4; CCK 1999)"),
}
for n in range(4, 41):  # Johnson-Entringer 1989: CAN(n-2, n, 2) = floor(2^n / 3)
    LITERATURE.setdefault((n - 2, 2), (2 ** n // 3, "Johnson-Entringer 1989"))


def ca_tools_cells(root):
    upper, lower = {}, {}
    with open(f"{root}/table/ca_frame.csv") as f:
        for r in csv.DictReader(f):
            t, v, k, N = int(r["t"]), int(r["v"]), int(r["k"]), int(r["N"])
            if k >= t + 2:
                key = (t, v)
                upper[key] = min(upper.get(key, N), N)
    with open(f"{root}/table/lower_bounds.csv") as f:
        for r in csv.DictReader(f):
            t, v, kmin = int(r["t"]), int(r["v"]), int(r["k_min"])
            if kmin <= t + 2:  # CAN is non-decreasing in k
                key = (t, v)
                lower[key] = max(lower.get(key, 0), int(r["bound"]))
    with open(f"{root}/table/lower_bound_seeds.csv") as f:
        for r in csv.DictReader(f):
            t, v, k = int(r["t"]), int(r["v"]), int(r["k"])
            if k <= t + 2:
                key = (t, v)
                lower[key] = max(lower.get(key, 0), int(r["bound"]))
    return upper, lower


def main():
    global NEGATIVE
    root = sys.argv[1]
    NEGATIVE = "--negative" in sys.argv[2:]
    if NEGATIVE:
        print("NEGATIVE CONTROL: c replaced by 1")
    upper, lower = ca_tools_cells(root)
    fails = 0
    print("== A: literature values")
    print("t k q  true  L(t,q)  c     status")
    for (t, q), (val, src) in sorted(LITERATURE.items(), key=lambda z: (z[0][1], z[0][0])):
        L, c = bound(t, q)
        ok = L <= val
        fails += not ok
        tag = "EXACT" if L == val else ("ok" if ok else "FAIL")
        print(f"{t} {t+2} {q}  {val}  {L}  {c}  {tag}  [{src}]")
    print("== B: all ca-tools cells (t, t+2, q) with an upper bound")
    print("t k q  lb_catools  ub_catools  exact  L(t,q)  c  status  L-q^t")
    n = n_exact = n_hit = 0
    for (t, q) in sorted(upper, key=lambda z: (z[1], z[0])):
        U, lb = upper[(t, q)], lower.get((t, q), 0)
        L, c = bound(t, q)
        exact = lb == U
        ok = L <= U and (not exact or L <= lb)
        fails += not ok
        n += 1
        n_exact += exact
        n_hit += exact and L == U
        if t >= q or not ok:
            tag = "FAIL" if not ok else ("EXACT" if exact and L == U else "ok")
            print(f"{t} {t+2} {q}  {lb}  {U}  {exact}  {L}  {c}  {tag}  {L - q**t}")
    print(f"cells checked: {n}, exact in ca-tools: {n_exact}, bound equals exact value: {n_hit}")
    print("(rows printed only for t >= q or on failure)")
    for t, q in [(4, 4), (5, 5)]:
        print(f"target cell ({t},{t+2},{q}): L = {bound(t, q)[0]}")
    print(f"FAILURES: {fails}")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
