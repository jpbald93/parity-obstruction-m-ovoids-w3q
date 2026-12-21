# LAYER 13 — blind re-formalisation of the formalised core of PaperMOvoidA

Run 2026-12-21 (pin `fae70f1`; the Lean change from `6fcf637` is comment-only). Timeboxed to the formalised core (the eight items in `layer13/blind_extract.txt`).

## Stage 1 — blind text and leak check

`layer13/blind_extract.txt` (about 600 words): the definitions of W(3,q), X_P, N, A, S, ε, m-ovoid,
condition (R), and the statements of Lemma 2.1 (a)–(c), Lemma 2.2, Lemma 2.14, Theorem 2.7,
Corollary 2.8 (non-existence part), Corollary 2.10, Corollary 2.11 (conditional relation) and
Corollary 2.24, with all Lean names, labels and formalisation sentences removed. Leak check
`AFM/tools/blind_leakcheck.py layer13/blind_extract.txt lean/`: 76 declaration names in the tree,
**0 hard hits, 0 soft hits, 0 token/URL hits — PASS**.

## Stage 2 — blind writer

Writer: **gemini-4-argon** (Genspark Gemini proxy, `generateContent`, thinkingBudget 8192), not the
author of the Lean (written by deepseek-v4.1-flash) and not a reviewer of this paper; given only the
extract and told to read nothing else. Prompt `layer13/prompt_blind_argon.txt`; raw reply
`layer13/BLIND_RESTATEMENT_ARGON.raw.md`; timing `layer13/argon_times.txt` (39 s, 5 994 chars).
The Lean block is `records/PaperMOvoidABlind.lean` (139 lines, 8 statements `blind_1`–`blind_8`, each
`:= by sorry`), unedited, type-checked on the compute host: exit 0, 8 `declaration uses sorry`
warnings, 0 errors. It declares its own structure `GQ (s t : ℕ)` with `Point`, `Line`, `inc`,
`collinear`, numerical fields `rank2_N`, `rank2_A`, `dim_scriptS`, `dim_span_X`, and definitions
`X`, `sumMod2X`, `HasParity`, `scriptS`, `epsilon`, `spanX`, `IsMOvoid`, `IsSpread`, `CondR`,
`CondR_st`. It self-reports three ambiguities: v_st = (s+1)(st+1) for the general (s,t) case; parts
(a)–(c) of Lemma 2.1 grouped as a conjunction; (R) explicit in `blind_4`–`blind_8`.

## Stage 3 — pairing (built from the statement sheet, not by the comparer)

| blind | paper item | real declaration(s) |
|---|---|---|
| blind_1 | Lemma 2.1(a),(b),(c) | `chi_XP_mem_Ssub`, `chi_XP_Nf`, `XP_inter_even`, `dim_S`, `spanXP_le_Ssub`, `rankA` |
| blind_2 | Lemma 2.2 | `sumXP_size_mod4`, `Nf_sumXP` |
| blind_3 | Lemma 2.14 | `gq_mod4`, `sumXP_size_mod4`, `ovoid_size` |
| blind_4 | Theorem 2.7 | `gq_mod4`, `odd_ovoid_imp_q_mod4`, `no_odd_ovoid` |
| blind_5 | Corollary 2.8 (non-existence) | `no_odd_ovoid` (m = 3) |
| blind_6 | Corollary 2.10 | `inter_even` |
| blind_7 | Corollary 2.11 (relation) | `rankA_of_rankN` |
| blind_8 | Corollary 2.24 | `no_mod4_c_spread` |

## Stage 4 — comparison (by statement inspection; as in the timeboxed layer-13 record of PaperCLPG3Q)

- blind_1: same three assertions as Lemma 2.1 (X_P ∈ S with ε = 1; |X_P ∩ X_Q| = q−1 or q+1;
  dim S = v − rankN + 1 and dim span{X_P} = rankA). Our Lean proves these from the `GQ` axioms
  (`card_XP`, `line_meets_XP`, `XP_inter_col`, `XP_inter_noncol`); the blind statement assumes the
  rank/dimension values and has no GQ axioms as fields (see the structural difference below).
- blind_2: literally Lemma 2.2; `mod 2` and `mod 4` in ℕ, our `ZMod 2`/`ZMod 4` equalities are
  equivalent statements.
- blind_3: general (s,t) form of Lemma 2.2 and Lemma 2.14 including the ovoid-size consequence
  m(st+1) ≡ s(t+1) (mod 4); same hypotheses (s,t odd, (R) explicit) as `gq_mod4`.
- blind_4: Theorem 2.7 exactly: ∀S ∈ S, |S| ≡ ε(S)(q+1) (mod 4); q ≡ 3 (mod 4) ⇒ no odd m-ovoid.
- blind_5: Corollary 2.8 non-existence for m = 3; a specialisation of `no_odd_ovoid`.
- blind_6: Corollary 2.10; equivalent to `inter_even` (the m-ovoid part follows since an m-ovoid's
  characteristic vector lies in S).
- blind_7: Corollary 2.11 relation: if rank₂(N) = (q³+2q²+q+2)/2 then rank₂(A) = (q³+q+2)/2;
  note the blind statement uses `/` in ℕ (same for all q; our `2 * rankN = ...` avoids division).
- blind_8: Corollary 2.24 with the spread as an existential hypothesis; `no_mod4_c_spread` takes a
  named spread with `Spr.card = q²+1` and each point on a unique line — the same hypothesis
  content. The blind statement omits `x ∈ S` and ε(x)=1 because it does not define S's
  characteristic vector; the intended set is any S with all line intersections equal to c mod 4,
  which is exactly our hypothesis (x ∈ Ssub, Nf x l = 1, line intersection ≡ c).

**Difference found (structural, not mathematical).** The blind writer's `GQ` structure carries
`rank2_N`, `rank2_A`, `dim_scriptS`, `dim_span_X` as unconstrained numeric fields and no incidence
axioms, so its `blind_1`–`blind_8` quantify over arbitrary such carriers; the real `GQ` structure
has the counting axioms as fields and no rank fields. Consequently the blind statements are not
provable as stated (hence `sorry`), while the real ones are. This traces to a deliberate omission
of the GQ axioms in the blind extract (the extract defines W(3,q) in words but does not list the
generalised-quadrangle axioms as hypotheses); it is an AMBIGUITY/ARTEFACT, not a difference in the
mathematical content of any numbered statement. No statement of the paper is contradicted.

## Stage 5 — limits

Timeboxed to the formalised core: Proposition 2.3 and Lemmas 2.4–2.6, the Section 2.6 results and
Theorem 3.3 are not blind-restated (nothing in the paper claims them as Lean). The comparison is by
statement inspection (as in the prior timeboxed record), not by a second compiled comparison file;
the interpretation gap is narrowed, not closed.
