# A parity obstruction for m-ovoids of W(3,q), q odd, and a 3-ovoid of W(3,9), with a Lean 4 core

*Final version, 2026-12-21. House format of the author's manuscript of 20 December 2026. Prior-art gate, supplement reproduction, Lean battery (layers 1–9), two independent full-remit reviews (layer 12) and blind re-formalisation (layer 13) applied. The Lean pin is `fae70f1`; the deposit is pinned by its SHA256SUMS.*

## Abstract

An m-ovoid of the symplectic generalised quadrangle W(3,q) is a set of points meeting every totally isotropic line in exactly m points. For q odd, m-ovoids are known for every even m and for m = (q+1)/2; it was asked whether a 3-ovoid exists for some q > 5. We show that W(3,q) has no m-ovoid with m odd when q ≡ 3 (mod 4); in particular W(3,7) has no 3-ovoid. The proof counts mod 4: a sum modulo 2 of an odd number of the sets P⊥ \\ {P} has q+1 (mod 4) points, an m-ovoid with m odd has 2 (mod 4) points, and every set meeting all totally isotropic lines with the same parity is a sum of such sets, the number of summands having its line parity. The last statement is proved with the group algebra over GF(2) of the Heisenberg group of order q³ and confirmed for odd prime powers q ≤ 31 by two GF(2)-ranks. The linear-algebra core is formalised in Lean 4: Lemmas 2.1 and 2.2 and the given-sum clause of Lemma 2.14 unconditionally (with Lemma 2.1's counts as axioms), and the weight clause of Lemma 2.14, Theorem 2.7, Corollary 2.8 (non-existence), Corollary 2.10 (intersection), the relation in Corollary 2.11 (given the rank formula) and Corollary 2.24 (with a spread) conditional on condition (R); no Lean instance of W(3,q) is constructed. Two m-ovoids meet evenly and the incidence and collinearity matrices have ranks (q³+2q²+q+2)/2 and (q³+q+2)/2. For n even and q ≡ 3 (mod 4), W(2n−1,q) has no m-ovoid with m odd (via Pantangi–Sin); for elliptic quadrics the same argument gives the 2-part of the Gavrilyuk–Metsch–Pavese modular equality. At q = 9 there is a 3-ovoid of W(3,9), found by computer and verified. So W(3,9) has non-trivial m-ovoids exactly for 2 ≤ m ≤ 8.

## 1. Introduction

### 1.1 The theorem

Let q be a prime power and let W(3,q) be the generalised quadrangle of the points of PG(3,q) and the lines that are totally isotropic (t.i.) for a non-degenerate alternating form B on V = GF(q)⁴. An *m-ovoid* of W(3,q) is a set O of points meeting every t.i. line in exactly m points; then |O| = m(q²+1). The notion is due to Thas [21]; m-ovoids and tight sets are the two kinds of intriguing sets of a generalised quadrangle [4, 3]. The complement of an m-ovoid is a (q+1−m)-ovoid; the empty set and the whole point set are the trivial m-ovoids (m = 0 and m = q+1).

For q even, W(3,q) has ovoids and m-ovoids for every m [8]. For q odd there is no ovoid (m = 1) [17, 3.4.1], the point set can be partitioned into 2-ovoids, so that m-ovoids exist for every even m [4], and there are (q+1)/2-ovoids [8, 4]. For odd m with 3 ≤ m ≤ q−2 and m ≠ (q+1)/2 nothing seemed to be known. Bamberg, Law and Penttila observe that the 3-ovoids of W(3,5) are duals of hemisystems of Q(4,5), ask whether there is a 3-ovoid of W(3,q) for an odd prime power q > 5 [4, Section 9]. Feng, Wang and Xiang describe the existence problem for m ≥ 2 as wide open [11], and the later papers we read [11, 9, 5] report no m-ovoid of W(3,q), q odd, with m odd and m ≠ (q+1)/2. So the open values were the odd m with 3 ≤ m ≤ q−2 and m ≠ (q+1)/2, and the smallest case was m = 3 (equivalently m = 5) in W(3,7). Section 6 says what our search of the literature covered.

Our first result settles this case. For a point P, the set P⊥ \\ {P} consists of the q(q+1) points collinear with P and different from P.

Let q be an odd prime power, and let S be the family of all sets S of points of W(3,q) for which the numbers |ℓ ∩ S|, ℓ a t.i. line, all have the same parity ε(S) ∈ {0, 1}.

**Theorem 1.1** (*parity obstruction; (a) Lean; (c) Lean conditional on (R); (b) prose via Proposition 2.3, computation for q ≤ 31*). (a) If S is the sum modulo 2 of the sets P⊥ \\ {P}, P ∈ T, where T is a set of t points, then S ∈ S, ε(S) ≡ t (mod 2) and |S| ≡ t(q+1) (mod 4). (b) Every element of S is such a sum. Hence |S| ≡ ε(S)(q+1) (mod 4) for all S ∈ S. (c) If q ≡ 3 (mod 4), then W(3,q) has no m-ovoid with m odd. In particular W(3,7) has no 3-ovoid.

For q = 3 the conclusion of (c) is known [3]. Theorem 1.1 answers the existential question of [4, Section 9] in the negative for all q ≡ 3 (mod 4): a 3-ovoid of W(3,q) can exist only if q ≡ 1 (mod 4). We could not check the published wording of [4, Section 9] against the draft's paraphrase; the unambiguous facts are that q = 9 answers the existential question for odd q > 5 and that q ≡ 3 (mod 4) is excluded. Part (b) is the equality rank₂(A) = (q+1)(q²+1) − rank₂(N) + 1 for the collinearity matrix A and the point–line incidence matrix N of W(3,q) (condition (R) of Section 2). We prove it for all odd q (Proposition 2.3), and we also verified it by computing the two ranks for every odd prime power q ≤ 31 (Proposition 2.12); so for q ≤ 31, and in particular for W(3,7), part (c) does not depend on the proof of (b). Bagchi, Brouwer and Wilbrink [1] study the binary codes spanned by the lines and by the point neighbourhoods of this quadrangle; from its title and abstract its dimensions may be those of Corollary 2.11, but we have not been able to read that paper, and (b) may be contained in it. Sin and Xiang [22] treat the binary incidence code of W(3,q) in deriving the dimensions of certain LDPC codes; we did not read it either, and it may contain rank₂(N). The rank of A over GF(2) is also among the results of Pantangi and Sin on the Smith normal forms of the collinearity matrices of polar spaces [16], which gives rank₂(A); with [1] (if it gives rank₂(N) or the dimensions) it would give (b); our proof is independent of both. For q ≡ 1 (mod 4) the argument gives nothing, as it must, because then (q+1)/2 is odd. So Theorem 1.1 leaves undecided the odd m with 3 ≤ m ≤ q−2 and m ≠ (q+1)/2 for q ≡ 1 (mod 4). In the smallest such case the answer is positive.

**Theorem 1.2** (*computer-assisted; 3-ovoid reproduced computation; other cases by complement, [4], [8] and Lemma 3.2*). The generalised quadrangle W(3,9) has a 3-ovoid, and hence a 7-ovoid. It has an m-ovoid if and only if m ∈ {0, 2, 3, 4, 5, 6, 7, 8, 10}.

This is Theorem 3.3, where the set is written down: it is the union of six points of a hyperbolic line and of 48 orbits of an element of order 5 that fixes this line pointwise. It was found by a search that prescribed such an element. That the set is a 3-ovoid does not depend on the search: a short separate program builds W(3,9) from the definitions and checks that every t.i. line contains exactly three points of the set; a second, independent program written for this verification and a third, `check_table_q9.py`, which rebuilds the set from the printed matrix and table, agree. Together, Theorems 1.1 and 1.2 answer the question of [4, Section 9]: there is a 3-ovoid of W(3,q) for an odd prime power q > 5, namely for q = 9, and there is none when q ≡ 3 (mod 4). We could not check the published wording of [4, Section 9]; the unambiguous facts are that q = 9 answers the existential question for odd q > 5 and that q ≡ 3 (mod 4) is excluded. We did not find a 3-ovoid of W(3,9) in the literature. The example is studied further in the companion paper [2]. There it is shown, by computer, that up to equivalence W(3,9) has exactly six 3-ovoids with an automorphism of order 5; a 5-ovoid of W(3,13) and a 7-ovoid of W(3,17) are given; and it is studied which collineations can stabilise an m-ovoid with m odd. The smallest open case is now a 3-ovoid of W(3,13).

The non-existence statement is not special to rank 2. In a polar space an m-ovoid is a set of points meeting every generator (maximal totally isotropic subspace) in m points [3].

**Theorem 1.3** (*even rank; prose, depends on [16]*). Let n ≥ 2 be even and q an odd prime power. (a) If q ≡ 3 (mod 4), then the symplectic polar space W(2n−1,q) has no m-ovoid with m odd. (b) Any two m-ovoids of W(2n−1,q) meet in an even number of points.

This is Theorem 2.22. For n even a generator has an even number of points, so the parity of m is not changed by taking complements; for n odd it is, so no blanket prohibition on odd m is possible and part (b) is not addressed there. The proof has two ingredients. The first is the theorem of Pantangi and Sin that the collinearity matrix A of W(2n−1,q), n even, has rank g+1 over GF(2), where g is the multiplicity of the negative eigenvalue [16]; it implies that the characteristic vector of an m-ovoid is Mt for a vector t with odd denominators, where M = A − (q^{n−1} − 1)I. The second is the remark that M is symmetric with even diagonal, so that t · Mt is even. For n = 2 this is a second proof of Theorem 1.1(c), in which part (b) of that theorem is replaced by the case n = 2 of [16]. For the elliptic quadrics Q<sup>−</sup>(2n+1,q) of even rank the same argument gives the 2-part of the modular equality of Gavrilyuk, Metsch and Pavese [12], so there it gives nothing new, and Theorem 1.3 can be seen as the statement of that kind for symplectic spaces (Remark 2.26). By field reduction W(7,q) has m-ovoids for some even m (Remark 2.25), so the theorem is not empty. We found no statement of this kind for symplectic spaces in [3, 11, 9, 5, 12]; as for Theorem 1.1, the argument is short and may be known to specialists.

Section 2 also contains some consequences that hold for all odd q: any two m-ovoids of W(3,q) meet in an even number of points (Corollary 2.10), the ranks over GF(2) of N and A are as stated in Corollary 2.11, and the statement for sets of lines of Q(4,q) is Corollary 2.9. We also report what the same method gives for the other classical generalised quadrangles of odd order (Proposition 2.15): condition (R) holds, in the cases computed, for Q<sup>−</sup>(5,q) and H(4,q²), where it yields nothing beyond known results, and fails for Q(4,q), H(3,q²) and the dual of H(4,q²).

The obstruction was found by computer. Searches for a 3-ovoid of W(3,7) had not decided this case, and the contradiction appeared when the conditions |ℓ ∩ O| ≡ m (mod 4) were tested by linear algebra over GF(2) (Section 5); the proof was obtained by looking for the reason.

### 1.2 What is formalised

The Lean 4 development (Lean 4.25.0, Mathlib v4.25.0) is in `Parity.lean`, `Model.lean` and `Bridge.lean` at the pinned commit `fae70f1`. It formalises the linear-algebraic part of Section 2 for an abstract finite generalised quadrangle of order (s,t) with s,t odd, with the standard incidence and counting axioms as structure fields (`GQ`, `Parity.lean:30`):

- **Lemma 2.1(a), (b)**: the geometric counts (a line meets X_P in q or 1 points; |X_P ∩ X_Q| = q−1 or q+1) are the structure fields `line_meets_XP`, `XP_inter_col`, `XP_inter_noncol` of `GQ`; from them Lean proves the GF(2) consequences `chi_XP_Nf` (`Parity.lean:205`), `chi_XP_mem_Ssub` (`Parity.lean:216`) and `XP_inter_even` (`Parity.lean:144`). **Lemma 2.1(c)**: `dim_S` (`Parity.lean:265`), with `conditionR_of_rank_eq` (`Parity.lean:307`) and `conditionR_rank_eq` (`Parity.lean:315`) giving the equivalence between condition (R) and the rank identity.
- **Lemma 2.2** and the general (s,t) form Lemma 2.14 (given-sum clause unconditional; weight clause conditional on (R)): `sumXP_size_mod4` (`Parity.lean:452`), parity `Nf_sumXP` (`Parity.lean:362`), `gq_mod4` (`Parity.lean:476`).
- **Theorem 2.7** conditional on condition (R): `odd_ovoid_imp_q_mod4` (`Parity.lean:537`) and `no_odd_ovoid` (`Parity.lean:595`), with `ovoid_size` (`Parity.lean:523`). `gq_mod4` (`Parity.lean:476`) is the conditional wrapper of Lemma 2.2 and of the representation of any x ∈ S as a sum of sets X_P; it does not prove Theorem 1.1(b), which is Proposition 2.3 (prose).
- **Corollary 2.8** (conditional on (R), non-existence part): `no_odd_ovoid` (`Parity.lean:595`); existence is cited [4]. **Corollary 2.10** (conditional on (R)): `inter_even` (`Parity.lean:602`) gives that |S ∩ S′| is even; the doubly-even-code corollary also uses the weight rule. **Corollary 2.11** (conditional on (R) and the rank formula): `rankA_of_rankN` (`Parity.lean:628`) derives 2·rankA from 2·rankN; both formulas are proved in the prose proof of Corollary 2.11; rank₂(A) is also in [16]; both may be in [1] or [22]; and the values are reproduced computation. **Corollary 2.24** (conditional on (R), with a spread and its cardinality as hypotheses): `no_mod4_c_spread` (`Parity.lean:668`); its Lean statement also takes `x ∈ Ssub` and line parity 1 explicitly (these follow informally from the line-count hypotheses).
- `Model.lean:34` exhibits `gq11 : GQ 1 1` (the quadrangle C₄ on `Fin 4`), witnessing that the axioms of `GQ 1 1` are satisfiable; no Lean proof of `ConditionR` for `gq11` is given (and order (1,1) does not exercise the parity theorems). No Lean object instantiates W(3,q): the formal theorems concern an abstract `GQ q q`. `Bridge.lean` supplies the layer-10 definition bridges (`bridge_XP`, `bridge_mem_Ssub`, `bridge_Nmap_apply`, `bridge_sumXP_apply`, `bridge_IsMOvoid`, `bridge_ConditionR_iff_rank`, `bridge_dot_eq`); they connect the local definitions to each other and to the prose notions, not to a finite-field model.

The paper's symplectic theorem is unconditional; its Lean form is conditional on condition (R), because the proof of Proposition 2.3—that (R) holds for every odd prime power—is a hand proof through the Heisenberg group and is **not** formalised. For q ≤ 31 the hypothesis (R) is discharged by explicit GF(2) rank computations (Proposition 2.12), which are reproduced computations, not Lean.

### 1.3 What is not formalised and what is not claimed

Not formalised: no Lean instance of W(3,q) is constructed (the formal theorems are about an abstract `GQ q q` with the GQ axioms); Proposition 2.3 and Lemmas 2.4–2.6 (the Heisenberg-group proof of (R)); Theorem 1.3 / Theorem 2.22 and Section 2.6 (weighted ovoids, saturation, the congruence of Theorem 2.19), which depend on the Pantangi–Sin rank theorem [16], with the exception of Corollary 2.24, formalised conditional on (R) and a spread; the numerical contents of Proposition 2.12, Example 2.13, Proposition 2.15, Proposition 2.21 and Proposition 2.23; and Lemma 3.1, Lemma 3.2 and Theorem 3.3. The last are cited or computer-checked as labelled. In the Lean form of the parity theorem, part (a) is unconditional for an abstract `GQ` (given its counting fields) and part (c) is conditional on (R); part (b) is prose and computation, and the paper's proof of (R) for all odd q is prose only. Layers 1–9 of the Lean battery do not show that the formal statement means what the prose says; the definition bridges (layer 10), the name anchors (layer 11), independent review (layer 12) and the blind re-formalisation (layer 13, timeboxed to the formalised core) narrow this interpretation gap but do not close it. The blind writer worked from a prose extract without the GQ axioms; its structure has unconstrained rank fields and no counting axioms, so the comparison of statement formulations was by inspection, not independent proof verification. No priority is claimed over the rank formulas (both proved in Corollary 2.11, rank₂(A) also in [16], both may be in [1] or [22]) or over the known Lemma 3.1, Lemma 3.2 and Theorem 2.20.

## 2. The parity obstruction

The proof of Theorem 1.1 in Sections 2.1–2.3 uses only the definition of W(3,q): a point P is collinear with the points of the plane P⊥, the t.i. lines through P are the q+1 lines through P in P⊥, and ℓ⊥ = ℓ for a t.i. line ℓ.

### 2.1 Sets with one parity

Let q be an odd prime power and v = (q+1)(q²+1). For a point P put X_P = P⊥ \\ {P}, the set of the q(q+1) points collinear with P and different from P. Let N be the incidence matrix of the t.i. lines (rows) and the points (columns) of W(3,q), and A the adjacency matrix of the collinearity graph, whose rows are the characteristic vectors of the sets X_P; rank₂ is the rank over GF(2). We identify a set of points with its characteristic vector in GF(2)<sup>v</sup>, so that the sum of two sets is their symmetric difference. Let S be the family of all point sets S for which |ℓ ∩ S| has the same parity ε(S) for all t.i. lines ℓ. It is a subspace of GF(2)<sup>v</sup>, and ε is a linear form on it. An m-ovoid lies in S and has ε ≡ m (mod 2).

**Lemma 2.1** (*Lean: the GF(2) consequences below, from the GQ counting axioms; the geometric counts in (a), (b) are structure fields*). (a) X_P ∈ S and ε(X_P) = 1. (b) For P ≠ Q, |X_P ∩ X_Q| = q−1 if P and Q are collinear, and q+1 otherwise. (c) dim S = v − rank₂(N) + 1, and the sets X_P span a subspace of S of dimension rank₂(A).

*Proof.* (a) A t.i. line through P lies in P⊥ and meets X_P in q points. A t.i. line ℓ not through P is not contained in P⊥, because ℓ⊥ = ℓ; so it meets the plane P⊥ in one point, which is not P. (b) P⊥ ∩ Q⊥ is a line, with q+1 points. It contains P if and only if P ∈ Q⊥, and Q if and only if Q ∈ P⊥; so it contains both P and Q if they are collinear, and neither of them otherwise. (c) The sets with ε = 0 form the kernel of N over GF(2), of dimension v − rank₂(N), and by (a) there are sets with ε = 1. *q.e.d.*

**Lemma 2.2** (*Lean*). Let T be a set of t points and S = Σ_{P ∈ T} X_P, the sum being taken modulo 2. Then ε(S) ≡ t (mod 2) and |S| ≡ t(q+1) (mod 4).

*Proof.* The first statement follows from Lemma 2.1(a). A point lying in exactly j of the sets X_P, P ∈ T, lies in S if and only if j is odd, and (1/2)(1 − (−1)<sup>j</sup>) = Σ_{i ≥ 1} (−2)^{i−1} C(j,i) ≡ j − 2 C(j,2) (mod 4). Summing over all points,

```text
|S| ≡ Σ_{P ∈ T} |X_P| − 2 Σ_{{P,Q} ⊆ T} |X_P ∩ X_Q|   (mod 4).
```

By Lemma 2.1(b) every |X_P ∩ X_Q| is even, so the second term is 0 modulo 4, and |X_P| = q(q+1) ≡ q+1 (mod 4) because q² − 1 ≡ 0 (mod 8). *q.e.d.*

Since q+1 is even, t(q+1) modulo 4 depends only on the parity of t. So the sets that are sums of sets X_P obey a rule: their size is 0 modulo 4 if ε = 0, and q+1 modulo 4 if ε = 1. An m-ovoid has m(q²+1) ≡ 2m (mod 4) points. For m even this agrees with the rule. For m odd it agrees if and only if q ≡ 1 (mod 4). What remains is to show that the rule applies to all of S.

### 2.2 The sets X_P span S

Consider the condition

```text
(R)    rank₂(A) = v − rank₂(N) + 1.
```

By Lemma 2.1(c) it says that the sets X_P span S: every set of points that meets all t.i. lines with the same parity is a sum modulo 2 of sets X_P. The equivalence of (R) with the equality of the two subspaces is `conditionR_of_rank_eq` and `conditionR_rank_eq` in Lean.

**Proposition 2.3** (*prose; the finite-rank consequence is Lean as a hypothesis*). Condition (R) holds for every odd prime power q.

For the proof fix a point P₀, put π = P₀⊥, and call the q³ points outside π *affine*. Let D₀ be the family of all sets of affine points that meet every t.i. line in an even number of points. Then D₀ ⊆ S. The proof has two steps. Lemma 2.4 moves an arbitrary element of S into D₀ by adding sets X_R; this is plane geometry in π. Lemma 2.6 shows that D₀ itself is spanned by sums of two sets X_R; here the affine points are identified with a Heisenberg group, whose group algebra over GF(2) is semisimple. Proposition 2.3 follows from the two lemmas and Lemma 2.1(a).

**Lemma 2.4** (*prose*). For every S ∈ S there are points R₁, …, R_k with S + X_{R₁} + ⋯ + X_{R_k} ∈ D₀.

*Proof.* The t.i. lines in π are the q+1 lines through P₀. Let U be the span over GF(2) of the q² lines of π not through P₀. We claim that U consists of all W ⊆ π \\ {P₀} for which the numbers |W ∩ m|, m a line through P₀, have the same parity. Every element of U has this property, since a line not through P₀ meets each m in one point. Conversely, the sum of all lines not through P₀ is π \\ {P₀}, because a point other than P₀ lies on q of them; and for R ≠ P₀ the sum of the q lines through R other than RP₀ is (π \\ RP₀) ∪ {R}. Adding the two, we get RP₀ \\ {P₀, R} ∈ U, and adding two sets of this form, {R, R′} ∈ U whenever P₀, R, R′ are collinear. So U contains every W with all |W ∩ m| even, and then, adding one line not through P₀, every W with all |W ∩ m| odd.

If R is affine, then P₀ ∉ X_R and X_R ∩ π = R⊥ ∩ π = λ⊥, where λ = P₀R; this is a line of π not through P₀, and every line μ of π not through P₀ arises in this way, from the q affine points of μ⊥. If Q ∈ π \\ {P₀}, then X_Q ∩ π = P₀Q \\ {Q}. Let S ∈ S. The lines m through P₀ in π are t.i., so W = (S ∩ π) \\ {P₀} has all |W ∩ m| of the same parity and is a sum of lines μ of π not through P₀. Adding to S one set X_R with R⊥ ∩ π = μ for each of these lines, we get S₁ ∈ S with S₁ ∩ π ⊆ {P₀}. If P₀ ∈ S₁, take Q ∈ π \\ {P₀}; then (S₁ + X_Q) ∩ π = P₀Q \\ {P₀, Q} has q−1 points on one line through P₀ and none on the others, and it is removed in the same way. So we reach Y ∈ S with Y ∩ π = ∅. The lines through P₀ lie in π, hence ε(Y) = 0 and Y ∈ D₀. *q.e.d.*

For the second step we need the modules of a Heisenberg group in characteristic 2. Let H be the group on GF(q) × GF(q)² with product

```text
(a, u)(a′, u′) = (a + a′ + ω(u, u′), u + u′),    ω(u, u′) = u₁u′₂ − u₂u′₁.
```

It has order q³, and its centre is Z = {(a, 0)}. Let K be an algebraically closed field of characteristic 2. For a non-trivial character ψ : GF(q) → K* of the additive group of GF(q) let V_ψ be the space of functions f : GF(q) → K, with

```text
((a, (x, ξ))f)(t) = ψ(a + ξ(2t + x)) f(t + x).      (1)
```

**Lemma 2.5** (*prose; standard representation theory*). (a) Formula (1) makes V_ψ a KH-module on which (a, 0) ∈ Z acts as the scalar ψ(a). (b) The algebra KH is the direct sum of K[H/Z] and of the q−1 algebras End(V_ψ), ψ ≠ 1; an element of KH acts on the first summand through H → H/Z and on End(V_ψ) through its action on V_ψ. The ideal I generated by the elements 1 + z, z ∈ Z, is the sum of the End(V_ψ). (c) On V_ψ the sum Σ_{u ∈ GF(q)²} (0, u) acts as J, where (Jf)(t) = f(−t).

*Proof.* (a) Write ρ(g) for the operator of g. For u = (x, ξ) and u′ = (x′, ξ′) both ρ(0, u)ρ(0, u′)f and ρ(ω(u, u′), u + u′)f send t to ψ(2tξ + 2tξ′ + xξ + 2xξ′ + x′ξ′) f(t + x + x′), and ρ(a, u) = ψ(a)ρ(0, u). (c) Σ_{x,ξ} (ρ(0, (x, ξ))f)(t) = Σ_x f(t + x) Σ_ξ ψ(ξ(2t + x)) = q f(−t), because the inner sum is q if x = −2t and 0 otherwise; and q = 1 in K. (b) Since |Z| = q is odd, KZ is the direct sum of its q one-dimensional ideals Ke_ψ, e_ψ = Σ_a ψ(−a)(a, 0), one for each character ψ of Z, and KH = ⊕_ψ KHe_ψ with dim KHe_ψ = q². The summand for ψ = 1 is K[H/Z], and the others together form the ideal generated by the 1 + z. For ψ ≠ 1 the summand KHe_ψ acts on V_ψ by (a), and it is spanned by the q² elements (0, u)e_ψ. The operator ρ(0, (x, ξ)) has trace 0 if x ≠ 0 and trace Σ_t ψ(2ξt), which is q for ξ = 0 and 0 otherwise, if x = 0. So ρ(0, u)ρ(0, u′)<sup>−</sup>¹ has trace q ≠ 0 if u = u′ and trace 0 otherwise. Hence the q² operators ρ(0, u) are linearly independent, and KHe_ψ → End(V_ψ) is an isomorphism. *q.e.d.*

**Lemma 2.6** (*prose*). D₀ is spanned by the sets X_R + X_{R′}, where R and R′ are affine points on a common line through P₀. Its dimension is q(q−1)²/2.

*Proof.* Take coordinates with B(x, y) = x₀y₁ − x₁y₀ + x₂y₃ − x₃y₂ and P₀ = ⟨(1, 0, 0, 0)⟩. The affine points are the points [a; u] = ⟨(a, 1, u₁, u₂)⟩, a ∈ GF(q), u ∈ GF(q)², and [a; u], [a′; u′] are collinear if and only if a′ − a = ω(u, u′). We identify [a; u] with the element (a, u) of the group H above. For w ≠ 0 let A_w = {(0, tw) : t ∈ GF(q)}, a subgroup that depends only on the direction of w; there are q+1 of them. The points of a coset gA_w are g(0, tw) = (a + tω(u, w), u + tw) for g = (a, u), and any two of them are collinear. A set of pairwise collinear points lies on one line, so the cosets gA_w are the affine parts of the q+1 t.i. lines through g, and the affine parts of the t.i. lines not through P₀ are exactly the cosets gA_w. Two affine points g, g′ lie on a line through P₀ if and only if g′ = gz with z ∈ Z.

We compute in the group algebra GF(2)H, a set of affine points being the sum of its elements; for a subgroup A put Ā = Σ_{s ∈ A} s. The coefficient of g in yĀ_w is |y ∩ gA_w| modulo 2, so D₀ = {y : yĀ_w = 0 for all w}. The affine points collinear with g form the set Σ_w (gĀ_w + g) = gτ with τ = Σ_w Ā_w, the number of directions being even. Every u ≠ 0 lies in exactly one A_w, and the identity lies in all q+1 of them, so τ = 1 + Σ_{u ∈ GF(q)²} (0, u). If g′ = gz with z ∈ Z, then X_g ∩ π = X_{g′} ∩ π by the proof of Lemma 2.4, hence X_g + X_{g′} = g(1 + z)τ. Let G₀ be the span of these elements. Then G₀ ⊆ D₀, and we show that the two have the same dimension after extending scalars to K. Let I be the ideal of KH generated by the elements 1 + z, z ∈ Z. Then G₀ ⊗ K = Iτ and D₀ ⊗ K = {y ∈ KH : yĀ_w = 0 for all w}. We use the decomposition of Lemma 2.5(b). Fix a non-trivial additive character ψ₀ of the prime field GF(p) and let Tr = Tr_{GF(q)/GF(p)}. Every character of H/Z ≅ GF(q)² has the form u ↦ ψ₀(Tr(a·u)) for some a ∈ GF(q)², where · is the GF(q)-bilinear dot product (the q² parameter pairs give distinct characters and exhaust them, by non-degeneracy of the trace pairing). Choose w ≠ 0 with a·w = 0, which is possible in dimension 2 (take any direction if a = 0); then the character is trivial on A_w, and Ā_w is mapped to q = 1 by it; so the elements of D₀ ⊗ K have zero component in K[H/Z]. On V_ψ the element Ā_w acts as q times the projection onto the space V_ψ^{A_w} of vectors fixed by A_w. Writing S_ψ = Σ_w V_ψ^{A_w} and τ_ψ for the action of τ on V_ψ, we get

```text
D₀ ⊗ K = ⊕_ψ {M ∈ End(V_ψ) : M|S_ψ = 0},
G₀ ⊗ K = ⊕_ψ End(V_ψ) τ_ψ = ⊕_ψ {M ∈ End(V_ψ) : M|ker τ_ψ = 0}.
```

As G₀ ⊆ D₀, we have S_ψ ⊆ ker τ_ψ, and it remains to prove the reverse inclusion. By Lemma 2.5(c) we have τ_ψ = 1 + J. So ker τ_ψ is the space of even functions, which has dimension (q+1)/2. For w = (1, c) the function g_c(t) = ψ(−ct²) is even, and it is fixed by A_w, because ψ(cx(2t + x)) g_c(t + x) = g_c(t). An even function is a function of s = t², where s runs over the (q+1)/2 squares of GF(q), and the matrix (ψ(−cs))_{c,s} consists of (q+1)/2 columns of the character table of GF(q), which is invertible over K. Hence the functions g_c, c ∈ GF(q), span the even functions, and ker τ_ψ ⊆ S_ψ. In each of the q−1 blocks the maps annihilating S_ψ form Hom(V_ψ/S_ψ, V_ψ), of dimension q(q − (q+1)/2) = q(q−1)/2; hence dim D₀ = (q−1)·q·(q − (q+1)/2) = q(q−1)²/2. *q.e.d.*

### 2.3 Consequences

**Theorem 2.7** (*Lean conditional on condition (R); the paper's proof is unconditional via Proposition 2.3, prose*). Let q be an odd prime power. Then |S| ≡ ε(S)(q+1) (mod 4) for every S ∈ S. If q ≡ 3 (mod 4), then W(3,q) has no m-ovoid with m odd.

*Proof.* By Proposition 2.3, S = Σ_{P ∈ T} X_P for some set T of points, and Lemma 2.2 gives ε(S) ≡ |T| (mod 2) and |S| ≡ |T|(q+1) ≡ ε(S)(q+1) (mod 4). Let O be an m-ovoid with m odd. Then O ∈ S and ε(O) = 1, so |O| ≡ q+1 (mod 4). But |O| = m(q²+1) ≡ 2 (mod 4), because q²+1 ≡ 2 (mod 8) and m is odd. Hence q ≡ 1 (mod 4). *q.e.d.*

**Corollary 2.8** (*Lean conditional on (R): the non-existence part; existence cited [4]*). If q ≡ 3 (mod 4), then W(3,q) has no 3-ovoid. The values of m for which W(3,7) has an m-ovoid are 0, 2, 4, 6, 8.

*Proof.* Theorem 2.7; 2-, 4- and 6-ovoids of W(3,7) exist [4]. *q.e.d.*

**Corollary 2.9** (*prose; dual restatement of Theorem 2.7*). Let q ≡ 3 (mod 4). If a set of lines of Q(4,q) has the property that every point of Q(4,q) lies on exactly m of its lines, then m is even.

The points and lines of W(3,q) are the lines and points of the parabolic quadric Q(4,q) [17, 3.2.1], so Theorem 2.7 can be stated for sets of lines.

**Corollary 2.10** (*Lean conditional on (R): intersection clause (`inter_even`); doubly-even clause prose via Theorem 2.7*). Let q be odd. Any two elements of S meet in an even number of points. In particular an m-ovoid and an m′-ovoid of W(3,q) always meet in an even number of points, and the sets that meet every t.i. line in an even number of points form a doubly even binary code.

*Proof.* By Lemma 2.1(b) and |X_P| = q(q+1), any two of the sets X_P, equal or not, meet in an even number of points; the parity of |S ∩ S′| is bilinear in (S, S′), and the X_P span S. The last statement is the case ε = 0 of Theorem 2.7. *q.e.d.*

**Corollary 2.11** (*Lean conditional on (R) and the rank formula: `rankA_of_rankN`; both formulas are proved here; rank₂(A) is also in [16]; both may be in [1] or [22]; and the values are reproduced computation*). For every odd prime power q, rank₂(N) = (q³+2q²+q+2)/2, rank₂(A) = (q³+q+2)/2, and the code of the sets meeting every t.i. line in an even number of points has dimension q(q²+1)/2.

*Proof.* Let E be this code, the kernel of N over GF(2). The elements of E with empty intersection with π form D₀, of dimension q(q−1)²/2 by Lemma 2.6. The restriction of an element of E to π is a set T ⊆ π with |T ∩ m| even for every line m through P₀; these sets form a space of dimension 1 + (q+1)(q−1) = q². Every such T occurs: by the proof of Lemma 2.4, T \\ {P₀} is the restriction of a sum S of sets X_R, R affine, with ε(S) equal to the common parity of the numbers |T ∩ m \\ {P₀}|, and if P₀ ∈ T one adds a set X_Q and corrects as in that proof. So dim E = q² + q(q−1)²/2 = q(q²+1)/2, which gives rank₂(N) = v − dim E, and rank₂(A) = dim S = dim E + 1 by Proposition 2.3. *q.e.d.*

Bagchi, Brouwer and Wilbrink [1] study the binary codes spanned by the lines and by the point neighbourhoods of this quadrangle and of its dual; Sin and Xiang [22] treat the incidence code of W(3,q); see also [6] for p-ranks of strongly regular graphs. We could not read [1] or [22]; from their titles the dimensions of Corollary 2.11 may be contained in them. The Heisenberg-group argument of Proposition 2.3 is an independent proof of (R), not a priority claim for the rank formulas or the weight rule. If [22] or [1] gives rank₂(N), then together with [16] and Lemma 2.1(c) it implies Proposition 2.3. Corollary 2.11 should agree with [1] and [22], and Proposition 2.3 may be contained in them or follow from them.

### 2.4 Confirmation by computation

Condition (R) was first found, and Theorem 2.7 first obtained for small q, by computation. We keep the computation as a check that does not depend on the proof of Proposition 2.3.

**Proposition 2.12** (*reproduced computation*). For the odd prime powers q ≤ 31 the ranks over GF(2) are as follows, and (R) holds.

| q | 3 | 5 | 7 | 9 | 11 | 13 | 17 | 19 | 23 | 25 | 27 | 29 | 31 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| v | 40 | 156 | 400 | 820 | 1464 | 2380 | 5220 | 7240 | 12720 | 16276 | 20440 | 25260 | 30784 |
| rank₂(N) | 25 | 91 | 225 | 451 | 793 | 1275 | 2755 | 3801 | 6625 | 8451 | 10585 | 13051 | 15873 |
| rank₂(A) | 16 | 66 | 176 | 370 | 672 | 1106 | 2466 | 3440 | 6096 | 7826 | 9856 | 12210 | 14912 |

These are the values of Corollary 2.11. For q ∈ {3, 5, 7, 11} the dimensions of D₀ and of the span of the sets X_R + X_{R′} of Lemma 2.6 were also computed; both are q(q−1)²/2. So for q ∈ {7, 11, 19, 23, 27, 31} the non-existence of m-ovoids with m odd follows from Lemmas 2.1 and 2.2 and two ranks of explicit matrices.

**Example 2.13** (*reproduced computation*). For q = 3 the space S has 2¹⁶ elements, and they can be listed. Their numbers by size are:

| size | 0 | 8 | 12 | 16 | 20 | 24 | 28 | 32 | 40 |
|---|---|---|---|---|---|---|---|---|---|
| ε = 0 | 1 | 45 | 720 | 6930 | 17376 | 6930 | 720 | 45 | 1 |
| ε = 1 | 0 | 0 | 400 | 8640 | 14688 | 8640 | 400 | 0 | 0 |

All sizes are divisible by 4, as Theorem 2.7 says for q = 3, and an m-ovoid with m odd would have 10 or 30 points. The 45 sets of size 8 are the pairs ℓ ∪ ℓ⊥ of hyperbolic lines, the 40 sets X_P are among the 400 sets of size 12 with ε = 1, and the 2-ovoids are among the even sets of size 20. The table also shows that the size of an element of S is not determined modulo 8. An independent exhaustive enumeration in `independent_ranks.py` reproduces this table exactly.

### 2.5 Other classical generalised quadrangles

Lemmas 2.1 and 2.2 do not use the special nature of W(3,q). Let Q be a generalised quadrangle of order (s, t) with s and t odd [17], and define X_P, N, A, S, ε and condition (R) as above, with v = (s+1)(st+1). A line through P meets X_P in s points and any other line meets it in one point; |X_P| = s(t+1); and |X_P ∩ X_Q| is s−1 if P and Q are collinear and t+1 otherwise. The proof of Lemma 2.2 gives:

**Lemma 2.14** (*Lean: first sentence unconditional; the representation and weight clause conditional on (R); the final ovoid congruence is a consequence using |T| mod 2, evenness of s(t+1) and `ovoid_size`*). In a generalised quadrangle of order (s, t) with s and t odd, a sum modulo 2 of k sets X_P has k s(t+1) points modulo 4. If (R) holds, then |S| ≡ ε(S) s(t+1) (mod 4) for every S ∈ S, and an m-ovoid with m odd can exist only if m(st+1) ≡ s(t+1) (mod 4).

So everything depends on (R). We tested it for the classical quadrangles with s and t odd and small q.

**Proposition 2.15** (*reproduced computation*). Condition (R) holds or fails as follows.

| quadrangle | (s, t) | q tested | (R) | rank₂(A) | s(t+1) mod 4 |
|---|---|---|---|---|---|
| W(3,q) | (q, q) | all q ≤ 31 | holds | (q³+q+2)/2 | q+1 |
| Q(4,q) | (q, q) | 3, 5, 7, 11 | fails | q²+1 | q+1 |
| Q<sup>−</sup>(5,q) | (q, q²) | 3, 5, 7 | holds | q³−q²+q+1 | 2 |
| H(3,q²) | (q², q) | 3, 5, 7 | fails | 70, 546, 2150 | q+1 |
| H(4,q²) | (q², q³) | 3 | holds | 550 | q+1 |
| dual of H(4,q²) | (q³, q²) | 3 | fails | 1342 | 2 |

In the cases where (R) fails, dim S is (q³+q+2)/2 for Q(4,q), it is 190, 2626, 14750 for H(3,q²), and 4942 for the dual of H(4,9). The outcome is as follows. Q(4,q) has the same parameters as W(3,q), but (R) fails, and it must fail for q ≡ 3 (mod 4): an elliptic quadric Q<sup>−</sup>(3,q) is an ovoid of Q(4,q), with q²+1 ≡ 2 (mod 4) points. Moreover Q(4,q) has (q−1)/2-ovoids for every odd prime power q [10], and (q−1)/2 is odd when q ≡ 3 (mod 4). These objects are sets of t.i. lines of W(3,q), not sets of points, so they are not in conflict with Theorem 2.7: the obstruction belongs to W(3,q) and not to its dual. For Q<sup>−</sup>(5,q), where (R) holds in the cases tested, Lemma 2.14 says that an m-ovoid with m odd can exist only if m(q³+1) ≡ 2 (mod 4), that is, if q ≡ 1 (mod 4). This is weaker than the theorem of Segre [19] and of Cameron, Goethals and Seidel [7] that the non-trivial m-ovoids of a generalised quadrangle of order (q, q²), q odd, have m = (q+1)/2, and agrees with it. For H(4,q²) the condition of Lemma 2.14 reads (m−1)(q+1) ≡ 0 (mod 4) and holds for all odd m; there is no restriction. For H(3,q²) and the dual of H(4,q²) condition (R) fails, and the method says nothing; in particular it says nothing about spreads of H(4,q²).

In the three cases where (R) holds, rank₂(A) equals g+1, where g = s²(st+1)/(s+t) is the multiplicity of the eigenvalue −(t+1) of A; this is the largest value possible, because A − (s−1)I is congruent to A modulo 2 and has rational rank g+1. For W(3,q) and Q<sup>−</sup>(5,q) the equality rank₂(A) = g+1 holds for all odd q by a theorem of Pantangi and Sin (Theorem 2.20 below), and Section 2.6 shows that this equality alone gives the conclusion of Lemma 2.14 for m-ovoids, without condition (R). We have no proof of (R) itself for Q<sup>−</sup>(5,q) or H(4,q²). We also applied the test of Section 5 to the symplectic space W(5,3), with its 1120 totally isotropic planes in place of the lines: there are sets of points meeting every such plane in an odd number of points, and the conditions modulo 4 show no contradiction for any residue of m modulo 4. The negative outcome of the mod-4 test on W(5,3) is computational; complementation (Remark 2.27) explains why no blanket prohibition on odd m is possible in odd rank, and in even rank the non-existence statement does extend; both facts are explained in Section 2.6.

**Remark 2.16** (*prose*). (1) For q = 3 the conclusion of Theorem 2.7 is the known fact that the non-trivial m-ovoids of W(3,3) are 2-ovoids [3]. For q ≡ 1 (mod 4) the theorem gives no restriction on m; indeed W(3,5) has 3-ovoids, with 78 ≡ 2 ≡ q+1 (mod 4) points. In general there are (q+1)/2-ovoids, and (q+1)/2 is odd exactly when q ≡ 1 (mod 4). (2) The argument uses much less than the definition of an m-ovoid: a set of points that meets every t.i. line in an odd number of points, in whatever way, has q+1 (mod 4) points. (3) Parity alone gives no obstruction: by Lemma 2.1(a) there are sets meeting every t.i. line in an odd number of points. The obstruction is in the next binary digit of the intersection numbers. By Example 2.13 the size of an element of S is not determined modulo 8, so the argument does not continue in the same way to the digit after that. Section 5 describes the test by which the obstruction was found.

### 2.6 Polar spaces of even rank, and a second proof

The count modulo 4 has a second form in which lines play no part. In this form it applies to the symplectic polar spaces of even rank, and for W(3,q) it gives a second proof of the last statement of Theorem 2.7, in which Proposition 2.3 is replaced by a theorem of Pantangi and Sin [16].

**Setting.** Let q be odd, let n ≥ 2, and let P be the symplectic polar space W(2n−1,q) (put e = 1) or the elliptic quadric Q<sup>−</sup>(2n+1,q) (put e = 2); both have rank n. Write [j] = (q<sup>j</sup> − 1)/(q − 1) and θ = q^{n−1+e} + 1, σ = q^{n−2+e} + 1, r = q^{n−1} − 1. The generators of P are its maximal totally isotropic (totally singular) subspaces. A generator has [n] points, P has v = [n]θ points, and two distinct points are collinear if they are perpendicular. The collinearity graph is strongly regular of valency k = q[n−1]σ, with the further eigenvalues r and −σ, of multiplicities f and g [3, 16]. Let A be its adjacency matrix, let V_r and V_{−σ} be the eigenspaces in Q<sup>v</sup>, and put X_P = P⊥ \\ {P} and M = A − rI. Then M1 = (k − r)1 = [n−1]θ1, M is zero on V_r, and M is multiplication by −(σ + r) on V_{−σ}. An m-ovoid of P is a set of points meeting every generator in m points [3], and a weighted m-ovoid is a function w from the points to Z whose values on every generator add up to m (weighted ovoids are also used in [5]). Let Z_(2) be the ring of rational numbers with odd denominator, and v₂ the 2-adic valuation. For n = 2, e = 1 this is the setting of the previous subsections: generators are t.i. lines, σ = q+1, r = q−1, θ = q²+1 and g = q(q²+1)/2.

**Lemma 2.17** (*prose; standard weighted intriguing sets*). (a) If w is a weighted m-ovoid, then Aw = σ(m1 − w) and Σ_P w(P) = mθ. (b) The weighted ovoids are exactly the integer vectors in Q1 ⊕ V_{−σ}. (c) The row of M belonging to a point P, that is, the function 1_{X_P} − r1_{{P}}, is a weighted [n−1]-ovoid.

*Proof.* (a) Let N₁ be the number of generators on a point and N₂ the number on two collinear points; then N₁/N₂ = σ [3]. Adding the equations of the generators through P gives N₁m = N₁w(P) + N₂ Σ_{Q ∈ X_P} w(Q), which is the first statement. Adding the equations of all generators gives the second, since the number of generators is N₁θ. (b) By (a), w − (m/[n])1 is an eigenvector for −σ, because k + σ = σ[n]. Conversely, let G be a generator. A point of G is collinear with the other [n] − 1 points of G, and a point off G with the [n−1] points of a hyperplane of G; so A1_G = [n−1]1 + r1_G, and 1_G − θ<sup>−</sup>¹1 ∈ V_r. Hence every x ∈ Q1 ⊕ V_{−σ} has the same sum (x · 1)/θ on all generators. (c) The sum of this function on a generator G is [n] − 1 − r = [n−1] if P ∈ G, and [n−1] otherwise. *q.e.d.*

**Lemma 2.18** (*saturation; prose*). Suppose that rank₂(A) = g+1. Then every weighted ovoid w of P is of the form w = Mt with t ∈ Z_(2)<sup>v</sup>.

*Proof.* Let Λ be the lattice of the integer vectors in Q1 ⊕ V_{−σ}, and L the lattice spanned by the rows of M. Then L ⊆ Λ, because M is symmetric and zero on V_r, and both lattices have rank g+1. As Λ is the intersection of Z<sup>v</sup> with a subspace, Λ/2Λ embeds in GF(2)<sup>v</sup>, with image of dimension g+1. The image of L is the row space of M modulo 2, which is the row space of A modulo 2 because r is even; its dimension is rank₂(A) = g+1. So L + 2Λ = Λ, the finite group Λ/L has odd order d, and dw ∈ L for every w ∈ Λ. By Lemma 2.17(b), Λ is the set of weighted ovoids. *q.e.d.*

**Theorem 2.19** (*prose*). Let n be even and suppose that rank₂(A) = g+1. Put a = v₂(σ + r). If w is a weighted m-ovoid and w′ a weighted m′-ovoid of P, then, in Z_(2),

```text
Σ_P w(P)w′(P) ≡ σ m m′ / [n−1]   (mod 2^a),
Σ_P w(P)² ≡ σ m² / [n−1]        (mod 2^(a+1)).
```

*Proof.* As n is even, [n−1] is odd. Write w = Mt as in Lemma 2.18 and let τ be the sum of the entries of t. From mθ = 1 · w = (M1) · t = [n−1]θτ we get τ = m/[n−1]. By Lemma 2.17(a), Mw′ = σm′1 − (σ + r)w′, so w · w′ = t · Mw′ = σm′τ − (σ + r)(t · w′), which is the first congruence. For w′ = w we have t · w = t · Mt = 2 Σ_{{P,Q}} t_Pt_Q − r Σ_P t_P², the first sum being over the pairs of collinear points; this lies in 2Z_(2) because r is even. The matrix M is symmetric with even diagonal, and the proof is the remark that the quadratic form t ↦ t · Mt is even. *q.e.d.*

**Theorem 2.20** (*Pantangi and Sin [16]; cited, tables read*). Let q be odd. For P = W(2n−1,q), n ≥ 2, and for P = Q<sup>−</sup>(2n+1,q), n ≥ 2, the rank of A over GF(2) is g+1 if n is even and g if n is odd.

This is the number of elementary divisors of A that are prime to 2, read from [16, Tables 1 and 3]; the graphs called Γ<sup>s</sup>(q, m) and Γ<sup>o</sup><sup>−</sup>(q, m) there are the collinearity graphs of W(2m−1,q) and of Q<sup>−</sup>(2m−1,q). Explicitly, Table 1 (row ℓ = 2) gives e₀ = g+1 for m even and e₀ = g for m odd; Table 3 (row ℓ = 2) gives e₀ = g for m even and e₀ = g+1 for m odd; for Q<sup>−</sup>(2n+1,q) one substitutes m = n+1 (Q<sup>−</sup>(2m−1,q) has rank m−1 = n), so n even corresponds to m odd and gives e₀ = g+1. The proof in [16] uses the submodule structure of the permutation module over a field of characteristic 2, which for the symplectic groups is due to Lataille, Sin and Tiep [15]. We did not read these proofs. What we can add is a comparison with our own computations.

**Proposition 2.21** (*reproduced computation*). The rank of A over GF(2) is g+1 for W(3,q) with q ≤ 31 (Proposition 2.12), for Q<sup>−</sup>(5,q) with q = 3, 5, 7 (22, 106, 302), for W(7,3) (1600) and for Q<sup>−</sup>(9,3) (2380), and it is g for W(5,3), W(5,5), Q<sup>−</sup>(7,3) and Q<sup>−</sup>(7,5) (168, 1890, 246, 3130). For W(7,3) and Q<sup>−</sup>(9,3) the values of v, k, r, σ, f, g are 3280, 1092, 26, 28, 1680, 1599 and 9760, 3198, 26, 82, 7380, 2379.

These values agree with Theorem 2.20. So do the ranks we computed for the other orthogonal spaces, as far as we can read the tables: q²+1 for Q(4,q), q ∈ {3, 5, 7, 11}; 90 and 820 for Q(6,3) and Q(8,3); and 38 and 300 for Q⁺(5,3) and Q⁺(7,3), compared with [16, Tables 2 and 4]. In these spaces the rank is not g+1 and Lemma 2.18 does not apply. We did not compare the Hermitian cases. For n = 2 and e = 1 the equality rank₂(A) = g+1 is also Corollary 2.11, which was proved above independently of [16].

**Theorem 2.22** (*symplectic spaces of even rank; prose, depends on [16]*). Let q be odd and n ≥ 2 even. (a) Every weighted m-ovoid w of W(2n−1,q) satisfies Σ_P w(P)² ≡ m²(q+1) (mod 4). (b) If q ≡ 3 (mod 4), then W(2n−1,q) has no m-ovoid with m odd. (c) Any two m-ovoids of W(2n−1,q), for the same or for different values of m, meet in an even number of points.

*Proof.* Here σ = q^{n−1} + 1, σ + r = 2q^{n−1} and a = 1, and the hypothesis on the rank holds by Theorem 2.20. As n − 1 is odd, σ ≡ q+1 (mod 4); as σ is even and [n−1] is odd, σm²/[n−1] ≡ σm² (mod 4). So (a) is the second congruence of Theorem 2.19, and (c) is the first. For an m-ovoid O the left side of (a) is |O| = m(q<sup>n</sup> + 1) ≡ 2m (mod 4), because n is even. If m is odd, (a) gives 2 ≡ q+1 (mod 4). *q.e.d.*

For n = 2, part (b) is the last statement of Theorem 2.7 and part (c) is contained in Corollary 2.10. The two proofs for n = 2 differ in what they take from elsewhere: the first uses Proposition 2.3, proved here; the second uses the case n = 2 of Theorem 2.20, which can be taken from [16] or from Corollary 2.11. Theorem 2.7 says more for W(3,q), since it concerns all sets with one parity on the lines. Whether this is so in higher rank depends on one more rank. Let N be the point–generator incidence matrix of P, for any n ≥ 2. The parity of m is a non-zero linear function on the reductions modulo 2 of the weighted m-ovoids, because 1 is a weighted [n]-ovoid, the rows of M are weighted [n−1]-ovoids, and [n] and [n−1] have different parities. So the reductions with m even form a space of dimension g in the kernel of N over GF(2), and rank₂(N) ≤ v − g, with equality if and only if every set of points that meets all generators with the same parity is congruent modulo 2 to a weighted ovoid. For W(3,q) the equality is Corollary 2.11, and together with rank₂(A) = g+1 it is condition (R).

**Proposition 2.23** (*reproduced computation*). rank₂(N) = v − g for W(3,q) with q ≤ 31, for Q<sup>−</sup>(5,q) with q = 3, 5, 7, for W(5,3), W(5,5) and Q<sup>−</sup>(7,3) (196, 2016, 820), and for W(7,3) and Q<sup>−</sup>(9,3) (1681, 7381).

For W(7,3) this has the following consequence, which rests on the two ranks 1600 and 1681 and on no other source: every set of points of W(7,3) that meets all 91840 generators with the same parity is a sum modulo 2 of sets X_P, and its number of points is divisible by 4, because k = 1092, λ = 362 and μ = 364 in the proof of Lemma 2.2. Since W(7,3) has a spread of 82 generators [20], no set of points of W(7,3) meets every generator in a number of points congruent to 1 modulo 4, or in a number congruent to 3 modulo 4. For W(3,q) itself, where Theorem 2.7 is available for all q, the same count along a spread gives a statement that excludes more than m-ovoids. It is what the test described in Section 5 detects, since that test uses the intersection numbers only modulo 4.

**Corollary 2.24** (*Lean conditional on (R), with a partitioning spread of q²+1 lines as hypothesis*). Let q ≡ 3 (mod 4) and let c be odd. There is no set of points of W(3,q) that meets every t.i. line in a number of points congruent to c modulo 4. For example, no set of points of W(3,7) meets every t.i. line in 3 or 7 points.

*Proof.* Let X be such a set. Then X ∈ S and ε(X) = 1, so |X| ≡ q+1 ≡ 0 (mod 4) by Theorem 2.7. But W(3,q) has a spread, that is, a set of q²+1 t.i. lines partitioning the points [17, 3.4.1], and counting X along a spread gives |X| ≡ c(q²+1) ≡ 2 (mod 4). *q.e.d.*

**Conjecture** (*open*). For P = W(2n−1,q) and P = Q<sup>−</sup>(2n+1,q), q odd and n ≥ 2, the point–generator incidence matrix has rank v − g over GF(2). Equivalently, the generators span, modulo 2, the integer vectors in Q1 ⊕ V_r.

The second form is equivalent because the integer vectors in Q1 ⊕ V_r have rank f + 1 = v − g and contain the characteristic vectors of the generators (proof of Lemma 2.17(b)); these vectors are the weighted tight sets. For n even and W(2n−1,q) the conjecture would give Theorem 2.7 in every even rank: a set of points meeting all generators with the same parity ε would have ε(q+1) points modulo 4.

**Remark 2.25** (*prose + reproduced computation; field reduction cited [14]*). An m′-ovoid of W(3,q²) gives an m′(q+1)-ovoid of W(7,q) by field reduction [14], so W(7,q) has non-trivial m-ovoids obtained by this field reduction, and all examples so obtained have m even, for every odd q. For q = 3 this gives m = 8, 12, 16, 20, 24, 28, 32, from m′ = 2, 3, …, 8 in W(3,9), where m′ = 3 and m′ = 7 are possible by Theorem 3.3. By Theorem 2.22 every m-ovoid of W(7,3) has m even. If the lower bound m ≥ 5 for non-trivial m-ovoids of W(7,3) is as we read it in [5, Table 3] (we did not recompute it), then, with complements, the non-trivial m-ovoids of W(7,3) have m even and 6 ≤ m ≤ 34; the values 6, 10, 14, 18 and their complements 34, 30, 26, 22 are open. The 12-ovoid obtained from the 3-ovoid of Theorem 3.3 was checked directly in W(7,3), and so were an 8-ovoid and a 20-ovoid obtained in the same way; the intersections of 300 pairs of images of these three sets under random elements of Sp(8,3) were all even, as Theorem 2.22(c) says. The constructions of [11] are for odd rank, and the bounds of [3, 5] do not involve the parity of m; we found no statement like Theorem 2.22(b) in [3, 11, 9, 5, 12].

**Remark 2.26** (*elliptic quadrics; cited [12] + reproduced computation*). For P = Q<sup>−</sup>(2n+1,q) with n even we have σ = q<sup>n</sup> + 1 ≡ 2 (mod 8), σ + r = q^{n−1}(q+1) and a = v₂(q+1) = v₂(θ). For an m-ovoid, Theorem 2.19 reads mθ ≡ σm²/[n−1] (mod 2^{a+1}), and this says: if m is odd, then v₂(q+1) = 1, i.e. q ≡ 1 (mod 4); if m is even, then 2v₂(m) ≥ v₂(q+1). This is not new. It is the 2-part of the modular equality of Gavrilyuk, Metsch and Pavese [12, Theorem 1.1], which for n even and q odd reads m² + (q+1)/2 m ≡ 0 (mod q+1), and for n = 2 it also follows from the theorem of Segre quoted above. The odd part can be obtained in the same way when the lattice of Lemma 2.18 is saturated at an odd prime ℓ dividing q+1: the congruence becomes m² ≡ 0 modulo the ℓ-part of q+1. We checked the saturation in one case only: for Q<sup>−</sup>(5,5) the rank of M modulo 3 is 106 = g+1, which gives 3 | m, as it must. So for elliptic quadrics of even rank the argument of this subsection is another route to results of [12], whose proof is different, and Theorem 2.22 is the statement of the same kind for symplectic spaces. There σ + r = 2q^{n−1} has no prime divisor other than 2 and the characteristic, so the parity of m is all that this argument can give. The first congruence of Theorem 2.19 says that an m-ovoid and an m′-ovoid of Q<sup>−</sup>(2n+1,q), n even, meet in σmm′/[n−1] points modulo 2^{v₂(q+1)}. For two (q+1)/2-ovoids of Q<sup>−</sup>(5,q), the duals of hemisystems of H(3,q²), the intersection is therefore divisible by 2^{v₂(q+1)}. For q = 3 we checked this on 4000 pairs: in this sample the intersections have sizes 0, 16, 20, …, 40 and 56. We do not know whether this is in the literature.

**Remark 2.27** (*odd rank, and q ≡ 1 (mod 4); prose + computation*). (1) For n odd there is no statement about the parity of m to look for: a generator has an odd number [n] of points, so the complement of an m-ovoid is an ([n] − m)-ovoid and complementation changes the parity of m. This agrees with the rank g in Theorem 2.20, and with the test on W(5,3) reported above. (2) For W(3,q) the proof of Theorem 2.19 gives the identity |O| = m²(q+1) − 2q(t · Mt) for an m-ovoid O = Mt, with t · Mt even. For q ≡ 1 (mod 4) the value of t · Mt that it gives is even for every m, and there is no condition on m. This is consistent with what we see by computation: the test of Section 5 finds no contradiction modulo 4 for any residue of m modulo 4 when q = 5 and when q = 9. The size of an element of S is not determined modulo 8 (Example 2.13), and we found no way to continue. For q = 9 there is in fact a 3-ovoid (Theorem 3.3).

## 3. A 3-ovoid of W(3,9)

For q ≡ 1 (mod 4) the congruences of Section 2 give nothing, and in the smallest case that was open, m = 3 in W(3,9), there is an example. We first recall two known facts. A line of PG(3,q) is t.i. or hyperbolic. Every point P lies on q+1 t.i. lines, which are the lines through P in the plane P⊥, and on q² hyperbolic lines. If ℓ is hyperbolic, so is ℓ⊥, and the two are skew. For an m-ovoid O let χ be its characteristic function.

**Lemma 3.1** (*cited: [4, Theorem 4.3] and the intriguing-set property; prose proof included*). Let O be an m-ovoid of W(3,q). (a) |P⊥ ∩ O| = m(q+1) − qχ(P) for every point P. (b) |ℓ ∩ O| + |ℓ⊥ ∩ O| = 2m for every hyperbolic line ℓ.

Both parts are known: (a) says that O is an intriguing set, and (b) is the case of [4, Theorem 4.3] (an m-ovoid meets an i-tight set in mi points) in which the tight set is the 2-tight set ℓ ∪ ℓ⊥. We include the short proofs.

*Proof.* (a) The q+1 t.i. lines through P partition P⊥ \\ {P} and each contains m − χ(P) points of O \\ {P}. (b) Count the pairs (X, Y) with X ∈ ℓ, Y ∈ O and Y ∈ X⊥. By (a) the number is m(q+1)² − q|ℓ ∩ O|. A point Y is perpendicular to all points of ℓ if Y ∈ ℓ⊥ and to exactly one otherwise, so the number is also |O| + q|ℓ⊥ ∩ O|. *q.e.d.*

**Lemma 3.2** (*cited: [17, 3.4.1]; prose proof*). For q odd, W(3,q) has no 1-ovoid and no q-ovoid.

*Proof.* We recall the argument. Let O be a 1-ovoid and P ∉ O. The set K = P⊥ ∩ O has q+1 points, one on each line through P. By Lemma 3.1(b) a line of P⊥ not through P contains at most two points of K. So K is an oval of the plane P⊥ and all q+1 lines through P are tangents, whereas for q odd a point off an oval lies on at most two tangents [18]. The case m = q follows by complementation. *q.e.d.*

So for q odd a non-trivial m-ovoid has 2 ≤ m ≤ q−1. Write GF(9) = GF(3)(i) with i² = −1, and denote the element a + bi, a, b ∈ {0, 1, 2}, by the digit a + 3b; so 3 = i, 4 = 1 + i, 5 = 2 + i, 6 = 2i, 7 = 1 + 2i, 8 = 2 + 2i. A word x₀x₁x₂x₃ of four digits denotes the point (x₀, x₁, x₂, x₃). The form is B(x, y) = x₀y₁ − x₁y₀ + x₂y₃ − x₃y₂, so that ℓ₁ = ⟨e₀, e₁⟩ and ℓ₂ = ℓ₁⊥ = ⟨e₂, e₃⟩ are hyperbolic lines. Let

```text
h = ( 1  0    0    0  )
    ( 0  1    0    0  )  ∈ Sp(4,9),
    ( 0  0  1+i  2+2i )
    ( 0  0  2+i    0  )
```

acting on column vectors. It has order 5, fixes ℓ₁ pointwise and fixes no point of ℓ₂.

**Theorem 3.3** (*computer-assisted; reproduced computation for the Table 1 3-ovoid; the complement gives the 7-ovoid; existence for even m cited [4], for m = 5 cited [8]; non-existence for m = 1, 9 cited [17] via Lemma 3.2*). Let O be the union of the six points 1100, 1200, 1300, 1400, 1700, 1800 of ℓ₁ and of the orbits under ⟨h⟩ of the 48 points of Table 1. Then O is a 3-ovoid of W(3,9). Consequently W(3,9) has an m-ovoid if and only if m ∈ {0, 2, 3, 4, 5, 6, 7, 8, 10}.

**Table 1** (*representatives of the 48 orbits of length 5 of ⟨h⟩ in the 3-ovoid of Theorem 3.3*):

```text
0104  0106  0108  0114  0123  0124  1005  1007  1008  1023  1036  1041
1102  1107  1115  1123  1206  1207  1214  1221  1301  1305  1315  1324
1405  1408  1412  1415  1501  1504  1507  1512  1515  1541  1604  1605
1606  1623  1624  1636  1705  1707  1714  1736  1801  1805  1821  1823
```

*Proof.* The set has 6 + 48 · 5 = 246 = 3 · 82 points, and each of the 820 t.i. lines of W(3,9) contains exactly three of them. This was checked by independent programs: `verify_q9.py` of the supplement builds GF(9), the 820 points and the 820 t.i. lines from the definitions; `check_table_q9.py` rebuilds the set from the printed source (the matrix h and Table 1); and a third program `independent_q9.py`, written for this verification, parses the same two objects from the LaTeX source, builds W(3,9) from the definitions with its own data layout, and checks the 820 lines. All three agree. It also checks the equivalent condition that a point of O is perpendicular to 21 points of O and any other point to 30. The hyperbolic-line intersection distribution was found to be 351, 815, 1330, 1650, 1330, 815, 351 for 0, 1, …, 6 points, in agreement with Lemma 3.1(b). The complement of O is a 7-ovoid; m-ovoids exist for m even [4] and for m = 5 [8], and not for m = 1, 9 (Lemma 3.2). *q.e.d.*

So the question of [4, Section 9], whether W(3,q) has a 3-ovoid for some odd prime power q > 5, has the answer yes, with q = 9; and by Theorem 2.7 it has the answer no for every q ≡ 3 (mod 4). We did not find a 3-ovoid of W(3,9) in the literature (Section 6). O meets ℓ₁ in six points and is disjoint from ℓ₂, in agreement with Lemma 3.1(b). How it was found: the set was found by a search for 3-ovoids that are invariant under h; such a set is a union of orbits of ⟨h⟩, the condition on the t.i. lines becomes a system of linear equations in 0/1 unknowns, one for each orbit (172 unknowns and 164 distinct equations in the orbit model recorded in the supplement), and a solver returned a solution (the search log is in the supplement). The choice of h is explained in the companion paper [2]: a 3-ovoid of W(3,q), q > 5, is not invariant under any involution, and an element of order 5 of the automorphism group of W(3,9) that stabilises a 3-ovoid must fix a hyperbolic line pointwise, as h does. It is also shown there, by computer, that the stabiliser of O in the automorphism group PΓSp(4,9) of W(3,9) is ⟨h⟩, and that up to equivalence there are exactly six 3-ovoids of W(3,9) with an automorphism of order 5, of which O is one. We know no description of O without coordinates, and we do not know whether W(3,9) has 3-ovoids with trivial stabiliser.

## 4. Open problems

1. Prove the conjecture of Section 2.6: the point–generator incidence matrix of W(2n−1,q) and of Q<sup>−</sup>(2n+1,q), q odd, has rank v−g over GF(2). For W(3,q) this is Corollary 2.11; the proof given here uses the Heisenberg group and does not obviously extend. Determine which of the classical quadrangles of odd order satisfy (R) and explain why; in the cases computed (Proposition 2.15) it holds for W(3,q), Q<sup>−</sup>(5,q) and H(4,q²) and fails for their duals.
2. For which q ≡ 1 (mod 4) does W(3,q) have a 3-ovoid, or an m-ovoid for every m with 2 ≤ m ≤ q−1, as it does for q = 5 and q = 9? The smallest open case is m = 3 in W(3,13); see [2] for what is known for q = 13 and q = 17. Does the 3-ovoid of Theorem 3.3 have a description without coordinates, and is it a member of a family?
3. In even rank n ≥ 4: does W(2n−1,q), q ≡ 1 (mod 4), have an m-ovoid with m odd? Does W(7,3) have an m-ovoid that does not come from field reduction, for example with m ∈ {6, 10, 14, 18} (Remark 2.25)?
4. The modular equality of Gavrilyuk, Metsch and Pavese [12] holds for elliptic quadrics of every rank, and Theorem 2.22 is a statement of this kind for symplectic spaces of even rank. Is there a restriction on m for W(2n−1,q) with n ≥ 3 odd, beyond the bounds of [3, 5]?

## 5. Verification

**Pinned Lean tree.** Lean 4.25.0 with Mathlib v4.25.0; repository commit `fae70f1`; modules `MOvoidA`, `MOvoidA.Parity`, `MOvoidA.Model`, `MOvoidA.Bridge`. The definitions and statements are in `Parity.lean` (715 lines; one structure, 17 definitions, 44 lemmas and theorems), `Model.lean` (68 lines) and `Bridge.lean` (58 lines, 7 bridge lemmas). The battery directory `records/battery_6fcf637/` is named after the first pin `6fcf637`; the only later change was a comment-only correction of the `Model.lean` docstring (commit `fae70f1`), after which `gate.sh`, `tests/tamper.sh` and the per-file audit of `Model.lean` were re-run and the other two files were unchanged (byte-identical hashes).

| check | result |
|---|---|
| `lake build MOvoidA` | exit 0, 3018 jobs, modules `MOvoidA`, `MOvoidA.Parity`, `MOvoidA.Model`, `MOvoidA.Bridge` |
| axioms of the headline declarations | `propext`, `Classical.choice`, `Quot.sound` only; no `sorryAx` |
| `gate.sh` | PASS (21 declarations, standard axioms only) |
| `sorryAx` reachable | no |
| `tests/tamper.sh` (six planted statement defects) | 6/6 rejected, tree restored |
| conclusion mutations (layer 4) | 91 mutants: 87 rejected by error, 3 inconclusive by heartbeat timeout (`finrank_ker_restrict` twice, `dim_S`), **1 SURVIVED** (`no_mod4_c_spread`, conclusion `False → True`: benign, the mutated conclusion is a tautology), 0 unattributed; 11 statements generated no mutant and were inspected by hand |
| contradiction probe (layer 5) | no contradictions detected by the probes: 23 probed ok, 29 without hypotheses |
| hypothesis ablation (layer 6) | 25 needed, 0 unused, 0 skipped, 0 timeout; 17 controls ok |
| linter (layer 7) | 0 warnings in 3 files (library and scratch) |
| satisfiability (layer 8) | run on the 52 statements (local-model proposals, 900 s layer budget): **6 certified** (2 with hypotheses, 3 hypothesis-free binders, 1 closed: `odd_one`, `zmod2_cases`, `zmod2_add_self`, `zmod2_add_eq_zero_iff`, `zmod4_odd_cases`, `natCast_two_one`), 46 unresolved; an unresolved record is not a pass. The structure inhabitant `gq11 : GQ 1 1` (`Model.lean:34`) witnesses satisfiability of the `GQ 1 1` axioms; satisfiability with the hypothesis `ConditionR` is not certified in Lean. `no_mod4_c_spread` has conclusion `False`, so its accepted proof shows its full hypotheses cannot be jointly satisfied; it is not a satisfiability-witness candidate |
| bridge inventory (layer 9) | 21 notions, 3 flagged has-bridge, 18 flagged no-bridge by the heuristic; `Bridge.lean` gives explicit bridges for 7 notions (layer 10) |

**What the Lean development proves.** The structure `GQ` carries the generalised-quadrangle counting axioms as fields and no Lean object instantiates W(3,q); the formal theorems are stated for an abstract `GQ q q` with its hypotheses. The Lean form of Theorem 2.7 and Corollaries 2.8, 2.10, 2.11, 2.24 all assume condition (R); the paper's proofs of those statements are unconditional because Proposition 2.3 is prose. `odd_ovoid_imp_q_mod4` (`Parity.lean:537`): for a generalised quadrangle `GQ q q` with both parameters odd satisfying condition (R) (`ConditionR`, i.e. `rankA = card − rankN + 1`), an m-ovoid with m odd forces q % 4 = 1. `no_odd_ovoid` (`Parity.lean:595`) is its contrapositive for q ≡ 3 (mod 4). `gq_mod4` (`Parity.lean:476`) and `sumXP_size_mod4` (`Parity.lean:452`) give Lemma 2.2 and Lemma 2.14. `dim_S` (`Parity.lean:265`), `XP_inter_even` (`Parity.lean:144`), `chi_XP_Nf` (`Parity.lean:205`), `chi_XP_mem_Ssub` (`Parity.lean:216`), `inter_even` (`Parity.lean:602`, conditional on (R)), `rankA_of_rankN` (`Parity.lean:628`, conditional on (R) and the rank formula) and `no_mod4_c_spread` (`Parity.lean:668`, conditional on (R), a spread and the named S-membership and parity hypotheses) give Lemma 2.1, Corollaries 2.10, 2.11 (the rank relation) and 2.24. The counting facts of Lemma 2.1(a), (b) enter as structure fields `line_meets_XP`, `XP_inter_col`, `XP_inter_noncol`. `Model.lean:34` gives `gq11 : GQ 1 1`, the quadrangle C₄, showing the axiom set of `GQ 1 1` is satisfiable. The seven bridge lemmas are in `Bridge.lean` (layer 10).

**What is not proved in Lean.** No Lean instance of W(3,q) is constructed and no Lean proof that the concrete geometry W(3,q) satisfies the counting fields of `GQ` is given (a model of `GQ 1 1` is `gq11`); Proposition 2.3 (condition (R) for every odd q: the Heisenberg-group argument of Lemmas 2.4–2.6), Section 2.6 (Theorem 2.22 and the weighted-ovoid congruence, depending on the Pantangi–Sin rank theorem [16]; Corollary 2.24 is the exception, formalised conditional on (R) and a spread), and all numerical results below. In the Lean form of Theorem 1.1, part (a) is unconditional for an abstract GQ, part (b) is prose and computation, and part (c) is conditional on (R); for q ≤ 31 (R) is supplied by explicit computation (Proposition 2.12), not by Lean. Ablation (layer 6) tests what the submitted proofs use, not logical necessity of hypotheses: for instance `hε` implies `hx` through `mem_Ssub_iff`.

**Reproduced computational record.** The shared supplement zip is shipped in the deposit; its unpacked tree was re-checked: all 397 entries of `SHA256SUMS` match. Re-runs of the Paper A scripts (stock Python 3 with numpy and OR-Tools; `ext2/hemi.py` additionally needs python-sat and was run on a second machine) reproduced every printed claim: `rankbig.py` for all odd primes q ≤ 31 (q = 31: v = 30784, rank₂(N) = 15873, rank₂(A) = 14912, (R) holds), `rankpp.py` for q = 9, 25, 27, `d0check.py` for q = 3, 5, 7, 11, `proof7.py`, `rank2.py`, `exh3.py`, `wt4.py`, `mod4.py`, `ext/gq.py`, `ext/h4.py`, `ext/w5.py`, `ext/inter.py`, `ext2/verify_q9.py`, `ext2/check_table_q9.py`, `ext2/polar.py`, `ext2/verify4.py`, `ext2/gen_rank.py`, `ext2/fr7.py`, `ext2/mod4pp.py`, `ext2/rankl.py`, and `ext2/hemi.py`. These re-runs are labelled *reproduced computation*. Separately, two own implementations, `independent_q9.py` (which parses the matrix h and Table 1 from the supplement's LaTeX source `paper/paperA.tex`, the source of the printed table) and `independent_ranks.py`, confirm the 3-ovoid (246 points; every one of the 820 t.i. lines in three points; 21/30 perpendicular counts; hyperbolic-line distribution) and the ranks for q = 3, 5, 7, 9, 11, 13, 17, 19, with an exhaustive enumeration of all 2¹⁶ elements of S at q = 3 reproducing Example 2.13 exactly and random elements of S at q = 5, 7, 9, 11, 13 (20 000, 20 000, 4000, 4000, 4000 elements respectively; all sizes ≡ ε(q+1) mod 4 and all sampled intersections even). Full logs with SHA-256 are recorded in `records/repro/LOG_SHA256SUMS.txt` and summarised in `REPRO.md`; `NUMBERS.md` traces every number. The manuscript and supplement are pinned by the deposit's `SHA256SUMS` and `PIN.md` (the deposit contains the Lean sources, the supplement zip, the independent scripts and all logs; no public repository URL or DOI is assigned yet). No supplement claim failed to reproduce. Until a public archive is assigned, an interim copy of the deposit can be requested from the author at jpbald93@gmail.com.

**The mod-4 test and the discovery.** Over GF(2), the conditions |ℓ ∩ X| ≡ m (mod 4) say that the first and the second elementary symmetric function of the coordinates of X on ℓ take the values m and C(m,2) modulo 2. Solving the linear conditions and substituting gives, for q = 7, 400 quadratic polynomials in 175 variables. For odd m at q = 3 and q = 7 some GF(2)-combination of them is the constant 1, so the conditions are contradictory; at q = 7 for m ≡ 2 (mod 4) there is no such combination (the residue m ≡ 0 (mod 4) was not tested; no contradiction is expected there, since 4-ovoids exist [4]), and at q = 5 there is none for any residue of m; for q = 9 there are 369 free variables, the 820 quadratic conditions have rank 450, and the constant 1 is not a combination of them for any residue of m. This is the test described in Section 2 and used in the computations of this section (`mod4.py`, `mod4pp.py` in the supplement; logs in `records/repro/`).

**Status of each numbered result.** *Lean* = a formal proof in the pinned tree; *Lean cond.* = formal proof conditional on condition (R); *reproduced computation* = re-run here and reproduced; *cited* = a published proof we quote; *prose* = paper proof, no Lean counterpart.

| result | status |
|---|---|
| Theorem 1.1(a) | Lean (`sumXP_size_mod4`, `Nf_sumXP`) |
| Theorem 1.1(b) | prose (Lemma 2.2 + Proposition 2.3); reproduced computation q ≤ 31; `gq_mod4` is the conditional wrapper, not a proof of (b) |
| Theorem 1.1(c) | Lean cond. on (R) (`odd_ovoid_imp_q_mod4`, `no_odd_ovoid`); no Lean instance of W(3,q) |
| Theorem 1.2 / Theorem 3.3 | 3-ovoid reproduced computation (independent programs agree); 7-ovoid by complementation; other existence cited [4], [8]; non-existence m = 1, 9 cited [17] via Lemma 3.2 |
| Theorem 1.3 / Theorem 2.22 | prose, depends on cited [16] |
| Lemma 2.1(a),(b) | geometry prose / structure fields `line_meets_XP`, `XP_inter_col`, `XP_inter_noncol`; GF(2) consequences Lean (`chi_XP_Nf`, `chi_XP_mem_Ssub`, `XP_inter_even`) |
| Lemma 2.1(c) | Lean (`dim_S`) |
| Lemma 2.2 | Lean (`sumXP_size_mod4` for the weight, `Nf_sumXP` for the parity) |
| Proposition 2.3 | prose; computational confirmation q ≤ 31 (Proposition 2.12) |
| Lemmas 2.4–2.6 | prose |
| Theorem 2.7 | Lean cond. on (R) + prose unconditional proof via Proposition 2.3 |
| Corollary 2.8 | Lean cond. on (R) (non-existence: `no_odd_ovoid`); existence cited [4] |
| Corollary 2.9 | prose (dual restatement of Theorem 2.7) |
| Corollary 2.10 | Lean cond. on (R) (`inter_even`); doubly-even clause prose |
| Corollary 2.11 | Lean cond. relation (`rankA_of_rankN`, given (R) and 2·rankN = …); both formulas prose (proof of Corollary 2.11; rank₂(A) also [16]; both possibly [1] or [22]); reproduced computation |
| Proposition 2.12 | reproduced computation (also discharges (R) for q ≤ 31) |
| Example 2.13 | reproduced computation (exhaustive independent check) |
| Lemma 2.14 | Lean: given-sum clause unconditional (`sumXP_size_mod4`); representation and weight clause cond. on (R) (`gq_mod4`); ovoid-size consequence via |T| mod 2, evenness, `ovoid_size` |
| Proposition 2.15 | reproduced computation |
| Lemma 2.17 | prose (standard weighted intriguing sets) |
| Lemma 2.18 | prose |
| Theorem 2.19 | prose |
| Theorem 2.20 | cited [16] (Tables 1 and 3 read) |
| Proposition 2.21 | reproduced computation |
| Proposition 2.23 | reproduced computation |
| Corollary 2.24 | Lean cond. on (R) (`no_mod4_c_spread`, spread cardinality and S-membership/parity as hypotheses) |
| Conjecture of Section 2.6 | open |
| Remark 2.25 | cited [14] + reproduced computation |
| Remark 2.26 | cited [12] + reproduced computation |
| Remark 2.16 | prose |
| Remark 2.27 | prose + computation |
| Lemma 3.1 | cited [4] (proof recalled) |
| Lemma 3.2 | cited [17] (proof recalled) |
| Theorem 3.3 / Table 1 | reproduced computation (Table 1 3-ovoid; complement gives 7-ovoid) |

**Layers 10–13.** Layer 10 definition bridges: `Bridge.lean` (seven bridge lemmas connecting the local definitions inside `GQ` to each other and to the prose notions; none constructs a finite-field model of W(3,q)). Layer 11 name/line anchors: every Lean name and every `File.lean:NN` anchor in this paper exists at the pinned commit and points at a declaration line; the statement sheet `STATEMENT_SHEET.md` carries the correspondence. Layer 12: two independent reviews on one frozen revision of this text, full remit each (including the two-inventory check), dispositions in `REVIEW_TRIAGE.md`; findings applied are listed there, and the changed text was re-reviewed. Layer 13: a blind re-formalisation of the formalised core by a model that wrote neither the Lean nor the reviews, and a statement-by-statement comparison, recorded in `LAYER13_BLIND.md`. The blind writer's structure has unconstrained rank fields and no GQ axioms, so the comparison compared statement formulations by inspection, not independent proof verification. The kernel accepts proof terms and their axiom reports (build and gate); mutation, contradiction, ablation and linter runs are diagnostic tests of the stated results and proofs (a heartbeat timeout is not a rejection), and layer 8 is a witness search, not a proof check. Layers 1–8 do not show that the formal statements express the prose; the bridges, anchors, reviews and blind comparison narrow that interpretation gap and do not close it.

## 6. Prior art

Searches were run on 2026-12-21 (arXiv API: `all:"m-ovoids"` (18 records), `all:"m-ovoids" AND all:"symplectic"`, `all:"3-ovoids"`, `all:"W(3,q)" AND all:"ovoid"`, `all:"modular equality" AND all:"ovoids"`, `all:"Smith and critical groups of polar graphs"`, `all:"triply even" AND all:"elliptic orthogonal"`; OpenAlex: title/abstract searches for `"m-ovoid"` (40 records), `m-ovoids W(3,q)`, `hemisystems tight sets generalised quadrangles`, `Smith critical groups polar graphs`, `Notes on binary codes related to the O(5,q) generalized quadrangle for odd q`, and `On the dimensions of certain LDPC codes based on q-regular bipartite graphs` (3 records; found [22]); full texts read for arXiv:1909.07954, arXiv:2305.06285, arXiv:2208.13023, arXiv:2111.07350, arXiv:1706.08175, arXiv:2611.13586, arXiv:2310.14739, arXiv:2406.03043; Mathlib v4.25.0 searched for ovoids, polar spaces and generalized quadrangles — nothing). The claim sheet, verdicts and search gaps are in `GATE.md` and `SCOUT.md` (40 rows).

**What the literature contains.** The overlap table below gives the overlap with earlier work.

| earlier work | what it covers | overlap with this paper |
|---|---|---|
| Pantangi–Sin [16, Tables 1, 3] | rank₂(A) = g+1 (n even) or g (n odd) for W(2n−1,q) and Q<sup>−</sup>(2n+1,q), q odd | Theorem 2.20 cited; rank₂(A) of W(3,q) = (q³+q+2)/2 follows for all odd q; nothing on parity of m |
| Sin–Xiang [22] (IEEE Trans. Inform. Theory 52 (2006) 3735–3737; found by a title search, not read) | binary incidence code of W(3,q) in deriving dimensions of certain LDPC codes | may contain rank₂(N) of Corollary 2.11; with [16] and Lemma 2.1(c) it would imply condition (R) |
| Gavrilyuk–Metsch–Pavese [12, Thm 1.1] | modular equality for m-ovoids of elliptic quadrics Q<sup>−</sup>(2r+1,q) | 2-part is the content of Remark 2.26 for elliptic quadrics; no symplectic statement |
| Bagchi–Brouwer–Wilbrink [1] (not read, metadata only) | binary codes of O(5,q) for odd q | may contain rank₂(N) of Corollary 2.11 and Proposition 2.3 |
| Bamberg–Kelly–Law–Penttila [3]; Bamberg–Law–Penttila [4] | tight sets and m-ovoids; the question; intriguing-set identity; tight-set intersection | Lemma 3.1 and the question are cited; no parity restriction |
| Feng–Wang–Xiang [11]; Feng–Li–Tao [9]; De Beule–Mannaert–Smaldore [5] | constructions and bounds for m-ovoids of polar spaces | no non-existence restriction of parity type; bounds are for rank > 2 |
| Kasai–Nogata [13] | triply even binary codes from elliptic orthogonal graphs, n = 2, q ≡ 3 (mod 4) | related in method (codes from graph rows), different graph and no m-ovoid statement |
| Cossidente–Culbert–Ebert–Marino [8]; Kelly [14]; Segre [19]; Cameron–Goethals–Seidel [7] | existence of even m-ovoids and (q+1)/2-ovoids; field reduction; classical bounds for Q<sup>−</sup>(5,q) | cited as stated |

**What is new in this paper.** The paper gives an independent proof of the modulo-4 rule for sets in S (Theorem 2.7) and of its rank-2 consequences, and constructs the 3-ovoid of W(3,9). Priority for the rule and for the rank formulas remains undetermined: [16] gives rank₂(A); [1] or [22] may give rank₂(N), and a source that states rank₂(N) together with [16] and Lemma 2.1(c) gives condition (R); if a source gives condition (R) directly, self-intersection parity and the weight rule follow from the neighbourhood intersections as in the proof of Corollary 2.10. We claim no priority over the mathematics where the overlap table shows earlier work. We state only the existential answer for [4, Section 9]; we could not check its published wording, in particular whether it speaks of larger characteristic or of larger field order q. Neither [1] nor [22] was read, so the overlap with them remains "may be contained in them".

**Coverage limits.** Bagchi–Brouwer–Wilbrink [1] could not be read (publisher metadata only); Sin and Xiang [22] was found by an OpenAlex title search on 2026-12-21 and was not read; the Bamberg–Law–Penttila [4] and Cossidente–Culbert–Ebert–Marino [8] full texts were not opened (the question, Theorem 4.3 and the existence statements are paraphrased from the draft; they were not re-read in the published text); no citation index (Scopus, zbMATH) was queried; theses and conference talks were not searched. The web search for 3-ovoids of W(3,9) was short. These gaps are recorded in `GATE.md`.

## 7. Limits

For an abstract generalised quadrangle with the standard counting axioms as fields, the Lean development proves unconditionally Lemma 2.1(c), Lemma 2.2, the GF(2) consequences of Lemma 2.1 and the given-sum clause of Lemma 2.14; conditional on condition (R) it proves the weight clause of Lemma 2.14, Theorem 2.7, the non-existence clause of Corollary 2.8, the intersection clause of Corollary 2.10, the relation in Corollary 2.11 (which also assumes its rank formula) and Corollary 2.24 (with a spread). No Lean instance of W(3,q) is constructed. It does not formalise the Heisenberg-group proof of Proposition 2.3, the representation-theoretic argument of Section 2.6, or any numerical statement; those are paper proofs or reproduced computations as labelled in Section 5. The hypothesis on (R) in the formalised parity theorem is therefore a real hypothesis: for a general generalised quadrangle it can fail (Proposition 2.15, Q(4,q)). The computer-assisted statement of Theorem 3.3 is about an explicit coordinate set; it does not depend on the search, but the search itself is not certified. The assertions about the literature follow the searches recorded in Section 6 and are subject to the coverage limits stated there. No new existence result is claimed for q ≡ 1 (mod 4) beyond q = 9 (the structural statements hold for all odd q), and nothing is claimed about the existence of 3-ovoids with other stabilisers.

## 8. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking scripts, to run the prior-art searches, the numerical checks and the verification battery, and to draft this paper. The research idea, the choice of problem and the direction of the work were the author's, and the assistant worked under the author's direction throughout. The author reviewed the paper, checked each numbered statement against its informal counterpart by hand, and takes responsibility for all content. Every formalised statement is checked by the Lean kernel; where a numbered result has no Lean formalisation, the paper says so in its verification section.

## References

References keep the draft numbering; [22] is appended.

* [1] B. Bagchi, A. E. Brouwer, H. A. Wilbrink, *Notes on binary codes related to the O(5,q) generalized quadrangle for odd q*, Geom. Dedicata 39 (1991) 339–355.
* [2] J. Bald, *m-ovoids of W(3,q) with m odd for q ≡ 1 (mod 4): new examples, a classification for q = 9, and collineations*, draft, December 2026.
* [3] J. Bamberg, S. Kelly, M. Law, T. Penttila, *Tight sets and m-ovoids of finite polar spaces*, J. Combin. Theory Ser. A 114 (2007) 1293–1314.
* [4] J. Bamberg, M. Law, T. Penttila, *Tight sets and m-ovoids of generalised quadrangles*, Combinatorica 29 (2009) 1–17.
* [5] J. De Beule, J. Mannaert, V. Smaldore, *Some non-existence results on m-ovoids in classical polar spaces*, European J. Combin. 118 (2024) 103943; arXiv:2305.06285.
* [6] A. E. Brouwer, C. A. van Eijl, *On the p-rank of the adjacency matrices of strongly regular graphs*, J. Algebraic Combin. 1 (1992) 329–346.
* [7] P. J. Cameron, J.-M. Goethals, J. J. Seidel, *Strongly regular graphs having strongly regular subconstituents*, J. Algebra 55 (1978) 257–280.
* [8] A. Cossidente, C. Culbert, G. L. Ebert, G. Marino, *On m-ovoids of W₃(q)*, Finite Fields Appl. 14 (2008) 76–84.
* [9] T. Feng, W. Li, R. Tao, *On m-ovoids of finite classical polar spaces with an irreducible transitive automorphism group*, Sci. China Math. 67 (2024), no. 3; arXiv:2208.13023.
* [10] T. Feng, R. Tao, *An infinite family of m-ovoids of Q(4,q)*, arXiv:1905.06085, 2019.
* [11] T. Feng, Y. Wang, Q. Xiang, *On m-ovoids of symplectic polar spaces*, J. Combin. Theory Ser. A 175 (2020); arXiv:1909.07954.
* [12] A. L. Gavrilyuk, K. Metsch, F. Pavese, *A modular equality for m-ovoids of elliptic quadrics*, Bull. Lond. Math. Soc. 55 (2023) 1957–1970.
* [13] Y. Kasai, Y. Nogata, *Maximal triply even binary codes from elliptic orthogonal graphs*, arXiv:2611.13586, 2026.
* [14] S. Kelly, *Constructions of intriguing sets of polar spaces from field reduction and derivation*, Des. Codes Cryptogr. 43 (2007) 1–8.
* [15] J. M. Lataille, P. Sin, P. H. Tiep, *The modulo 2 structure of rank 3 permutation modules for odd characteristic symplectic groups*, J. Algebra 268 (2003) 463–483.
* [16] V. R. T. Pantangi, P. Sin, *Smith and critical groups of polar graphs*, J. Combin. Theory Ser. A 167 (2019) 460–498; arXiv:1706.08175.
* [17] S. E. Payne, J. A. Thas, *Finite Generalized Quadrangles*, 2nd ed., European Mathematical Society, 2009.
* [18] B. Qvist, *Some remarks concerning curves of the second degree in a finite plane*, Ann. Acad. Sci. Fenn. Ser. A I 134 (1952).
* [19] B. Segre, *Forme e geometrie hermitiane, con particolare riguardo al caso finito*, Ann. Mat. Pura Appl. (4) 70 (1965) 1–201.
* [20] J. A. Thas, *Ovoids and spreads of finite classical polar spaces*, Geom. Dedicata 10 (1981) 135–143.
* [21] J. A. Thas, *Interesting pointsets in generalized quadrangles and partial geometries*, Linear Algebra Appl. 114/115 (1989) 103–131.
* [22] P. Sin, Q. Xiang, *On the dimensions of certain LDPC codes based on q-regular bipartite graphs*, IEEE Trans. Inform. Theory 52 (2006) 3735–3737.
