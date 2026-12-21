**Verdict: minor revision**
The r1 fixes are mostly correct, but r2 introduced a commit-pin inconsistency, mislabelled Theorem 1.1(a), and added a character-kernel argument that is false as written for non-prime q.

**F1 (minor) — §1.2, §5 "Pinned Lean tree", Statement Sheet header.** The title block and the Verification Record give the Lean pin as `fae70f1`. §1.2 ("at the pinned commit `6fcf637`") and §5 ("repository commit `6fcf637`") still give the superseded first pin. The Statement Sheet header says "pin `6fcf637`" and then "commit `fae70f1`" in its first line. The Verification Record also says "battery on commit fae70f1" while pointing to `records/battery_6fcf637/`. Since the r2 change consists precisely of the re-pin after the `Model.lean` comment fix, the pin must be stated consistently. Fix:
- Replace `6fcf637` with `fae70f1` in §1.2, §5 and the Statement Sheet header.
- Add one sentence explaining that the battery directory name reflects the first pin, and that only `Model.lean` changed (comment only).

**F2 (minor) — Theorem 1.1 header label.** The r2 header reads "(a) and (c) Lean conditional on (R)". Part (a) is unconditional in Lean: `sumXP_size_mod4` and `Nf_sumXP` take no `ConditionR` hypothesis. The status table already lists Theorem 1.1(a) as plain "Lean". The header therefore contradicts both the table and the Lean source. Fix: relabel the header as "(a) Lean; (c) Lean conditional on (R); (b) prose via Proposition 2.3, computation for q ≤ 31".

**F3 (minor) — Lemma 2.6 proof, the argument added in r2 that characters of H/Z are trivial on some A_w.** The proof says a character of GF(q)² "is a pair of additive characters whose kernels are GF(q)-hyperplanes". For q = p^k with k > 1, the kernel of a non-trivial additive character of GF(q) is only an F_p-hyperplane, not a GF(q)-subspace. The stated reasoning therefore fails exactly in the prime-power case the revision meant to cover, including q = 9, 25, 27. The conclusion is still true.
- Every character of GF(q)² has the form u ↦ ψ₀(Tr(a·u)) for some a ∈ GF(q)².
- Choose w ≠ 0 with a·w = 0 (the GF(q)-bilinear dot product), which is possible in dimension 2.
- Then the character is trivial on A_w.

Fix: replace the sentence with this trace-form argument.

**Mathematics otherwise:** the corrected Lemma 2.5(c) and the operator computation in 2.5(a) check out. The dimension count (q−1)·q·(q−1)/2 = q(q−1)²/2 is right and consistent with Corollary 2.11 and Proposition 2.12; at q = 3, dim E = 15, rank₂(N) = 25 and rank₂(A) = 16.

**Lean ↔ paper correspondence:** clean apart from F1 and F2. The Statement Sheet entries match the declarations, the extra hypotheses of `no_mod4_c_spread` are disclosed, and the anchor `Model.lean:34` resolves to `gq11`.

**Labelling and verification record:** clean apart from F2. Corollaries 2.8, 2.10, 2.11 and 2.24 are now labelled conditional on (R) consistently in the abstract, §1.2, the text and the table.

**Numbers and the two-inventory check:** clean. The q ≤ 31 table, the computation inventory and the independent-check ranges (q = 3–19 for the ranks; q = 5, 7, 9, 11, 13 for the random checks) agree between §5 and the Verification Record.

**Prior art:** clean. The novelty claim is hedged on the unread [1], and the coverage limits for [4, 8] are stated.

**Consistency and presentation:** see F1.

**Computations:** clean.

**Interpretation gap:** adequately disclosed in §1.3, §5 and §7.