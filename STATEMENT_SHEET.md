# STATEMENT SHEET — PaperMOvoidA (paper ↔ Lean correspondence, pin `fae70f1`)

Pinned tree: `lean/` (commit `fae70f1`; first pin `6fcf637`, only the Model.lean docstring changed, comment only), modules `MOvoidA.Parity`, `MOvoidA.Model`, `MOvoidA.Bridge`.
Every Lean declaration named below exists at the pinned commit; line anchors are in `PAPER.md` §5.

## Formalised (Lean)

`GQ s t` (`Parity.lean:30`): abstract finite generalised quadrangle of order `(s,t)` with `Odd s`,
`Odd t`, incidence, collinearity, the usual counting axioms (`n_ptsOnLine`, `n_linesThrough`,
`unique_line`, `gq_axiom`, `XP_card`, `XP_inter_col`, `XP_inter_noncol`, `line_meets_XP`, `card_pt`,
`card_line`) as fields. `XP P = P⊥ \ {P}`; `linePts l`; `chi A` characteristic function; `supp`, `size`,
`dot`; `Nf`/`Nmap` the line–point incidence map over `ZMod 2`; `Ssub` = vectors with constant line
parity; `spanXP`; `ConditionR : spanXP = Ssub`; `rankA`, `rankN`.

| paper item | Lean declaration | statement |
|---|---|---|
| Lemma 2.1(a) | `chi_XP_Nf` (`Parity.lean:205`), `chi_XP_mem_Ssub` (`Parity.lean:216`); counting field `line_meets_XP` | `Nf (chi (XP P)) l = 1` (from the field `line_meets_XP`); `chi (XP P) ∈ Ssub` |
| Lemma 2.1(b) | `XP_inter_even` (`Parity.lean:144`); counting fields `XP_inter_col`, `XP_inter_noncol` | `P ≠ Q ⇒ Even ((XP P ∩ XP Q).card)` (evenness from the two exact-size fields) |
| dot facts | `dot_chiXP_chiXP`, `dot_eq_card_inter_supp` | `dot (chi A) (chi B) = |A ∩ B| mod 2`; pairwise `XP` rows orthogonal |
| Lemma 2.1(c) | `dim_S` (`Parity.lean:265`), `kerN_le_Ssub` | `finrank Ssub = card Pt − rankN + 1`; `ker Nmap ≤ Ssub` |
| condition (R) | `ConditionR`; `conditionR_of_rank_eq` (`307`), `conditionR_rank_eq` (`315`); `bridge_ConditionR_iff_rank` | `ConditionR ↔ rankA = card Pt − rankN + 1` |
| Lemma 2.2 | `sumXP_size_mod4` (`452`), `Nf_sumXP` (`362`) | for `sumXP T = Σ_{P∈T} chi(XP P)`: `|sumXP T| = |T|·s(t+1)` in `ZMod 4`, `Nf (sumXP T) l = |T|` in `ZMod 2` |
| Lemma 2.14 / Theorem 2.7 | `gq_mod4` (`476`) | if `ConditionR`, `x ∈ Ssub`, `Nf x l = ε` for all `l`, then `∃ T, x = sumXP T ∧ |T| ≡ ε (mod 2) ∧ |x| ≡ |T|·s(t+1) (mod 4)` |
| Theorem 2.7 for W(3,q) | `odd_ovoid_imp_q_mod4` (`537`) | for `G : GQ q q`, `ConditionR`, `m` odd, `IsMOvoid m O`: `q % 4 = 1`; conditional on (R), no Lean instance of W(3,q) |
| `|O| = m(q²+1)` | `ovoid_size` (`523`), `sum_lines_inter_card` | for `G : GQ s t`: `IsMOvoid m O → O.card = m (s t + 1)` |
| Corollary 2.8 / Theorem 1.1(c) | `no_odd_ovoid` (`595`), conditional on (R) | `G : GQ q q`, `ConditionR`, `q % 4 = 3`, `m` odd ⇒ `¬ IsMOvoid m O` |
| Corollary 2.10 | `inter_even` (`602`), conditional on (R) | `ConditionR`, `x y ∈ Ssub` ⇒ `Even ((supp x ∩ supp y).card)` |
| Corollary 2.11 (relation) | `rankA_of_rankN` (`628`), conditional on (R) and the rank formula | `G : GQ q q`, `ConditionR`, `2·rankN = q³ + 2q² + q + 2` ⇒ `2·rankA = q³ + q + 2` |
| Corollary 2.24 | `no_mod4_c_spread` (`668`), conditional on (R) | `G : GQ q q`, `ConditionR`, `q % 4 = 3`, a spread `Spr` (`Spr.card = q²+1`, each point on a unique line), `x ∈ Ssub` with line parity 1, `c` odd, all line intersections ≡ `c` (mod 4) ⇒ `False` |
| Lemma 2.14 (s,t) | `sumXP_size_mod4` (first clause); `gq_mod4` (second clause, conditional on (R)) | general `s, t` parameters |
| layer 10 | `Bridge.lean` seven lemmas | `bridge_XP`, `bridge_mem_Ssub`, `bridge_Nmap_apply`, `bridge_sumXP_apply`, `bridge_IsMOvoid`, `bridge_ConditionR_iff_rank`, `bridge_dot_eq` |
| non-vacuity | `Model.gq11` (`Model.lean:34`) | `GQ 1 1` model on `Fin 4` (C₄); `odd_one`; no `ConditionR` proof for `gq11` |

## Not formalised

Proposition 2.3 and Lemmas 2.4–2.6 (Heisenberg group proof of (R)); Lemma 2.5 representation theory;
Lemma 2.17, Lemma 2.18, Theorem 2.19, Theorem 2.20 (cited [16]), Theorem 2.22, Proposition 2.23;
Lemma 3.1 (cited [4]), Lemma 3.2 (cited [17]); all numerical values of Propositions 2.12, 2.15, 2.21,
2.23, Example 2.13, Remark 2.25, Remark 2.26, Remark 2.27; Theorem 3.3 (reproduced computation);
Theorem 1.2, Theorem 1.3 (as above); open problems.

## Status labels used in the paper

Lean; Lean conditional on (R); reproduced computation; cited; prose; open.
