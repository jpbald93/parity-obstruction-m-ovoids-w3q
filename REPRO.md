# REPRO — reproduction of the Paper A supplement (2026-12-21)

Input: `work/grouping/incoming/movoids/unpacked/m-ovoids-W3q-supplement/`.

## Integrity

- `sha256sum -c SHA256SUMS`: **397/397 entries OK** (the file SHA256SUMS itself is the 398th file
  of the unpacked tree; the zip has 408 entries including directories). No mismatch.
- Scripts were run in place from the unpacked tree; logs are in this directory (`*.log`,
  hashes in `LOG_SHA256SUMS.txt`). Nothing was edited in the supplement.

## Supplement scripts (Paper A folders: `q7b/`, `ext/`, rank and 3-ovoid parts of `ext2/`)

All scripts were run on the Linux work machine (Python 3.12, numpy, sympy; OR-Tools available).
`q7b/rank2.py`, `q7b/exh3.py`, `q7b/wt4.py`, `q7b/mod4.py`, `ext/w5.py`, `ext/inter.py`,
`ext2/verify_q9.py`, `ext2/check_table_q9.py`, `ext2/fr7.py` import siblings via relative
`sys.path` entries and must be started from their own directory; a first attempt from the
supplement root failed with `ModuleNotFoundError` (invocation error, not a reproduction failure),
and every one succeeded when started in its directory. `ext2/mod4pp.py` and `q7b/rank_gf49.py`
additionally needed `PYTHONPATH` pointing at `q7b/`, `ext/`, `q7/` and were run that way.

| script | command (cwd) | exit | key output | log |
|---|---|---|---|---|
| `q7b/rankbig.py` | `3 5 7 11 13 17 19 23 29 31` | 0 | (R) holds for all 10 primes; q=31: v=30784, rankN=15873, rankA=14912 | `rankbig_all.log` (2 564 s) |
| `q7b/rankpp.py` | `3^2 5^2 3^3` | 0 | q=9: 451/370; q=25: 8451/7826; q=27: 10585/9856; (R) True | `rankpp.log` |
| `q7b/d0check.py` | `3 5 7 11` | 0 | dim D0 = dim G0 = q(q−1)²/2 (0, 40, 126, 550); G0 = D0 True; G0 ⊆ span{X_P} | `d0check.log` |
| `q7b/proof7.py` | `3 5 7 11` | 0 | ranks and spanning checks True; q=7, 11: no m-ovoid with m odd | `proof7.log` |
| `q7b/rank2.py` | `3 5 7 11 13` | 0 | agrees with rankbig; q=13: 1275 / 1106 | `rank2.log` |
| `q7b/exh3.py` | — | 0 | q=3 odd sets by size {12:400,16:8640,20:14688,24:8640,28:400}; even {0:1,8:45,12:720,16:6930,20:17376,24:6930,28:720,32:45,40:1} = Example 2.13 | `exh3.log` |
| `q7b/wt4.py` | `3 5 7 11` | 0 | 20 000 random samples per q: odd sets ≡ q+1 mod 4, even sets ≡ 0 mod 4 | `wt4.log` |
| `q7b/mod4.py` | `3`, `5`, `7` | 0 | q=3,7 (both residues): CERTIFICATE no such set; q=5 no certificate | `mod4_q3.log`, `mod4_q5.log`, `mod4_q7.log` |
| `q7b/rank_gf49.py` | — (PYTHONPATH) | 0 | q=3,5,7 model of Section 9: ranks match; (R) True | `rank_gf49.log` |
| `ext/gq.py` | `W:3 W:5 W:7 W:11 Q:3 Q:5 Q:7` | 0 | W: (R) holds; Q(4,q): (R) fails; Q⁻(5,q): holds; H(3,q²): fails; all values match Proposition 2.15 | `gq.log` |
| `ext/h4.py` | — | 0 | H(4,9): rankA 550, dim S 550, (R) True; dual: rankA 1342, dim S 4942, (R) False | `h4.log` |
| `ext/w5.py` | `3` | 0 | W(5,3) generators: rankN=196, free dim 168, no degree-2 certificate for any residue | `w5.log` |
| `ext/inter.py` | — | 0 | q=5: 2700 intersections all even; q=7: 2700 all even | `inter.log` |
| `ext2/verify_q9.py` | `ovoid_q9_m3.json` | 0 | 820 points, 820 t.i. lines, every line has 3 points; 21/30 perpendicular counts; h symplectic of order 5; fixed line 10 points, 6 in the set; VERIFIED | `verify_q9.log` |
| `ext2/check_table_q9.py` | `../paper/paperA.tex` | 0 | set rebuilt from the printed h and Table 1: {3: 820}; VERIFIED | `check_table_q9.log` |
| `ext2/polar.py` | W/Q/Q⁻ ranks | 0 | Proposition 2.21 values: Q⁻(5,3/5/7) 22/106/302; W(7,3) 1600; Q⁻(9,3) 2380; W(5,3) 168; W(5,5) 1890; Q⁻(7,3) 246; Q⁻(7,5) 3130; Q(4,q) q²+1; others as printed | `polar_small.log`, `polar_evenrank.log` |
| `ext2/verify4.py` | `W:4:3 Q-:4:3` | 0 | checks (1)–(5) all True | `verify4.log` |
| `ext2/gen_rank.py` | small + `W:4:3 Q-:4:3` | 0 | rankN = v−g reached: W(7,3) 1681 (1704 generators), Q⁻(9,3) 7381 (7391); matches Proposition 2.23; W(5,3)/W(5,5)/Q⁻(7,3) 820/2016/820 as printed | `gen_rank_small.log`, `gen_rank_big.log` |
| `ext2/fr7.py` | three q=9 json files | 0 | m'=2,3,5 → 8-, 12-, 20-ovoids of W(7,3) verified; 300 intersections all even | `fr7.log` |
| `ext2/mod4pp.py` | `3^2` (PYTHONPATH) | 0 | q=9: free dim 369, rank 450, no degree-2 certificate for any of the 4 residues | `mod4pp_q9.log` |
| `ext2/rankl.py` | `Q-:2:5:3` | 0 | Q⁻(5,5): rank₃(A−rI) = 106 = g+1 | `rankl.log` |
| `ext2/hemi.py` | — (second machine with python-sat) | 0 | Q⁻(5,3): 10 distinct 2-ovoids; 4000 intersections all divisible by 4; sizes {0,16,20,24,28,32,36,40,56} | `hemi.log` |

