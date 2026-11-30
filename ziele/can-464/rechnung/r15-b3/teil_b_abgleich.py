"""Cross-check of teil_b_q3.c with the Python checker b3lib.link_data: q=3, e=1, all 3440 sets containing 0000."""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from itertools import combinations
import numpy as np
from b3lib import link_data, all_words, strength_ok
W = all_words(3, 4)
n = 0; maxH2 = 0; allok = True
for rest in combinations(range(1, 81), 3):
    U = W[[0, *rest]]
    if not strength_ok(U, 3, 1):
        continue
    chk, d = link_data(U, 3, W=W)
    n += 1; maxH2 = max(maxH2, d['H2']); allok &= all(chk.values())
print(f'q=3 e=1: sets={n} maxH2={maxH2} all links hold={allok}')
