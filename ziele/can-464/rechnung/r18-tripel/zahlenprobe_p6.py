"""Round 18, task 5: recompute only the input numbers of point 6, paragraph "quartaer", of the
Sol draft against B2 (behauptungen/b2-symbolschnitt-t-t2-q.md).  No assessment of the argument.
Cell (4,6,4), N = 278 and 279."""
from itertools import combinations_with_replacement

t, q = 4, 4
k, n, s = t + 2, t + 1, q - 1
J = n * (n - 1) // 2
Dq = q ** (t - 1) * s * (n - q)                      # D / q
P = lambda u: (u % s) * (s - u % s)
G = lambda u: (q * J - n * s) * u - J * P(u)
print(f'n={n} s={s} J={J} D/q={Dq}')
for N in (278, 279):
    x = N - q ** t
    y = x // q
    Mmax = N // q
    ok = {e: t * x + G(e) >= Dq for e in range(0, y + 1)}
    print(f'N={N}: x={x}, y=floor(x/q)={y}, rarest cut M <= floor(N/q) = {Mmax} = q^(t-1)+{Mmax - q**(t-1)}')
    print('   Glied 11 (tx + G(e) >= D/q) per e:', {e: (t * x + G(e), ok[e]) for e in ok})
    e = max(ok)
    M = q ** (t - 1) + e
    Hmin = N - M - n * x
    base = q ** n - (1 + n * s) * M
    print(f'   e = {e}, M = {M};  (S): H >= N - M - n x = {Hmin};  B2(4) Grundterm q^n - (1+ns)M = {base}')
# per orientation: sum_F [(a-1)(b-1) + z] <= e + max over partitions of e of sum min(z,s)^2
e = 5
parts = []
for r in range(1, e + 1):
    for p in combinations_with_replacement(range(1, e + 1), r):
        if sum(p) == e:
            parts.append((tuple(sorted(p, reverse=True)), sum(min(z, s) ** 2 for z in p)))
parts.sort(key=lambda u: -u[1])
print('partitions of e=5 with capped square sum sum min(z,3)^2:', parts)
print(f'max per orientation = e + {parts[0][1]} = {e + parts[0][1]}; Glied 7 bound s e - P(e) = {s*e - P(e)}')
print(f'needed over J={J} orientations for H >= 95: sum >= 95 + 80 = 175; maximum J * 18 = {J * 18}')
