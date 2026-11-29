#!/usr/bin/env python3
"""Cross-check: program 1 (Python) vs ergebnis.csv of program 2 (Go), cell by cell.
Usage: abgleich.py <p1_schlussformel.py> <ergebnis.csv> <p1_ausgabe.txt> [--inject]
--inject: negative control, alters one P2 value by +1 in memory; must report 1 mismatch."""
import csv, importlib.util, sys

p1path, csvpath, outpath = sys.argv[1:4]
inject = "--inject" in sys.argv
spec = importlib.util.spec_from_file_location("p1", p1path)
p1 = importlib.util.module_from_spec(spec); spec.loader.exec_module(p1)

rows = list(csv.DictReader(open(csvpath)))
if inject:
    rows[40]["L"] = str(int(rows[40]["L"]) + 1)
mism = []
cells2 = set()
for r in rows:
    t, k, q = int(r["t"]), int(r["k"]), int(r["q"])
    assert k == t + 2
    cells2.add((t, q))
    L1, c1 = p1.bound(t, q)
    x1 = L1 - q ** t
    L2, x2 = int(r["L"]), int(r["x"])
    st = "gleich" if (L1, x1) == (L2, x2) else "ABWEICHUNG"
    if st != "gleich": mism.append((t, k, q, L1, L2))
    print(f"{t},{k},{q},{c1},{x1},{x2},{L1},{L2},{st}")
print(f"# Zellen P2: {len(rows)}, verschieden: {len(cells2)}, Abweichungen L/x: {len(mism)}")

# Cells printed in p1_ausgabe.txt (parts A and B) vs P2 cells; also compare the printed L and references.
A, B = {}, {}
part = None
for line in open(outpath):
    if line.startswith("== A"): part = A; continue
    if line.startswith("== B"): part = B; continue
    f = line.split()
    if part is None or len(f) < 6 or not f[0].isdigit(): continue
    t, k, q = map(int, f[:3])
    if part is A: A[(t, q)] = dict(true=int(f[3]), L=int(f[4]))
    else: B[(t, q)] = dict(lb=int(f[3]), ub=int(f[4]), exact=f[5] == "True", L=int(f[6]), x=int(f[9]))
byc = {(int(r["t"]), int(r["q"])): r for r in rows}
pm = []
for name, D in (("A", A), ("B", B)):
    for (t, q), d in sorted(D.items(), key=lambda z: (z[0][1], z[0][0])):
        r = byc.get((t, q))
        if r is None: pm.append(f"{name} ({t},{t+2},{q}) nur in P1-Ausgabe"); continue
        if d["L"] != int(r["L"]): pm.append(f"{name} ({t},{t+2},{q}) L {d['L']} vs {r['L']}")
        if name == "A" and r["ref_value"] and d["true"] != int(r["ref_value"]):
            pm.append(f"A ({t},{t+2},{q}) Wahrwert {d['true']} vs P2 {r['ref_kind']} {r['ref_value']}")
        if name == "B":
            if r["ca_upper"] and d["ub"] != int(r["ca_upper"]): pm.append(f"B ({t},{t+2},{q}) ub {d['ub']} vs {r['ca_upper']}")
            if r["ca_lower"] and d["lb"] != int(r["ca_lower"]): pm.append(f"B ({t},{t+2},{q}) lb {d['lb']} vs {r['ca_lower']}")
            if d["x"] != int(r["x"]): pm.append(f"B ({t},{t+2},{q}) x {d['x']} vs {r['x']}")
only2 = sorted(set(byc) - set(A) - set(B), key=lambda z: (z[1], z[0]))
print(f"# P1-Ausgabe: Teil A {len(A)} Zeilen, Teil B {len(B)} Zeilen; Abweichungen dort: {len(pm)}")
for m in pm: print("#  ", m)
print(f"# Zellen nur in ergebnis.csv, nicht in p1_ausgabe.txt gedruckt: {len(only2)}: " + " ".join(f"({t},{t+2},{q})" for t, q in only2))
sys.exit(1 if mism or pm else 0)
