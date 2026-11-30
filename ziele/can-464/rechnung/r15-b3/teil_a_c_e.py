"""Rechnertest B3, parts (a), (c), (e) and link 4 (sphere table). Run: python3 -I teil_a_c_e.py"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from math import comb
from fractions import Fraction as Fr
import numpy as np
from b3lib import link_data, sphere_table, sphere_table_claim, strength_ok
from rs_oa import rs_oa_prime, hyperoval_oa64

print('== (a) arithmetic of (B3)')
def L(q, x):
    n = q + 1; y = x // q
    return (comb(n, 2) - 1) * x + q * (3 * q - 4) * y * y - (2 * q - 1) * y
for q in (3, 5, 7):
    rs = q ** (q - 2) * (q - 1)
    x = 0
    while L(q, x) < rs:
        assert L(q, x + 1) > L(q, x)
        x += 1
    print(f'  q={q}: RHS={rs}, x0={x}, L(x0-1)={L(q,x-1)}, L(x0)={L(q,x)}, bound q^t+x0={q**(q-1)+x}')
# strict monotonicity on a long range
for q in (3, 5, 7, 9):
    assert all(L(q, x + 1) > L(q, x) for x in range(0, 20000))
print('  L strictly increasing on 0..20000 for q=3,5,7,9')

print('== Link 4: sphere sizes and intersections by enumeration')
for q in (3, 4, 5, 7):
    tab, b1, s2 = sphere_table(q)
    ok = b1 == q * q and s2 == comb(q + 1, 2) * (q - 1) ** 2
    ok &= all(tab[d] == sphere_table_claim(q, d) for d in tab)
    print(f'  q={q}: |B1|={b1}, |S2|={s2}, table matches claim: {ok}')
    if not ok:
        print('   ', tab)

print('== (c) q=5, e=0: real OA(125;3,6,5) (doubly-extended RS [6,3,4]_5) as the cut')
U = rs_oa_prime(5)
assert strength_ok(U, 5, 3) and len(np.unique(U, axis=0)) == 125
chk, d = link_data(U, 5)
print('  data:', {k: (str(v) if isinstance(v, Fr) else v) for k, v in d.items()})
print('  links:', chk)
print('  exactness at e=0: V==b8', d['V'] == d['b8'], ' S1==b9', d['S1'] == d['b9'], ' S2==b10', d['S2'] == d['b10'],
      ' P4==C(6,4)*25*10', d['P'][4] == comb(6, 4) * 25 * 10)

print('== (e) negative control: q=4 (even), m=(q-1)/2=3/2 not integral; OA(64;3,6,4), every cut (column c, symbol a)')
A = hyperoval_oa64()
assert strength_ok(A, 4, 3)
q = 4; n = q + 1
fails = {}
for c in range(6):
    for a in range(4):
        rows = A[A[:, c] == a]
        U = np.delete(rows, c, axis=1)
        M = len(U)
        N = len(A); x = N - q ** (q - 1)
        H2chk, dd = link_data(U, q)
        # link 2 (I.4) on the full array
        i4 = (N - M - dd['H2']) <= comb(n, 2) * x
        H2chk['I4'] = i4
        bad = tuple(k for k, v in H2chk.items() if not v)
        fails.setdefault(bad, []).append((c, a, dd['H2'], dd['d2_values'], dd['pointwise_bad'], str(dd['rhs7']), dd['F']))
for bad, lst in fails.items():
    print(f'  failing links {bad}: {len(lst)} cuts; example (c,a,H2,d2-values,pointwise-bad d,rhs(I.7),F(e)) = {lst[0]}')
print('  same OA with integral shift m=2 (no claim of B3, only to show I.6/I.7 then hold):')
rows = A[A[:, 0] == 0]; U = np.delete(rows, 0, axis=1)
chk2, d2 = link_data(U, 4, m=Fr(2))
print('   I6', chk2['I6_pointwise'], ' I7', chk2['I7'], ' rhs(I.7)=', d2['rhs7'], ' H2=', d2['H2'])
