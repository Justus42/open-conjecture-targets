"""Orthogonal arrays of index 1 from codes over prime fields / GF(4)."""
import numpy as np
from itertools import product

def rs_oa_prime(q, k=3):
    """Doubly-extended RS code [q+1, k] over GF(q), q prime: columns (1,a,..,a^{k-1}) for a in GF(q) and (0,..,0,1)."""
    cols = [[pow(a, i, q) if not (a == 0 and i == 0) else 1 for i in range(k)] for a in range(q)]
    cols.append([0] * (k - 1) + [1])
    G = np.array(cols, dtype=np.int64).T          # k x (q+1)
    rows = [(np.array(c) @ G) % q for c in product(range(q), repeat=k)]
    return np.array(rows, dtype=np.int8)

# GF(4) = {0,1,w,w^2} coded as 0,1,2,3; addition = XOR on 2-bit repr, multiplication table:
GF4_MUL = [[0, 0, 0, 0], [0, 1, 2, 3], [0, 2, 3, 1], [0, 3, 1, 2]]

def hyperoval_oa64():
    """[6,3,4]_4 hyperoval code: columns (1,a,a^2) for a in GF(4), (0,0,1), (0,1,0). OA(64;3,6,4) by row space."""
    cols = [(1, a, GF4_MUL[a][a]) for a in range(4)] + [(0, 0, 1), (0, 1, 0)]
    rows = []
    for c in product(range(4), repeat=3):
        w = []
        for col in cols:
            acc = 0
            for ci, gi in zip(c, col):
                acc ^= GF4_MUL[ci][gi]
            w.append(acc)
        rows.append(w)
    return np.array(rows, dtype=np.int8)
