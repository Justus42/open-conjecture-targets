#!/usr/bin/env python3
"""Split the (2-face) violations of the exhaustive multiset run by whether the
array has repeated rows. Usage: python3 -I p1_dupsplit.py (run from this folder)."""
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p1_astra as P

bad = {"m1": [0, 0], "m2": [0, 0]}
tot = [0, 0]
for t, q, Ns in [(1, 2, [2, 3, 4, 5, 6]), (2, 2, [5, 6, 7, 8]), (3, 2, [10, 11])]:
    for N in Ns:
        for a in P.enumerate_cas(t, t + 2, q, N, True):
            dup = len(set(a)) < len(a)
            tot[dup] += 1
            H = P.holes(a, q)
            base = q ** (t + 2) - (1 + (t + 2) * (q - 1)) * N
            for lab, d in (("m1", False), ("m2", True)):
                if H > base + P.face_sum(a, q, d):
                    bad[lab][dup] += 1
print("arrays [distinct rows, with repeated rows]:", tot)
print("(2-face) violations [distinct rows, with repeated rows]:", bad)
