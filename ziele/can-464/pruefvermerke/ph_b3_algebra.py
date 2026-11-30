#!/usr/bin/env python3
"""Symbolic checks for links 3, 6, 7, 9 and the numbers of link 10 of claim B3.

Every check prints OK/FAIL. A negative control (deliberately wrong formula)
must print 'NEG-CONTROL detected'.
"""
import sympy as sp

q, d, e, P1, P2, P3, P4, Q2, Q3, x = sp.symbols('q d e P1 P2 P3 P4 Q2 Q3 x')
fails = 0


def check(name, cond):
    global fails
    print(('OK   ' if cond else 'FAIL ') + name)
    if not cond:
        fails += 1


def C2(a):
    return a * (a - 1) / 2


def binom(a, b):
    # polynomial binomial in a for fixed integer b
    r = sp.Integer(1)
    for i in range(b):
        r *= (a - i)
    return r / sp.factorial(b)


s = q - 1
n = q + 1
m = (q - 1) / 2

# ---- Link 3 -------------------------------------------------------------
lhs3 = (d - m) * (d - m - 1) / (m * (m + 1))
rhs3 = 1 - 4 / (q + 1) * d + 8 / (q**2 - 1) * C2(d)
check('L3 identity (I.6) right form', sp.simplify(lhs3 - rhs3) == 0)
check('L3 Rechenweg 2C(d,2)-2md+m(m+1)',
      sp.expand((d - m) * (d - m - 1) - (2 * C2(d) - 2 * m * d + m * (m + 1))) == 0)
check('L3 m(m+1)=(q^2-1)/4', sp.simplify(m * (m + 1) - (q**2 - 1) / 4) == 0)
# numeric: [d=0] <= poly for all integer d in 0..200, odd q 3..31
ok = True
for qq in range(3, 33, 2):
    for dd in range(0, 201):
        v = rhs3.subs({q: qq, d: dd})
        if v < (1 if dd == 0 else 0) or (dd == 0 and v != 1):
            ok = False
check('L3 [d=0] <= poly, odd q 3..31, d 0..200', ok)
# negative control: for even q the polynomial must go negative somewhere
neg = any(rhs3.subs({q: qq, d: dd}) < 0 for qq in (4, 6, 8) for dd in range(0, 20))
print('NEG-CONTROL detected' if neg else 'NEG-CONTROL MISSED', '(even q gives negative value)')

# ---- Link 4 values used below -------------------------------------------
B1B1 = {1: q, 2: 2}
B1S2 = {1: q * (q - 1), 2: 2 * q - 3, 3: 3}
S2S2 = {1: q * (q - 1) * (q - 2), 2: 3 * q**2 - 8 * q + 6, 3: 6 * (q - 2), 4: 6}
check('L4 |B1| = 1+n s = q^2', sp.expand(1 + n * s - q**2) == 0)
check('L4 |S2| = C(n,2) s^2', sp.expand(binom(n, 2) * s**2 - q * (q + 1) / 2 * s**2) == 0)
check('L4 Rechenweg (q-2)^2+2(q-1)^2 = 3q^2-8q+6',
      sp.expand((q - 2)**2 + 2 * (n - 2) * s - (3 * q**2 - 8 * q + 6)) == 0)

# ---- Link 5 -------------------------------------------------------------
M = q**(q - 2) + e
V_ub = q**q * s - q**2 * e + B1B1[1] * P1 + B1B1[2] * P2
check('L5 q^n - q^2 M = q^q s - q^2 e', sp.simplify(q**n - q**2 * M - (q**q * s - q**2 * e)) == 0)
Sd_lb = q * (q + 1) / 2 * s**2 * M - 2 * B1S2[1] * P1 - 2 * B1S2[2] * P2 - 2 * B1S2[3] * P3
SC_ub = S2S2[1] * P1 + S2S2[2] * P2 + S2S2[3] * P3 + S2S2[4] * P4
check('L5 (I.9) coefficients 2q(q-1), 2(2q-3), 6',
      sp.expand(Sd_lb - (q * (q + 1) / 2 * s**2 * M - 2 * q * (q - 1) * P1 - 2 * (2 * q - 3) * P2 - 6 * P3)) == 0)

# ---- Link 6 -------------------------------------------------------------
# multiplicities C(n-delta, n-3) and C(n-delta, n-4) for numeric q
ok = True
from math import comb
for qq in range(3, 40, 2):
    nn = qq + 1
    exp_B = {1: comb(qq, 2), 2: qq - 1, 3: 1, 4: 0}
    exp_A = {1: comb(qq, 3), 2: comb(qq - 1, 2), 3: qq - 2, 4: 1}
    for dl in range(1, 5):
        if comb(nn - dl, nn - 3) != exp_B[dl] or comb(nn - dl, nn - 4) != exp_A[dl]:
            ok = False
    for dl in range(5, nn + 1):
        if comb(nn - dl, nn - 4) != 0:
            ok = False
    if comb(nn, nn - 3) != comb(qq + 1, 3) or comb(nn, nn - 4) != comb(qq + 1, 4):
        ok = False
check('L6 multiplicities and set counts, odd q 3..39', ok)
check('L6 C(q+r,2)=C(q,2)+q r+C(r,2)',
      sp.expand(C2(q + x) - (C2(q) + q * x + C2(x))) == 0)
check('L6 C(1+z,2)=z+C(z,2)', sp.expand(C2(1 + x) - (x + C2(x))) == 0)

