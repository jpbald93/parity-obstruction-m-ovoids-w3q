# NUMBERS — traceability of every number in PAPER.md

| number | value | source / command |
|---|---|---|
| supplement files hashed | 397/397 OK | `cd unpacked/m-ovoids-W3q-supplement && sha256sum -c SHA256SUMS` |
| v, rank₂(N), rank₂(A), q ≤ 31 | table of Proposition 2.12 | `python3 q7b/rankbig.py 3 5 7 11 13 17 19 23 29 31` (log `records/repro/rankbig_all.log`); q=9,25,27 `rankpp.py` |
| 3-ovoid of W(3,9) | 246 points = 6 + 48·5; 820 lines, each 3 points | `ext2/verify_q9.py ovoid_q9_m3.json`, `ext2/check_table_q9.py ../paper/paperA.tex`, `checks/independent_q9.py` |
| hyperbolic-line distribution | 351, 815, 1330, 1650, 1330, 815, 351 | `checks/independent_q9.py` (`records/repro/independent_q9.log`) |
| perpendicular counts | 21 in O, 30 outside | same |
| Example 2.13 counts | even {0:1, 8:45, 12:720, 16:6930, 20:17376, 24:6930, 28:720, 32:45, 40:1}; odd {12:400, 16:8640, 20:14688, 24:8640, 28:400} | `q7b/exh3.py` and `checks/independent_ranks.py 3` (both reproduce it) |
| Proposition 2.15 values | Q⁻(5,q) rank 22,106,302; H(4,9) 550 / 1342; dim S 190, 2626, 14750, 4942 | `ext/gq.py`, `ext/h4.py` logs |
| Proposition 2.21 values | 22,106,302; 1600; 2380; 168,1890,246,3130 | `ext2/polar.py` logs |
| Proposition 2.23 values | 1681, 7381; 196, 2016, 820 | `ext2/gen_rank.py` logs |
| W(7,3) parameters | v=3280,k=1092,r=26,σ=28,f=1680,g=1599 | `ext2/polar.py W:4:3` |
| Q⁻(9,3) parameters | v=9760,k=3198,r=26,σ=82,f=7380,g=2379 | `ext2/polar.py Q-:4:3` |
| Q⁻(5,5) rank mod 3 | 106 | `ext2/rankl.py Q-:2:5:3` |
| Remark 2.26 intersections | sizes 0,16,20,…,40,56; 4000 pairs all divisible by 4 | `ext2/hemi.py` (`records/repro/hemi.log`) |
| Lean tree size | Parity.lean 715 lines (1 structure, 17 defs, 44 lemmas/theorems); Model.lean 68; Bridge.lean 58 (7 lemmas) | `wc -l lean/MOvoidA/*.lean`; `grep -cE '^(lemma|theorem) '` |
| Lean build jobs | 3018 | `lake build MOvoidA` |
| gate REQUIRED | 21 declarations | `bash gate.sh` |
| battery mutation / contradiction / ablation / linter / layer 8 / bridge counts | see VERIFICATION.md | `records/battery_6fcf637/` |
