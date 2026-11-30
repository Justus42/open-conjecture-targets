"""Symbolic check of the elimination step of claim B3 (link 3b): (I.7)+(I.8..I.10), eliminate P4 by (I.12),
compare with (I.14); then the domination by (24/(q+1))*(I.11) and the final F(e)."""
import sympy as sp
q, e, P1, P2, P3, P4, Q2, Q3 = sp.symbols('q e P1 P2 P3 P4 Q2 Q3')
s = q - 1
M = q**(q - 2) + e
V = q**q * s - q**2 * e + q * P1 + 2 * P2                                  # (I.8)
S1 = q*(q+1)/2 * s**2 * M - 2*q*(q-1)*P1 - 2*(2*q-3)*P2 - 6*P3           # (I.9)
S2 = q*(q-1)*(q-2)*P1 + (3*q**2-8*q+6)*P2 + 6*(q-2)*P3 + 6*P4            # (I.10)
# check |V| bound uses q^n - q^2 M with n=q+1
assert sp.simplify(q**(q+1) - q**2*M - (q**q*s - q**2*e)) == 0
rhs7 = V - sp.Rational(4)/(q+1)*S1 + 8/(q**2-1)*S2                       # (I.7) with bounds inserted
P4sol = sp.binomial(q+1, 4)*(q**(q-3)*sp.binomial(q, 2) + q*e) + Q2 \
        - sp.binomial(q, 3)*P1 - sp.binomial(q-1, 2)*P2 - (q-2)*P3        # (I.12) solved for P4
r = sp.expand_func(rhs7.subs(P4, P4sol))
I14 = -q*(q+2)*e + 48/(q**2-1)*Q2 + q*(9*q-7)/(q+1)*P1 \
      + (18*q**2-32*q+22)/(q**2-1)*P2 + 24/(q+1)*P3
diff = sp.simplify(sp.expand(sp.expand_func(r - I14)))
print('(I.14) residual:', diff)
for qq in (3, 5, 7, 9, 11):
    print('  q=%d residual numeric:' % qq, sp.simplify(diff.subs(q, qq)))
# domination: coefficients of (I.14) vs (24/(q+1)) * coefficients of (I.11)
c = 24/(q+1)
gaps = [sp.factor(c*sp.binomial(q, 2) - q*(9*q-7)/(q+1)),
        sp.factor(c*(q-1) - (18*q**2-32*q+22)/(q**2-1)),
        sp.factor(c*1 - 24/(q+1))]
print('domination gaps P1,P2,P3:', gaps)
for qq in range(3, 40, 2):
    assert all(g.subs(q, qq) >= 0 for g in gaps)
print('  gaps >= 0 for odd q in 3..39')
F = -q*(q+2)*e + c*(sp.binomial(q+1, 3)*e + sp.binomial(q+1, 3)*e*(e-1)/2) + 48/(q**2-1)*sp.binomial(q+1, 4)*e*(e-1)/2
Fclaim = q*(3*q-4)*e**2 - 2*q*e
print('F(e) residual:', sp.simplify(sp.expand_func(F - Fclaim)))
print('F(e) = 3q(q-2)e + 2q(3q-4)C(e,2) residual:',
      sp.simplify(Fclaim - (3*q*(q-2)*e + 2*q*(3*q-4)*e*(e-1)/2)))
# polynomial (I.6)
d = sp.symbols('d')
m = (q-1)/2
print('(I.6) expansion residual:', sp.simplify((d-m)*(d-m-1)/(m*(m+1)) - (1 - 4/(q+1)*d + 8/(q**2-1)*d*(d-1)/2)))
