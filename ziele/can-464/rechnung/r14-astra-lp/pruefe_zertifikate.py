"""Re-check the Farkas certificates in zertifikate/ from the files alone.

Reads each file (row ids and exact weights), rebuilds the averaged model for the stated t, q, x,
and checks with exact rational arithmetic:
  signs (>= 0 on '<=' rows, <= 0 on '>=' rows), every combined variable coefficient >= 0,
  combined right-hand side < 0.
Negative control: the same certificate must fail at x + 1 (the LP is feasible there).

Usage: python3 -I pruefe_zertifikate.py
"""
import ast
import re
import sys
from fractions import Fraction as Fr
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from astra_lp import build_avg  # noqa: E402


def check(model, cert):
    byid = {rid: (c, sense, rhs) for rid, c, sense, rhs in model.rows}
    tot, rhs_sum = {}, Fr(0)
    for rid, w in cert.items():
        if rid not in byid:
            return False, 'unknown row %r' % (rid,)
        c, sense, rhs = byid[rid]
        if (sense == '<=' and w < 0) or (sense == '>=' and w > 0):
            return False, 'wrong sign on %r' % (rid,)
        for v, a in c.items():
            tot[v] = tot.get(v, 0) + w * a
        rhs_sum += w * rhs
    neg = [v for v, a in tot.items() if a < 0]
    if neg:
        return False, '%d negative combined coefficients' % len(neg)
    if rhs_sum >= 0:
        return False, 'combined rhs %s >= 0' % rhs_sum
    return True, 'combined rhs %s' % rhs_sum


def main():
    d = Path(__file__).resolve().parent / 'zertifikate'
    allok = True
    for f in sorted(d.glob('lp_*.txt')):
        head = f.read_text().splitlines()[0]
        t, k, q, x = (int(v) for v in re.search(r't=(\d+) k=(\d+) q=(\d+) x=(\d+)', head).groups())
        cert = {}
        for line in f.read_text().splitlines():
            if line.startswith('#') or not line.strip():
                continue
            rid, w = line.rsplit(' | ', 1)
            cert[ast.literal_eval(rid)] = Fr(w)
        ok, msg = check(build_avg(t, q, x), cert)
        ok2, msg2 = check(build_avg(t, q, x + 1), cert)
        allok &= ok and not ok2
        print(f'{f.name}: ({t},{k},{q}) x={x}: {"VALID" if ok else "INVALID"} ({msg}); '
              f'at x={x+1}: {"valid (control FAILED)" if ok2 else "invalid as expected"} ({msg2})')
    print('ALL CERTIFICATES OK' if allok else 'PROBLEM')


if __name__ == '__main__':
    main()
