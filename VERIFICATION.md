# VERIFICATION — PaperMOvoidA

Pinned revision: `PAPER.md` sha256 a9a6f232c40bf17f3c94e86e91c53b4bed9f4293d3b1d99379d2138fd1f9c471; Lean tree commit
`fae70f176ea7429a6e187c99932ca34bbccc95f6` (first pin `6fcf6373ec84585e189faf53f3701e7f1174760c`; the
only change is the comment-only `Model.lean` docstring after review finding F5; gate, tamper and the
per-file audit for `Model.lean` were re-run, the other two files are byte-identical) (`MOvoidA/Parity.lean` 715 lines, 1 structure,
17 definitions, 44 lemmas and theorems; `MOvoidA/Model.lean` 68 lines; `MOvoidA/Bridge.lean`
58 lines, 7 bridge lemmas); Lean 4.25.0 with Mathlib v4.25.0.

## Lean (layers 1–9; battery records for `Parity.lean` and `Bridge.lean` carried forward from commit `6fcf637` (files byte-identical), `Model.lean` audit re-run at `fae70f1` (comment-only change), gate and tamper re-run at `fae70f1`; `records/battery_6fcf637/`)

| check | result |
|---|---|
| `lake build MOvoidA` | exit 0, 3018 jobs, 4 modules |
| `gate.sh` | PASS (21 declarations, standard axioms only) |
| `tests/tamper.sh` (six planted statement defects) | 6/6 rejected, tree restored |
| theorem statements audited | 52 theorem/lemma declarations (44 in `Parity.lean`, 7 in `Bridge.lean`, 1 in `Model.lean`) |
| conclusion mutations (layer 4) | 91 mutants: 87 rejected by error, 3 inconclusive by heartbeat timeout (`finrank_ker_restrict` ×2, `dim_S`), **1 SURVIVED** (`no_mod4_c_spread`, `False → True`: benign, the mutated conclusion `True` is a tautology; the original conclusion is `False`), 0 unattributed; 11 statements generated no mutant and were looked at by hand |
| contradiction probe (layer 5) | no contradictions detected by the probes: 23 probed ok, 29 without hypotheses, 0 invalid, 0 timeout; `no_mod4_c_spread` has conclusion `False` (its hypotheses cannot be jointly satisfied), so it is not a satisfiability-witness candidate |
| hypothesis ablation (layer 6) | 25 needed, 0 unused, 0 skipped, 0 timeout, 17 controls ok |
| linter (layer 7) | 0 warnings in 3 files (library and scratch) |
| satisfiability (layer 8) | 52 statements audited (local-model witness proposals, 900 s budget): **6 SAT-CERTIFIED** (2 with hypotheses, 3 hypothesis-free binders, 1 closed: `odd_one`, `zmod2_cases`, `zmod2_add_self`, `zmod2_add_eq_zero_iff`, `zmod4_odd_cases`, `natCast_two_one`), 46 unresolved, 0 statement-invalid; no contradictions detected. An unresolved record is not a pass. `Model.gq11 : GQ 1 1` witnesses satisfiability of the structure axioms; no Lean instance is offered for the full hypothesis tuple including `ConditionR` (layer 8 does not certify the conditional theorems). |
| bridge inventory (layer 9, heuristic) | 21 notions, 3 flagged has-bridge, 18 flagged no-bridge (`inventory.md`); the heuristic keys on similarly named lemmas and does not see the explicit layer-10 bridges `bridge_XP`, `bridge_mem_Ssub`, `bridge_Nmap_apply`, `bridge_sumXP_apply`, `bridge_IsMOvoid`, `bridge_ConditionR_iff_rank`, `bridge_dot_eq` |

Axioms of every required declaration and of every constant in the `MOvoidA` modules:
`propext`, `Classical.choice`, `Quot.sound` only; no `sorryAx`. `Model.lean`'s `gq11 : GQ 1 1` (C₄ on
`Fin 4`) witnesses satisfiability of the `GQ 1 1` axioms (layer-8 witness for the structure; a Lean
proof of `ConditionR` for `gq11` is not included).

Battery note: `report.md` in `records/battery_6fcf637/` records the path issue of the copied harness
(the ablation directory was written at `~/lc_gap_movoida_lean` first); the corrected verdict table is
`verdict.txt`, and `gap_report.md`/`gap_results.jsonl`/`inventory.md` are the ablation and inventory
records (25 NEEDED, 0 UNUSED). The single mutation survivor and the 11 no-mutant statements are
the manual-look list of `report.md`. The harness `verdict.txt` prints the 3 heartbeat timeouts among
"rejected"; they are inconclusive, not rejections, and are reported as such above.

## Reproduced computations (records in `records/repro/`, `REPRO.md`, `NUMBERS.md`)

