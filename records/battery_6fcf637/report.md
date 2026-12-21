# leancheck — movoida_lean (2026-12-21 20:57 UTC)

- path: $HOME/movoida_lean
- HEAD: 6fcf6373ec84585e189faf53f3701e7f1174760c
- uncommitted entries: 2

## Layers 1-2 — gate and tamper
```
PASS (21 declarations, standard axioms only)
ok odd_q_mod4_conclusion rejected
ok gq_mod4_param rejected
ok dim_S_value rejected
ok rankA_value rejected
ok spread_hypothesis rejected
ok inter_even_conclusion rejected
ALL 6 TAMPERING TESTS REJECTED
```
## Layers 4,5,8 — mutations, contradiction probe, satisfiability
# Lean statement audit (compute host)

Generated 2026-12-21 21:00 UTC

## TOTAL (per repo, duplicates counted in each repo)
{"thm": 52, "mut": 91, "killed": 90, "surv": 1, "tout": 3, "contra": 0, "sat": 0, "unres": 0, "nohyp": 0, "invalid": 0}

Baseline failures (files skipped): 0

## movoida_lean
- theorems: 52
- step 1 mutants: 91 | killed 87 | killed-timeout 3 | SURVIVED 1 | unattributed 0
- step 2a contradiction probe: CONTRADICTORY 0 | ok 23 | no-hyp 29 | invalid 0 | timeout 0
- step 2b satisfiable: CERTIFIED 0 | unresolved 0 | stmt-invalid 0 | llm-error 0
- step 2b+ satisfiable by linked hand-written witness (separate from CERTIFIED): 0 [0 of them not certified by step 2b] | rejected claims 0
  - killed by timeout `finrank_ker_restrict` [lit2->3@26] (heartbeat limit)
  - killed by timeout `finrank_ker_restrict` [lit2->3@103] (heartbeat limit)
  - killed by timeout `dim_S` [lit2->3@22] (heartbeat limit)
  - SURVIVED detail: 
  - SURVIVOR `no_mod4_c_spread` [False->True@5]: `False` -> `True`
  - no mutants generated (manual look): XP_inter_even, chi_XP_mem_Ssub, chi_mem_spanXP, chi_ovoid_mem_Ssub, conditionR_of_rank_eq, dot_sumXP_chiXP_zero, even_of_zmod2_zero, inter_even, mem_linePts, mem_linesThrough, no_odd_ovoid

## Layers 6,9 — hypothesis ablation and bridge inventory
## Layer 7 — unused-variable linter
linter (library): 0 warnings in 4 files
linter (scratch): 0 warnings in 0 files

## Verdict
| check | result |
|---|---|
| gate (layer 1) | PASS (21 declarations, standard axioms only) |
| tamper (layer 2) | 6/6 planted defects rejected, ALL TAMPERING TESTS REJECTED |
| baseline build | 3 of 3 files ok |
| conclusion mutations (layer 4) | **90/91 rejected** (87 by error, 3 by timeout/heartbeat); 1 SURVIVED, 0 unattributed |
| contradiction probe (layer 5) | 0 contradictory, 23 probed ok — no-hyp 29 |
| satisfiability (layer 8) | 0/0 certified [0 with hypotheses, 0 hypothesis-free binders, 0 closed], 0 unresolved, 0 stmt-invalid |
| satisfiability by linked hand-written witness (layer 8b, separate) | 0 theorems linked (0 not certified by layer 8); 0 rejected claims; layer 8 + 8b: 0/0 credited, 0 unresolved |
| hypothesis ablation (layer 6) | 0 needed, **0 unused**, 0 skipped, 0 timeout; bad controls 0 |
| linter, library (layer 7) | 0 warnings in 4 files |
| linter, scratch (layer 7) | 0 warnings in 0 files |
| bridge inventory (layer 9) | not run |

mutation survivors (classify by hand): `no_mod4_c_spread` [False->True@5] 
LEANCHECK DONE Mon Dec 21 09:04:36 PM UTC 2026
