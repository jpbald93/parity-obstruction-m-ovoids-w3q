# Lean statement audit (compute host)

Generated 2026-12-21 21:31 UTC

## TOTAL (per repo, duplicates counted in each repo)
{"thm": 52, "mut": 91, "killed": 90, "surv": 1, "tout": 3, "contra": 0, "sat": 6, "unres": 46, "nohyp": 0, "invalid": 0}

Baseline failures (files skipped): 0

## movoida_lean
- theorems: 52
- step 1 mutants: 91 | killed 87 | killed-timeout 3 | SURVIVED 1 | unattributed 0
- step 2a contradiction probe: CONTRADICTORY 0 | ok 23 | no-hyp 29 | invalid 0 | timeout 0
- step 2b satisfiable: CERTIFIED 6 | unresolved 46 | stmt-invalid 0 | llm-error 0
- step 2b+ satisfiable by linked hand-written witness (separate from CERTIFIED): 0 [0 of them not certified by step 2b] | rejected claims 0
  - killed by timeout `finrank_ker_restrict` [lit2->3@26] (heartbeat limit)
  - killed by timeout `finrank_ker_restrict` [lit2->3@103] (heartbeat limit)
  - killed by timeout `dim_S` [lit2->3@22] (heartbeat limit)
  - SURVIVED detail: 
  - SURVIVOR `no_mod4_c_spread` [False->True@5]: `False` -> `True`
  - needs manual satisfiability check: `bridge_mem_Ssub` (unresolved)
  - needs manual satisfiability check: `bridge_XP` (unresolved)
  - needs manual satisfiability check: `bridge_Nmap_apply` (unresolved)
  - needs manual satisfiability check: `bridge_sumXP_apply` (unresolved)
  - needs manual satisfiability check: `bridge_IsMOvoid` (unresolved)
  - needs manual satisfiability check: `bridge_ConditionR_iff_rank` (unresolved)
  - needs manual satisfiability check: `bridge_dot_eq` (unresolved)
  - needs manual satisfiability check: `card_XP` (unresolved)
  - needs manual satisfiability check: `mem_XP` (unresolved)
  - needs manual satisfiability check: `mem_linePts` (unresolved)
  - needs manual satisfiability check: `mem_linesThrough` (unresolved)
  - needs manual satisfiability check: `XP_inter_even` (unresolved)
  - needs manual satisfiability check: `mem_Ssub_iff` (unresolved)
  - needs manual satisfiability check: `Nf_chi` (unresolved)
  - needs manual satisfiability check: `chi_XP_Nf` (unresolved)
  - needs manual satisfiability check: `chi_XP_mem_Ssub` (unresolved)
  - needs manual satisfiability check: `kerN_le_Ssub` (unresolved)
  - needs manual satisfiability check: `spanXP_le_Ssub` (unresolved)
  - needs manual satisfiability check: `chi_mem_spanXP` (unresolved)
  - needs manual satisfiability check: `finrank_ker_restrict` (unresolved)
  - needs manual satisfiability check: `dim_S` (unresolved)
  - needs manual satisfiability check: `conditionR_of_rank_eq` (unresolved)
  - needs manual satisfiability check: `conditionR_rank_eq` (unresolved)
  - needs manual satisfiability check: `supp_chi` (unresolved)
  - needs manual satisfiability check: `size_chi` (unresolved)
  - needs manual satisfiability check: `dot_eq_card_inter_supp` (unresolved)
  - needs manual satisfiability check: `dot_chiXP_chiXP` (unresolved)
  - needs manual satisfiability check: `Nf_sumXP` (unresolved)
  - needs manual satisfiability check: `dot_sumXP_chiXP` (unresolved)
  - needs manual satisfiability check: `exists_sumXP_of_mem_Ssub` (unresolved)
  - needs manual satisfiability check: `even_of_zmod2_zero` (unresolved)
  - needs manual satisfiability check: `size_add_chi_card` (unresolved)
  - needs manual satisfiability check: `size_add_chi_mod4` (unresolved)
  - needs manual satisfiability check: `dot_sumXP_chiXP_zero` (unresolved)
  - needs manual satisfiability check: `sumXP_size_mod4` (unresolved)
  - needs manual satisfiability check: `parity_sumXP` (unresolved)
  - needs manual satisfiability check: `gq_mod4` (unresolved)
  - needs manual satisfiability check: `chi_ovoid_mem_Ssub` (unresolved)
  - needs manual satisfiability check: `sum_lines_inter_card` (unresolved)
  - needs manual satisfiability check: `ovoid_size` (unresolved)
  - needs manual satisfiability check: `odd_ovoid_imp_q_mod4` (unresolved)
  - needs manual satisfiability check: `no_odd_ovoid` (unresolved)
  - needs manual satisfiability check: `inter_even` (unresolved)
  - needs manual satisfiability check: `rankA_of_rankN` (unresolved)
  - needs manual satisfiability check: `sum_inter_eq_card` (unresolved)
  - needs manual satisfiability check: `no_mod4_c_spread` (unresolved)
  - no mutants generated (manual look): XP_inter_even, chi_XP_mem_Ssub, chi_mem_spanXP, chi_ovoid_mem_Ssub, conditionR_of_rank_eq, dot_sumXP_chiXP_zero, even_of_zmod2_zero, inter_even, mem_linePts, mem_linesThrough, no_odd_ovoid

