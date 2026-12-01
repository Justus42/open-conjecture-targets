"""Round 18 add-on to the LP of round 14 (rechnung/r14-astra-lp/astra_lp.py, averaged model).

Source: draft of GPT 6.2 Sol, versuche/openrouter/r17-sol-sdp-entwurf.md, only
  * point 7 ("Wurzel-Tripel-LP"): triple orbit variables of the root, Boolean atoms on at most
    three words, multiplied face covering, third ball moment;
  * point 8: the inequality 2T <= n (q-1)^2 [ n (S - q^t) - (S - M - H) ]
    - 'P8a': with T expressed through the root triple variable of type (k-3; 1,1,1; 0),
    - 'P8b': its T-free core  sum_Z (l-u)(d-1)_+ <= n (S - q^t) - (S - M - H)  (child profile).
No SDP blocks.  Nothing here is a proof; the LP verdicts are floating point (HiGHS).

Triple types.  For an ordered triple (a, b, c) of words in Q^k each coordinate is of one of the kinds
  E: a_i = b_i = c_i,  A: a alone (b_i = c_i != a_i),  B: b alone,  C: c alone,  D: all distinct.
The ordered type is (e, nA, nB, nC, nD); permuting a, b, c permutes nA, nB, nC.  The unordered class
is ('Y', e, sorted(nA, nB, nC), nD).  The variable ('Y', ...) is the moment: the average of
b_a b_b b_c over all ordered word triples in the class, b = support indicator (distinct rows).
Single moment S / q^k, pair moment at distance d: 2 A_d / (q^k C(k,d) (q-1)^d).
"""
import sys
from fractions import Fraction as Fr
from itertools import combinations, product, permutations
from math import comb, factorial
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / 'r14-astra-lp'))
from astra_lp import zidx_child  # noqa: E402


# ---------------------------------------------------------------- types

def otype(a, b, c):
    e = A = B = C = D = 0
    for x, y, z in zip(a, b, c):
        if x == y == z:
            e += 1
        elif y == z:
            A += 1
        elif x == z:
            B += 1
        elif x == y:
            C += 1
        else:
            D += 1
    return e, A, B, C, D


def utype(a, b, c):
    e, A, B, C, D = otype(a, b, c)
    return ('Y', e) + tuple(sorted((A, B, C))) + (D,)


def all_utypes(k, q):
    out = []
    for e in range(k + 1):
        for D in range(0, k - e + 1):
            if q < 3 and D > 0:
                continue
            r = k - e - D
            for A in range(r + 1):
                for B in range(A, r - A + 1):
                    C = r - A - B
                    if C < B:
                        continue
                    # distinct words: every pairwise distance > 0
                    if A + B + D == 0 or A + C + D == 0 or B + C + D == 0:
                        continue
                    out.append(('Y', e, A, B, C, D))
    return out


def ordered_count(k, q, e, A, B, C, D):
    s = q - 1
    mult = factorial(k) // (factorial(e) * factorial(A) * factorial(B) * factorial(C) * factorial(D))
    return mult * q ** e * (q * s) ** (A + B + C) * (q * s * (s - 1)) ** D


def unordered_size(k, q, ty):
    """Number of unordered triples of distinct words in the class ty."""
    _, e, A, B, C, D = ty
    tot = sum(ordered_count(k, q, e, *p, D) for p in set(permutations((A, B, C))))
    assert tot % 6 == 0
    return tot // 6


def representative(k, q, ty):
    _, e, A, B, C, D = ty
    a, b, c = [], [], []
    for _ in range(e):
        a.append(0); b.append(0); c.append(0)
    for _ in range(A):
        a.append(1); b.append(0); c.append(0)
    for _ in range(B):
        a.append(0); b.append(1); c.append(0)
    for _ in range(C):
        a.append(0); b.append(0); c.append(1)
    for _ in range(D):
        a.append(0); b.append(1); c.append(2)
    return tuple(a), tuple(b), tuple(c)


def dist(u, v):
    return sum(1 for x, y in zip(u, v) if x != y)


# ---------------------------------------------------------------- moments as linear expressions

def moment(k, q, words):
    """Linear expression (dict var -> Fraction, constant) for the averaged moment of prod_{w in words} b_w."""
    W = sorted(set(words))
    s = q - 1
    if len(W) == 0:
        return {}, Fr(1)
    if len(W) == 1:
        return {('S',): Fr(1, q ** k)}, Fr(0)
    if len(W) == 2:
        d = dist(*W)
        return {('A', 'R', d): Fr(2, q ** k * comb(k, d) * s ** d)}, Fr(0)
    if len(W) == 3:
        return {utype(*W): Fr(1)}, Fr(0)
    raise ValueError(len(W))


