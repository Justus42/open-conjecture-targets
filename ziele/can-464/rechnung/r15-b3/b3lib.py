"""Link-by-link checker for claim B3 (behauptungen/b3-radius2-q-ungerade.md).
All arithmetic exact (fractions.Fraction / int)."""
from fractions import Fraction as Fr
from itertools import combinations, product
from math import comb
import numpy as np


def all_words(q, n):
    return np.array(list(product(range(q), repeat=n)), dtype=np.int8)


def dist_matrix(A, B):
    return (A[:, None, :] != B[None, :, :]).sum(axis=2)


def strength_ok(U, q, v):
    """U: array of distinct words; every v-set of columns shows all q^v tuples."""
    n = U.shape[1]
    for T in combinations(range(n), v):
        if len({tuple(r) for r in U[:, T]}) != q ** v:
            return False
    return True


def link_data(U, q, m=None, W=None):
    """Compute every quantity of links 3..7 for a set U (distinct rows) in Q^n, n=q+1, and test each link.
    m: polynomial shift; default (q-1)/2 as in the claim (Fraction if q even)."""
    n = q + 1
    s = q - 1
    if m is None:
        m = Fr(q - 1, 2)
    U = np.unique(U, axis=0)
    M = len(U)
    e = M - q ** (n - 3)
    if W is None:
        W = all_words(q, n)
    D = dist_matrix(W, U)                       # |Q^n| x M
    mind = D.min(axis=1)
    inV = mind >= 2
    d2 = (D == 2).sum(axis=1)
    H2 = int(((mind >= 3)).sum())
    Vsize = int(inV.sum())
    S1 = int(d2[inV].sum())
    S2 = int((d2[inV] * (d2[inV] - 1) // 2).sum())
    DU = dist_matrix(U, U)
    iu = np.triu_indices(M, 1)
    pd = DU[iu]
    P = {d: int((pd == d).sum()) for d in range(1, n + 1)}
    # Q3, Q2
    def overflow_sum(cols, base):
        tot = 0
        cnt = {}
        for r in U[:, cols]:
            cnt[tuple(r)] = cnt.get(tuple(r), 0) + 1
        assert len(cnt) == q ** len(cols)
        for v in cnt.values():
            tot += comb(v - base, 2)
            assert v >= base
        return tot
    Q3 = sum(overflow_sum(list(B), 1) for B in combinations(range(n), n - 3))
    Q2 = sum(overflow_sum(list(A), q) for A in combinations(range(n), n - 4))
    c1 = Fr(2) / (m + 1)
    c2 = Fr(2) / (m * (m + 1))
    # pointwise (I.6) over the d-values that occur in V
    occurring = sorted(set(int(v) for v in d2[inV]))
    pointwise_bad = [d for d in occurring if (Fr(1 if d == 0 else 0) > 1 - c1 * d + c2 * comb(d, 2))]
    rhs7 = Vsize - c1 * S1 + c2 * S2
    b8 = q ** q * s - q ** 2 * e + q * P[1] + 2 * P[2]
    b9 = Fr(q * (q + 1), 2) * s ** 2 * (q ** (q - 2) + e) - 2 * q * (q - 1) * P[1] - 2 * (2 * q - 3) * P[2] - 6 * P[3]
    b10 = q * (q - 1) * (q - 2) * P[1] + (3 * q * q - 8 * q + 6) * P[2] + 6 * (q - 2) * P[3] + 6 * P[4]
    l11 = comb(q, 2) * P[1] + (q - 1) * P[2] + P[3]
    r11 = comb(q + 1, 3) * e + Q3
    l12 = comb(q, 3) * P[1] + comb(q - 1, 2) * P[2] + (q - 2) * P[3] + P[4]
    r12 = comb(q + 1, 4) * (q ** (q - 3) * comb(q, 2) + q * e) + Q2
    i14 = (-q * (q + 2) * e + Fr(48, q * q - 1) * Q2 + Fr(q * (9 * q - 7), q + 1) * P[1]
           + Fr(18 * q * q - 32 * q + 22, q * q - 1) * P[2] + Fr(24, q + 1) * P[3])
    F = q * (3 * q - 4) * e * e - 2 * q * e
    checks = {
        'I6_pointwise': not pointwise_bad,
        'I7': H2 <= rhs7,
        'I8': Vsize <= b8,
        'I9': S1 >= b9,
        'I10': S2 <= b10,
        'I11_eq': l11 == r11,
        'I11_Q3': Q3 <= comb(q + 1, 3) * comb(e, 2),
        'I12_eq': l12 == r12,
        'I12_Q2': Q2 <= comb(q + 1, 4) * comb(e, 2),
        'I14': H2 <= i14,
        'I13_F': H2 <= F,
    }
    data = dict(M=M, e=e, H2=H2, V=Vsize, S1=S1, S2=S2, P=P, Q3=Q3, Q2=Q2, rhs7=rhs7, b8=b8, b9=b9,
                b10=b10, i14=i14, F=F, d2_values=occurring, pointwise_bad=pointwise_bad)
    return checks, data


def sphere_table(q):
    """Glied 4 by direct enumeration in Q^(q+1): returns {delta: (B1nB1, B1nS2, S2nS2)}."""
    n = q + 1
    W = all_words(q, n)
    u = np.zeros(n, dtype=np.int8)
    du = (W != u).sum(axis=1)
    out = {}
    for d in range(1, n + 1):
        v = np.zeros(n, dtype=np.int8)
        v[:d] = 1
        dv = (W != v).sum(axis=1)
        out[d] = (int(((du <= 1) & (dv <= 1)).sum()), int(((du <= 1) & (dv == 2)).sum()),
                  int(((du == 2) & (dv == 2)).sum()))
    return out, int((du <= 1).sum()), int((du == 2).sum())


def sphere_table_claim(q, d):
    t = {1: (q, q * (q - 1), q * (q - 1) * (q - 2)), 2: (2, 2 * q - 3, 3 * q * q - 8 * q + 6),
         3: (0, 3, 6 * (q - 2)), 4: (0, 0, 6)}
    return t.get(d, (0, 0, 0))