Not run: `q7b/avg.py` (Section 9 of the combined draft, in neither paper), Paper B scripts
(`ext2/torus.py`, `ext2/g9*.py`, `ext3/`, `ext4/`, top-level). `q7/` scripts not relevant to Paper A.

## Independent re-implementations (own code, not importing the supplement)

`AFM/PaperMOvoidA/checks/independent_q9.py` (pure Python): parses the matrix h and the 48
Table 1 points directly from `paper/paperA.tex`, builds GF(9), the 820 points and 820 t.i. lines
from the definitions with its own data layout (spans of pairs, not perp intersection), and verifies:
|O| = 246, 6 points on ℓ₁, 0 on ℓ₂; every one of the 820 t.i. lines meets O in 3 points;
every point of O is perpendicular to 21 points of O and any other point to 30; 6642 hyperbolic
lines with intersection counts {0:351, 1:815, 2:1330, 3:1650, 4:1330, 5:815, 6:351};
h symplectic of order 5 fixing ℓ₁ pointwise. Log: `independent_q9.log`.

`AFM/PaperMOvoidA/checks/independent_ranks.py`: builds W(3,q) independently and computes
rank₂(N), rank₂(A) by its own bitset elimination, checks Lemma 2.1 samples, the Cor 2.11
formulas and (R).
- q = 3, 5, 7, 11, 13, 17, 19 and q = 9 (GF(9) with its own arithmetic): all rank formulas and
  (R) hold. Logs: `independent_ranks_small.log`, `independent_ranks_more.log`.
- q = 3: exhaustive enumeration of all 2¹⁶ elements of S reproduces Example 2.13 exactly
  (even sizes {0:1, 8:45, 12:720, 16:6930, 20:17376, 24:6930, 28:720, 32:45, 40:1};
  odd {12:400, 16:8640, 20:14688, 24:8640, 28:400}); every size ≡ ε(q+1) (mod 4).
- q = 5, 7, 11, 13, 9: 4000–20000 random elements of S: |X| ≡ ε(q+1) (mod 4), and all sampled
  pairwise intersections of sets in S are even.

## Failures to reproduce

None. Every Paper A script that could run on the work machine reproduced its printed claim;
the only non-runs were python-sat dependency (`ext2/hemi.py`; see log) and Section 9 helpers
not used by either paper. Nothing disagreed with the draft.
