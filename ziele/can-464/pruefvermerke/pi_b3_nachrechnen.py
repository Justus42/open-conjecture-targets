from math import comb
def L(q,x):
    y=x//q  # floor for q>0
    return (comb(q+1,2)-1)*x + q*(3*q-4)*y*y - (2*q-1)*y
def rhs(q): return q**(q-2)*(q-1)
for q in (3,5,7):
    r=rhs(q); x0=next(x for x in range(10**6) if L(q,x)>=r)
    print(q, comb(q+1,2)-1, q*(3*q-4), 2*q-1, r, (x0-1,L(q,x0-1)), (x0,L(q,x0)), x0, q**(q-1)+x0)
# Monotonie stichprobenhaft
for q in range(3,40,2):
    assert all(L(q,x+1)>L(q,x) for x in range(0,5000)), q
print("streng steigend fuer q=3..39 ungerade, x=0..5000")
# Negativkontrolle: nicht-monotone Funktion wird erkannt
f=lambda x: -x
print("Negativkontrolle schlaegt an:", not all(f(x+1)>f(x) for x in range(5)))
# floor vs Abschneiden fuer x>=0 identisch
print(all(x//q==int(x/q) for q in range(1,30) for x in range(0,2000)))
