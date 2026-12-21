**Verdict: minor revision**

The mathematics checks out. The issues are a misprinted dimension formula in the proof of Lemma 2.6, several Lean labels that claim more than the Lean statements prove, a false comment in `Model.lean`, and some scoping and format slips.

**F1 (major) — §1.1 Theorem 1.1 label, §5 status table, row "Theorem 1.1(b)".**
- The label "Lean cond. (`gq_mod4` under `ConditionR`)" is circular.
- `ConditionR : spanXP = Ssub` *is* statement (b): "every element of S is such a sum".
- A Lean proof "of (b) conditional on (R)" is therefore a proof of (b) from (b).
- Fix: label 1.1(b) as "prose (Proposition 2.3); computation for q ≤ 31". Restrict the "Lean, conditional on (R)" header of Theorem 1.1 to parts (a) and (c).

**F2 (major) — §1.2, Lemma 2.1 label, §5 table.**
- Lemma 2.1 is labelled "(Lean)", but its geometric content is assumed in Lean, not proved.
  - The exact intersection sizes q−1 / q+1 of 2.1(b) are the structure fields `XP_inter_col` and `XP_inter_noncol`.
  - The fact in 2.1(a) that a line meets X_P in q or 1 points is the field `line_meets_XP`.
  - `XP_inter_even` only derives evenness from these axioms.
- No Lean object instantiates W(3,q). So `no_odd_ovoid` is a theorem about abstract `GQ q q`. Its application to W(3,7) also needs a W(3,q) model satisfying all the fields, and that model is not in Lean.
- Fix:
  - State that the GQ counting facts of Lemma 2.1(a),(b) are axioms of `GQ`, and that Lean proves only the GF(2) consequences.
  - State that no Lean instance of W(3,q) is given.
  - Relabel Lemma 2.1(a),(b) "prose (geometry); Lean consequences from axioms".

**F3 (major) — Corollary 2.10, 2.8 and 2.24 labels; abstract.**
- Corollary 2.10 is labelled "(Lean)", but `inter_even` takes `hR : G.ConditionR`.
- Corollary 2.24's label, "Lean, with the spread as a hypothesis", omits `ConditionR`, which `no_mod4_c_spread` also assumes.
- Corollary 2.8's "Lean: the non-existence part" likewise omits (R).
- The abstract lists "Corollaries 2.8, 2.10, 2.11, 2.24" as formalised. Only Theorem 2.7 is flagged as conditional there.
- Fix: label all four "Lean cond. (R)" in the abstract, §1.2, the text and the §5 table.

**F4 (minor) — Corollary 2.11, abstract, §1.2.**
- `rankA_of_rankN` is the arithmetic step 2·rankN = … ⇒ 2·rankA = … under (R). It does not prove either rank formula.
- Saying in the abstract that "Corollary 2.11" is formalised overstates this.
- Fix: write "the rank relation in Corollary 2.11 (Lean cond.); the formulas are prose (Lemma 2.6) and computation."

**F5 (minor) — Lean `Model.lean` docstring.**
- The docstring says "also that condition (R) is satisfiable: the model `gq11` below satisfies `ConditionR`."
- No such proof exists. VERIFICATION.md says "a Lean proof of `ConditionR` for `gq11` is not included".
- `gq11` has order (1,1), so it cannot exercise the q ≡ 3 (mod 4) theorems in any case.
- Fix: delete the claim or add the proof. The paper's §5 wording is already correct.

**F6 (minor) — Lemma 2.6, last line.**
- "Finally dim D₀ = (q−1) · q · q − (q+1)/2" is wrong as printed.
- Each of the q−1 summands contributes q·(q − (q+1)/2) = q(q−1)/2.
- Fix: write "(q−1)·q·(q − (q+1)/2) = q(q−1)²/2", which matches the lemma statement and Corollary 2.11.

**F7 (minor) — Lemma 2.5(c).**
- "the element Π_{u ∈ GF(q)²} (0, u) acts as Π" uses Π for a product, while the proof computes a sum.
- Fix: write Σ_{u} (0,u).
- The same symbol Π is reused for the operator f ↦ f(−t). Rename that operator, e.g. to J.

**F8 (minor) — Theorem 2.19 proof.**
- "Everything else is in the hypothesis on the rank, which is known" is out of place: the rank is a hypothesis of the theorem.
- Fix: delete the sentence, or move "known by Theorem 2.20" to Theorem 2.22.

**F9 (minor) — §3 proof of Theorem 3.3.**
- `independent_q9.py` is said to parse h and Table 1 "from the LaTeX source", but the paper is Markdown.
- Fix: say which source file is parsed.

**F10 (minor) — §5 build and Layer 13.**
- §5 says "`lake build` (default target)", but VERIFICATION.md records `lake build MOvoidA`. Align the two.
- The Layer-13 structural difference is not disclosed in the paper. VERIFICATION.md records it: "the blind structure has unconstrained rank fields and no GQ axioms".
- That difference bears directly on F2. Fix: state it in §1.3 and §5.

**F11 (minor) — §6 novelty and coverage.**
- "first time the parity obstruction is proved" and the novelty of "the symbol-free proof of condition (R)" are too strong. The paper itself says (R) may be in [1], which was not read.
- §6 says the [4] and [8] full texts "were not opened". Yet the paper cites [4, Theorem 4.3] and [4, Section 9] as specific results, and the gate marked [4] Thm 4.3 EXISTS-FULL. These are inconsistent.
- Fix:
  - Write "to our knowledge, and subject to [1]".
  - Reconcile the gate verdict with the coverage statement.
  - Drop "symbol-free", which is undefined.

**F12 (minor) — §6 table numbering.**
- "Table 1 gives the overlap" collides with Table 1 of §3.
- Fix: renumber, or refer to it as "the overlap table".

**F13 (minor) — house format.**
- The header carries a version token: "Draft v1 — 2026-12-21".
- American spelling "generalized quadrangle" appears in running text in §5 and §7. Lean identifiers are excepted.
- Fix: remove the version token and use "generalised".

**Checked, no issue found:**
- **Mathematics:** Lemmas 2.1, 2.2, 2.4, 2.17, 2.18; Theorems 2.7, 2.19, 2.22.
- **Rank formulas:** Corollary 2.11 against all columns of the Proposition 2.12 table.
- **Example 2.13:** row sums 2¹⁵ each; 45 hyperbolic pairs.
- **Proposition 2.15 and 2.21:** g+1 values (Q⁻(5,q): 22, 106, 302; H(4,9): 550).
- **W(7,3) and Q⁻(9,3) parameters:** v, k, f, g and v−g = 1681, 7381; λ, μ = 362, 364.
- **Remarks:** Remark 2.26 congruences; Remark 2.27 identity.
- **Lemma 3.2:** argument as recalled.
- **Theorem 3.3 counts:** 246 = 3·82; 21/30 perpendicular counts; the hyperbolic distribution sums to 6642; 172 orbit unknowns.
- **Records:** Layer counts and 16 anchors match VERIFICATION.md. Cross-references resolve.