def atom_expansion(pos, neg):
    """prod_{p in pos} b_p * prod_{n in neg} (1 - b_n) as {frozenset(words): coefficient}."""
    out = {}
    neg = list(neg)
    for r in range(len(neg) + 1):
        for sub in combinations(neg, r):
            key = frozenset(pos) | frozenset(sub)
            out[key] = out.get(key, 0) + (-1) ** r
    return out


def lin(k, q, poly):
    """poly: {frozenset(words): coef} -> (dict, const)."""
    c, const = {}, Fr(0)
    for W, a in poly.items():
        e, k0 = moment(k, q, W)
        const += a * k0
        for v, b in e.items():
            c[v] = c.get(v, 0) + a * b
    return {v: a for v, a in c.items() if a != 0}, const


def _row(m, rid, expr, const, sense, rhs=0):
    """Add  expr + const  <sense>  rhs ; scaled to max |coef| = 1 (exact)."""
    coeffs = dict(expr)
    r = Fr(rhs) - const
    if not coeffs:
        if not ((sense == '>=' and 0 >= r) or (sense == '<=' and 0 <= r) or (sense == '==' and r == 0)):
            raise RuntimeError(('constant row violated', rid))
        return
    sc = max(abs(a) for a in coeffs.values())
    m.add(rid, [(v, Fr(a) / sc) for v, a in coeffs.items()], sense, r / sc)


# ---------------------------------------------------------------- point 7

def add_point7(m, t, q, x, parts=('atoms', 'faces', 'ball'), falsify=None):
    k = t + 2
    types = all_utypes(k, q)
    for ty in types:
        m.var(ty)
    # Boolean atoms on at most three distinct words
    if 'atoms' in parts:
        for d in range(1, k + 1):
            a = (0,) * k
            b = (1,) * d + (0,) * (k - d)
            for pos in ([], [a], [b], [a, b]):
                neg = [w for w in (a, b) if w not in pos]
                e, c0 = lin(k, q, atom_expansion(pos, neg))
                _row(m, ('P7', 'atom2', d, len(pos), tuple(pos)), e, c0, '>=', 0)
        for ty in types:
            W = representative(k, q, ty)
            for r in range(4):
                for pos in combinations(W, r):
                    neg = [w for w in W if w not in pos]
                    e, c0 = lin(k, q, atom_expansion(pos, neg))
                    _row(m, ('P7', 'atom3', ty, pos), e, c0, '>=', 0)
    # multiplied face covering: for an atom I on <= 2 words and a 2-face F (k-2 coordinates fixed):
    #   sum_{u in F} E[I b_u] >= E[I]   and   <= (x + 1) E[I]   (a root face has at most x + 1 rows)
    if 'faces' in parts:
        seen = set()
        a = (0,) * k
        cand = [None] + list(range(1, k + 1))
        vals = range(min(q, 3))
        for d in cand:
            b = None if d is None else (1,) * d + (0,) * (k - d)
            atoms = [([], [])] if d is None else []
            if d is None:
                atoms += [([a], []), ([], [a])]
            else:
                atoms += [([a, b], []), ([a], [b]), ([b], [a]), ([], [a, b])]
            for i, j in combinations(range(k), 2):
                fixed = [c for c in range(k) if c not in (i, j)]
                for fv in product(vals, repeat=len(fixed)):
                    F = []
                    for vi in range(q):
                        for vj in range(q):
                            w = [0] * k
                            for c, v in zip(fixed, fv):
                                w[c] = v
                            w[i], w[j] = vi, vj
                            F.append(tuple(w))
                    for pos, neg in atoms:
                        I = atom_expansion(pos, neg)
                        lhs = {}
                        for W, cf in I.items():
                            for u in F:
                                key = W | {u}
                                lhs[key] = lhs.get(key, 0) + cf
                        eL, cL = lin(k, q, lhs)
                        eI, cI = lin(k, q, I)
                        lo_factor = 2 if falsify == 'face-lo' else 1
                        for sense, fac in (('>=', lo_factor), ('<=', x + 1)):
                            e = dict(eL)
                            for v, cc in eI.items():
                                e[v] = e.get(v, 0) - fac * cc
                            e = {v: cc for v, cc in e.items() if cc != 0}
                            const = cL - fac * cI
                            key = (sense, tuple(sorted((str(v), cc) for v, cc in e.items())), const)
                            if key in seen:
                                continue
                            seen.add(key)
                            _row(m, ('P7', 'face', sense, d, len(pos), i, j, fv), e, const, sense, 0)
    # third ball moment:  sum_w C(v_w, 3) = sum_{unordered support triples} |B(a,1) & B(b,1) & B(c,1)|
    if 'ball' in parts:
        from astra_lp import zidx_root
        e = {('Z', 'R') + z: Fr(comb(z[2], 3)) for z in zidx_root(k, q) if z[2] >= 3}
        for ty in types:
            a, b, c = representative(k, q, ty)
            beta = 0
            for w in ball(a, q):
                if dist(w, b) <= 1 and dist(w, c) <= 1:
                    beta += 1
            if falsify == 'ball':
                beta += 1
            if beta:
                e[ty] = e.get(ty, 0) - Fr(beta * unordered_size(k, q, ty))
        _row(m, ('P7', 'ball3'), {v: c for v, c in e.items() if c != 0}, Fr(0), '==', 0)
    return m


