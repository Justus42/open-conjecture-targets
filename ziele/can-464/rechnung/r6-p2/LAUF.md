# Lauf Programm 2 (Runde 6)

- Python: Python 3.13.18, nur Standardbibliothek.
- Daten: Justus42/ca-tools, Commit `28a6823` (siehe Bericht `versuche/r6-p2-astra-ungleichung-1.md`), entnommen mit
  `git show 28a6823:table/ca_table.csv` bzw. `table/lower_bounds.csv`.
- Befehle:
  ```
  python3 -I astra_eq1.py ca_table.csv lower_bounds.csv            > ausgabe.txt   # 7,5 s
  python3 -I astra_eq1.py ca_table.csv lower_bounds.csv --negative > negativ.txt   # 0,2 s
  ```
  Beide mit Rückgabewert 0, 29.11.2026, 23:18 UTC.
- SHA-256:
```
f8b0f5777ae887a5c09a30480ad728b49c7eaa2a3d908e91d6ba2c5574578251  ca_table.csv
bcfb39fabd024ac09ba4389993de5284ef5e2a1c7dc873f676f3ccd41dddabfb  lower_bounds.csv
ad6e1f2c56d6c051a2bd693ffa5b6c10a10ca47c8c7ec52732c852a3a2286c32  astra_eq1.py
02c60e73a62053ffa6d4c4bf7d6aa193772784e2ca21cd3747183e7161219630  ausgabe.txt
dc2e3b52a11302dde3dd6638907602d01f1f2163e0f2112650b8d2caaf5abd72  negativ.txt
```