# ---- Link 7 -------------------------------------------------------------
I12_rhs = binom(q + 1, 4) * (q**(q - 3) * binom(q, 2) + q * e) + Q2
P4_expr = I12_rhs - binom(q, 3) * P1 - binom(q - 1, 2) * P2 - (q - 2) * P3
bound = V_ub - 4 / (q + 1) * Sd_lb + 8 / (q**2 - 1) * SC_ub.subs(P4, P4_expr)
I14 = (-q * (q + 2) * e + 48 / (q**2 - 1) * Q2 + q * (9 * q - 7) / (q + 1) * P1
       + (18 * q**2 - 32 * q + 22) / (q**2 - 1) * P2 + 24 / (q + 1) * P3)
diff = sp.simplify(sp.powsimp(sp.expand(bound - I14), force=True))
check('L7 (I.14) equals substituted bound (symbolic)', diff == 0)
# numeric confirmation for concrete q (avoids symbolic q**q issues)
ok = True
for qq in (3, 5, 7, 9, 11, 13):
    dd = sp.expand((bound - I14).subs(q, qq))
    if dd != 0:
        ok = False
        print('   residual q=%d:' % qq, dd)
check('L7 (I.14) numeric q=3..13 odd', ok)
coef14 = [q * (9 * q - 7) / (q + 1), (18 * q**2 - 32 * q + 22) / (q**2 - 1), 24 / (q + 1)]
coef11 = [binom(q, 2), q - 1, 1]
diffs = [sp.simplify(24 / (q + 1) * c11 - c14) for c11, c14 in zip(coef11, coef14)]
check('L7 differences (3q^2-5q)/(q+1), 2(3q^2-8q+1)/(q^2-1), 0',
      sp.simplify(diffs[0] - (3 * q**2 - 5 * q) / (q + 1)) == 0 and
      sp.simplify(diffs[1] - 2 * (3 * q**2 - 8 * q + 1) / (q**2 - 1)) == 0 and diffs[2] == 0)
check('L7 differences >= 0 for odd q 3..99',
      all(dd.subs(q, qq) >= 0 for qq in range(3, 100, 2) for dd in diffs))
check('L7 24/(q+1) C(q+1,3) = 4q(q-1)', sp.simplify(24 / (q + 1) * binom(q + 1, 3) - 4 * q * (q - 1)) == 0)
check('L7 48/(q^2-1) C(q+1,4) = 2q(q-2)', sp.simplify(48 / (q**2 - 1) * binom(q + 1, 4) - 2 * q * (q - 2)) == 0)
F = 3 * q * (q - 2) * e + 2 * q * (3 * q - 4) * C2(e)
after = (-q * (q + 2) * e + 24 / (q + 1) * (binom(q + 1, 3) * e + binom(q + 1, 3) * C2(e))
         + 48 / (q**2 - 1) * binom(q + 1, 4) * C2(e))
check('L7 final bound equals F(e)', sp.simplify(after - F) == 0)
check('L7 F(e) = q(3q-4)e^2 - 2qe', sp.expand(F - (q * (3 * q - 4) * e**2 - 2 * q * e)) == 0)
check('L7 F(e+1)-F(e) formula', sp.expand(F.subs(e, e + 1) - F - (3 * q * (q - 2) + 2 * q * (3 * q - 4) * e)) == 0)
# negative control: a wrong coefficient in (I.14) must leave a residual
wrong = I14 + 1 / (q + 1) * P2
neg = sp.expand((bound - wrong).subs(q, 5)) != 0
print('NEG-CONTROL detected' if neg else 'NEG-CONTROL MISSED', '(wrong P2 coefficient in I.14)')

# ---- Link 9 -------------------------------------------------------------
g = F + e
check('L9 F(e)+e = q(3q-4)e^2-(2q-1)e', sp.expand(g - (q * (3 * q - 4) * e**2 - (2 * q - 1) * e)) == 0)
check('L9 g(e+1)-g(e) = q(3q-4)(2e+1)-(2q-1)',
      sp.expand(g.subs(e, e + 1) - g - (q * (3 * q - 4) * (2 * e + 1) - (2 * q - 1))) == 0)
check('L9 N-M = q^(q-2)(q-1)+x-e',
      sp.simplify(q**(q - 1) + x - q**(q - 2) - e - (q**(q - 2) * (q - 1) + x - e)) == 0)

# ---- Link 10 ------------------------------------------------------------
table = {3: (5, 15, 5, 6, (1, 5), (2, 10), 2, 11),
         5: (14, 55, 9, 500, (14, 398), (15, 678), 15, 640),
         7: (27, 119, 13, 100842, (202, 98386), (203, 105183), 203, 117852)}
ok = True
for qq, row in table.items():
    nn = qq + 1
    a, b, c = comb(nn, 2) - 1, qq * (3 * qq - 4), 2 * qq - 1
    rhs = qq**(qq - 2) * (qq - 1)
    L = lambda xx: a * xx + b * (xx // qq)**2 - c * (xx // qq)
    x0 = 0
    while L(x0) < rhs:
        x0 += 1
    mono = all(L(xx + 1) > L(xx) for xx in range(0, 5 * x0 + 50))
    got = (a, b, c, rhs, (x0 - 1, L(x0 - 1)), (x0, L(x0)), x0, qq**(qq - 1) + x0)
    print('   q=%d computed %s' % (qq, got))
    if got != row or not mono:
        ok = False
check('L10 table reproduced, L strictly increasing on tested range', ok)

print('TOTAL FAILS:', fails)