def ball(a, q):
    out = [a]
    for i in range(len(a)):
        for v in range(q):
            if v != a[i]:
                w = list(a)
                w[i] = v
                out.append(tuple(w))
    return out


# ---------------------------------------------------------------- point 8

def tstar(k):
    return ('Y', k - 3, 1, 1, 1, 0)


def add_point8(m, t, q, x, which=('P8a', 'P8b'), falsify=None):
    """Averaged over all k q children (blk 'C'); M_C = S / q via Msum."""
    k = t + 2
    n = k - 1
    s = q - 1
    zc = zidx_child(n, q)
    H = {('Z', 'C') + z: 1 for z in zc if z[1] == 0}
    # RHS  R = n (S - q^t) - (S - M - H)  = (n - 1) S + M + H - n q^t
    R = {('S',): Fr(n - 1), ('M', 'C'): Fr(1)}
    for v in H:
        R[v] = R.get(v, 0) + 1
    Rconst = -n * q ** t
    if 'P8a' in which:
        # sum over children of T = 3 N*,  N* = Y* * U*;  average per child: 3 N* / (k q)
        ty = tstar(k)
        m.var(ty)
        U = unordered_size(k, q, ty)
        fac = n * s * s
        if falsify == 'P8a':
            fac = s * s          # wrong: drops the factor n
        e = {ty: Fr(2 * 3 * U, k * q)}
        for v, c in R.items():
            e[v] = e.get(v, 0) - fac * c
        _row(m, ('P8', 'a'), e, Fr(-fac * Rconst), '<=', 0)
    if 'P8b' in which:
        e = {}
        for z in zc:
            u, d, v, l = z
            cf = (l - u) * max(d - 1, 0)
            if cf:
                e[('Z', 'C') + z] = Fr(cf)
        if falsify == 'P8b':
            for z in zc:
                if z[1] == 1 and z[3] - z[0] > 0:
                    e[('Z', 'C') + z] = e.get(('Z', 'C') + z, 0) + (z[3] - z[0])   # wrong: d instead of d-1
        for v, c in R.items():
            e[v] = e.get(v, 0) - c
        _row(m, ('P8', 'b'), e, Fr(-Rconst), '<=', 0)
    return m


# ---------------------------------------------------------------- values at a concrete array

def triple_point(rows, q):
    """Exact Y moments of the support of an array."""
    R = sorted(set(tuple(r) for r in rows))
    k = len(R[0])
    cnt = {}
    for a, b, c in combinations(R, 3):
        ty = utype(a, b, c)
        cnt[ty] = cnt.get(ty, 0) + 1
    return {ty: Fr(v, unordered_size(k, q, ty)) for ty, v in cnt.items()}


def p8_full_check(rows, q, t):
    """Per child (c, alpha): T, S, M, H and both forms of point 8, computed directly from the array."""
    R = sorted(set(tuple(r) for r in rows))
    k = len(R[0])
    n, s = k - 1, q - 1
    S = len(R)
    out = []
    for c in range(k):
        for al in range(q):
            inner = [r[:c] + r[c + 1:] for r in R if r[c] == al]
            outer = [r[:c] + r[c + 1:] for r in R if r[c] != al]
            inset = set(inner)
            M = len(inner)
            H = 0
            for w in product(range(q), repeat=n):
                if not any(v in inset for v in ball(w, q)):
                    H += 1
            T = 0
            mult = 0
            for w in outer:
                dirs = {}
                for v in ball(w, q)[1:]:
                    if v in inset:
                        i = next(j for j in range(n) if v[j] != w[j])
                        dirs[i] = dirs.get(i, 0) + 1
                T += sum(dirs[i] * dirs[j] for i, j in combinations(sorted(dirs), 2))
                dd = len(dirs) + (n if w in inset else 0) - (len(dirs) if w in inset else 0)
                mult += max(dd - 1, 0)
            rhs = n * (S - q ** t) - (S - M - H)
            out.append((c, al, T, mult, rhs, 2 * T <= n * s * s * rhs, mult <= rhs))
    return out