- Shared supplement: 397/397 entries of `SHA256SUMS` match; no file edited.
- Re-runs of the Paper A scripts reproduce their printed claim: `rankbig.py` for all odd primes q ≤ 31 (q = 31:
  v = 30784, rank₂(N) = 15873, rank₂(A) = 14912, (R) holds), `rankpp.py` (q = 9, 25, 27),
  `d0check.py`, `proof7.py`, `rank2.py`, `exh3.py`, `wt4.py`, `mod4.py`, `ext/gq.py`, `ext/h4.py`,
  `ext/w5.py`, `ext/inter.py`, `ext2/verify_q9.py`, `ext2/check_table_q9.py`, `ext2/polar.py`,
  `ext2/verify4.py`, `ext2/gen_rank.py`, `ext2/fr7.py`, `ext2/mod4pp.py`, `ext2/rankl.py`,
  and `ext2/hemi.py` (with python-sat). Logs and their SHA-256:
  `records/repro/LOG_SHA256SUMS.txt`.
- Independent re-implementations (`checks/independent_q9.py`, `checks/independent_ranks.py`):
  the 3-ovoid is 246 points, every one of the 820 t.i. lines meets it in 3 points, 21/30
  perpendicular counts, hyperbolic-line distribution 351, 815, 1330, 1650, 1330, 815, 351; ranks
  and (R) verified for q = 3, 5, 7, 9, 11, 13, 17, 19; exhaustive 2¹⁶ enumeration at q = 3
  reproduces Example 2.13 exactly; random mod-4 and intersection checks pass for q = 5, 7, 9, 11, 13.
- Nothing failed to reproduce.

## Layers 10–15

- Layer 10: `Bridge.lean`, seven bridge lemmas; gate REQUIRED 21 declarations.
- Layer 11: `check_paper_format.py` anchors 17/17 resolve to declaration lines; `namecheck.py`
  (102 declaration/field names in the tree) reports 0 unknown backticked names.
- Layer 12: `REVIEW_TRIAGE.md`; two independent full-remit reviews (Astra, Opus 5.5) on the same
  frozen revision, with the two-inventory check; all findings dispositioned there; the changed text
  was re-reviewed by both reviewers in successive later rounds; the completed rounds and their dispositions are recorded in REVIEW_TRIAGE.md.
- Layer 13: `LAYER13_BLIND.md`; blind writer gemini-4-argon on a leak-checked 600-word extract,
  8 statements `blind_1`–`blind_8`, type-checked on the compute host (8 sorry warnings, 0 errors);
  pairing and comparison by inspection (timeboxed core); one structural difference recorded
  (the blind structure has unconstrained rank fields and no GQ axioms) and disclosed in PAPER §1.3 and §5.

## Interpretation gap

Kernel acceptance and axiom reports (build and gate) check the proof terms; layers 4–7 are diagnostic
tests of the stated results and proofs (a heartbeat timeout is inconclusive, not a rejection; the linter
is not a proof), and layer 8 is a witness search. None of layers 1–8 shows that the formal statements
mean what the prose says; layers 9–13 narrow this gap without closing it. The Lean form of Theorem 1.1(a)
is unconditional for an abstract GQ; its part (c) (and the weight clause of Lemma 2.14, Theorem 2.7 and
Corollaries 2.8, 2.10, 2.11, 2.24) is conditional on condition (R). The proof of (R) for all odd q is
prose only; part (b) is prose and computation.

## Layers 14 and 15 (2026-12-22)

Run on the final text (`PAPER.md` sha256 `a9a6f232…`). `LAYER14.md` is the restatement audit: every
numbered statement (Theorems 1.1(a)–(c), 1.2, 1.3(a),(b); Lemmas 2.1(a)–(c), 2.2, 2.4, 2.5, 2.6,
2.14, 2.17, 2.18, 3.1, 3.2; Propositions 2.3, 2.12, 2.15, 2.21, 2.23; Theorem 2.7; Corollaries 2.8–2.11,
2.24; Theorems 2.19, 2.20, 2.22; Example 2.13; Remarks 2.16, 2.25–2.27; Conjecture; Theorem 3.3 and
Table 1; §5 record) against its Lean declaration, prose proof, cited source or reproduced computation,
with the arithmetic recomputed (Proposition 2.12 rows against Corollary 2.11, Example 2.13 row sums,
the cardinality values 246/820, the field-reduction values 8..32, q = 3 row 2^15+2^15 = 2^16). `LAYER15_CLAIMS.md`
is the claim-by-claim table from `GATE.md` (REFRAME; 40 rows; `EXISTS-FULL`: C26 [16], C33 [12], C35 [4],
C36 [17]; 13 `EXISTS-PARTIAL`; the rest `NONE-FOUND`; no priority claimed for the rank formulas, [1] and
[22] not read). No mathematical finding; the Lean tree and the paper text are unchanged (the frozen §5
names layers 1–13; adding 14–15 there would be a text edit and a PDF rebuild).
