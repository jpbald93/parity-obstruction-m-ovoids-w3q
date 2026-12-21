import Mathlib.Tactic
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.SymmDiff
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# The parity obstruction for m-ovoids of W(3,q)

Abstract finite generalized quadrangle model of order (s,t), s and t odd (with the standard
counting axioms of a generalized quadrangle of order (s,t) as fields), and the linear
algebra over GF(2) behind Section 2 of the paper:

* Lemma 2.1 (a)-(c): `chi_XP_mem_Ssub`, `XP_inter_even`, `dot_chiXP_chiXP`, `dim_S`;
* Lemma 2.2 and Theorem 2.7 (general (s,t) form, Lemma 2.14): `sumXP_size_mod4`, `gq_mod4`;
* Theorem 2.7 for W(3,q) and Corollary 2.8: `odd_ovoid_imp_q_mod4`, `no_odd_ovoid`;
* Corollary 2.10: `inter_even`;
* Corollary 2.11: `rankA_of_rankN`;
* Corollary 2.24: `no_mod4_c_spread`.
-/

open Finset
open scoped symmDiff

namespace MOvoidA

/-- A finite generalized quadrangle of order `(s,t)` with `s,t` odd, with its incidence
and standard counting axioms as fields. -/
structure GQ (s t : ℕ) where
  hs : Odd s
  ht : Odd t
  Pt : Type
  Line : Type
  ptFintype : Fintype Pt
  lineFintype : Fintype Line
  ptDecEq : DecidableEq Pt
  lineDecEq : DecidableEq Line
  ptExists : Nonempty Pt
  lineExists : Nonempty Line
  on : Pt → Line → Prop
  onDec : DecidableRel on
  n_ptsOnLine : ∀ l, (univ.filter (fun P => on P l)).card = s + 1
  n_linesThrough : ∀ P, (univ.filter (fun l => on P l)).card = t + 1
  col : Pt → Pt → Prop
  colDec : DecidableRel col
  col_iff : ∀ P Q, col P Q ↔ ∃ l, on P l ∧ on Q l
  col_self : ∀ P, col P P
  unique_line : ∀ P Q, P ≠ Q → col P Q → ∃! l, on P l ∧ on Q l
  gq_axiom : ∀ P l, ¬ on P l → ∃! Q, on Q l ∧ col P Q
  XP_card : ∀ P, (univ.filter (fun Q => Q ≠ P ∧ col P Q)).card = s * (t + 1)
  XP_inter_col : ∀ P Q, P ≠ Q → col P Q →
      (univ.filter (fun R => R ≠ P ∧ col P R ∧ R ≠ Q ∧ col Q R)).card = s - 1
  XP_inter_noncol : ∀ P Q, P ≠ Q → ¬ col P Q →
      (univ.filter (fun R => R ≠ P ∧ col P R ∧ R ≠ Q ∧ col Q R)).card = t + 1
  line_meets_XP : ∀ P l, (univ.filter (fun Q => on Q l ∧ Q ≠ P ∧ col P Q)).card = s ∨
                          (univ.filter (fun Q => on Q l ∧ Q ≠ P ∧ col P Q)).card = 1
  card_pt : Fintype.card Pt = (s + 1) * (s * t + 1)
  card_line : Fintype.card Line = (t + 1) * (s * t + 1)

attribute [instance] GQ.ptFintype GQ.lineFintype GQ.ptDecEq GQ.lineDecEq GQ.onDec GQ.colDec

lemma zmod2_cases (a : ZMod 2) : a = 0 ∨ a = 1 := by
  have hv : a.val < 2 := a.val_lt
  have hcast : ((a.val : ℕ) : ZMod 2) = a := ZMod.natCast_zmod_val a
  have : a.val = 0 ∨ a.val = 1 := by omega
  rcases this with h0 | h1
  · left; rw [← hcast, h0]; simp
  · right; rw [← hcast, h1]; simp

lemma zmod2_add_self (a : ZMod 2) : a + a = 0 := by
  rcases zmod2_cases a with h | h <;> rw [h] <;> decide

lemma zmod2_add_eq_zero_iff (a b : ZMod 2) : a + b = 0 ↔ a = b := by
  constructor
  · intro h
    calc a = a + 0 := by simp
      _ = a + (b + b) := by rw [zmod2_add_self b]
      _ = (a + b) + b := by ring
      _ = b := by rw [h]; simp
  · rintro rfl
    exact zmod2_add_self a

lemma zmod4_odd_cases {n : ℕ} (h : Odd n) : (n : ZMod 4) = 1 ∨ (n : ZMod 4) = 3 := by
  obtain ⟨k, hk⟩ := h
  have hv : (n : ZMod 4).val = 1 ∨ (n : ZMod 4).val = 3 := by
    rw [ZMod.val_natCast, hk]; omega
  have hcast : (((n : ZMod 4).val : ℕ) : ZMod 4) = (n : ZMod 4) := ZMod.natCast_zmod_val _
  rcases hv with h1 | h3
  · left; rw [← hcast, h1]; rfl
  · right; rw [← hcast, h3]; rfl

namespace GQ

variable {s t : ℕ} (G : GQ s t)

/-! ### Basic sets -/

/-- `X_P = P^\perp \setminus {P}`. -/
def XP (P : G.Pt) : Finset G.Pt := univ.filter (fun Q => Q ≠ P ∧ G.col P Q)

/-- The points of a line. -/
def linePts (l : G.Line) : Finset G.Pt := univ.filter (fun Q => G.on Q l)

/-- The lines through a point. -/
def linesThrough (P : G.Pt) : Finset G.Line := univ.filter (fun l => G.on P l)

/-- The characteristic vector of a set of points. -/
def chi (A : Finset G.Pt) : G.Pt → ZMod 2 := fun Q => if Q ∈ A then 1 else 0

/-- The support of a vector in `GF(2)^P`. -/
def supp (x : G.Pt → ZMod 2) : Finset G.Pt := univ.filter (fun Q => x Q ≠ 0)

/-- The weight of a vector in `GF(2)^P`. -/
def size (x : G.Pt → ZMod 2) : ℕ := (G.supp x).card

/-- The standard dot product over GF(2). -/
def dot (x y : G.Pt → ZMod 2) : ZMod 2 := ∑ Q, x Q * y Q

/-- The line-point incidence map `N` over GF(2). -/
def Nf (x : G.Pt → ZMod 2) (l : G.Line) : ZMod 2 := ∑ Q ∈ G.linePts l, x Q

def Nmap : (G.Pt → ZMod 2) →ₗ[ZMod 2] (G.Line → ZMod 2) where
  toFun := G.Nf
  map_add' x y := by
    ext l
    simp [Nf, Finset.sum_add_distrib]
  map_smul' c x := by
    ext l
    simp [Nf, Finset.mul_sum]

lemma card_XP (P : G.Pt) : (G.XP P).card = s * (t + 1) := G.XP_card P

lemma mem_XP {P Q : G.Pt} : Q ∈ G.XP P ↔ Q ≠ P ∧ G.col P Q := by
  simp [XP]

lemma mem_linePts {l : G.Line} {Q : G.Pt} : Q ∈ G.linePts l ↔ G.on Q l := by
  simp [linePts]

lemma mem_linesThrough {P : G.Pt} {l : G.Line} : l ∈ G.linesThrough P ↔ G.on P l := by
  simp [linesThrough]

/-- Lemma 2.1(b): two distinct neighbourhoods meet in an even number of points. -/
lemma XP_inter_even (P Q : G.Pt) (hPQ : P ≠ Q) :
    Even ((G.XP P ∩ G.XP Q).card) := by
  have hinter : G.XP P ∩ G.XP Q =
      univ.filter (fun R => R ≠ P ∧ G.col P R ∧ R ≠ Q ∧ G.col Q R) := by
    ext R
    simp [XP, and_assoc]
  rw [hinter]
  by_cases hc : G.col P Q
  · rw [G.XP_inter_col P Q hPQ hc]
    obtain ⟨k, hk⟩ := G.hs
    exact ⟨k, by rw [hk]; omega⟩
  · rw [G.XP_inter_noncol P Q hPQ hc]
    obtain ⟨k, hk⟩ := G.ht
    exact ⟨k + 1, by rw [hk]; omega⟩

/-! ### The space `S` and Lemma 2.1(a),(c) -/

def oneFun : G.Line → ZMod 2 := fun _ => 1

/-- The subspace `S` of point sets meeting all lines in the same parity. -/
def Ssub : Submodule (ZMod 2) (G.Pt → ZMod 2) :=
  Submodule.comap G.Nmap (Submodule.span (ZMod 2) ({G.oneFun} : Set (G.Line → ZMod 2)))

lemma mem_Ssub_iff (x : G.Pt → ZMod 2) :
    x ∈ G.Ssub ↔ ∃ c : ZMod 2, ∀ l, G.Nf x l = c := by
  constructor
  · intro hx
    change G.Nmap x ∈ Submodule.span (ZMod 2) ({G.oneFun} : Set (G.Line → ZMod 2)) at hx
    rw [Submodule.mem_span_singleton] at hx
    obtain ⟨c, hc⟩ := hx
    refine ⟨c, fun l => ?_⟩
    have := congrFun hc l
    simpa [oneFun, Nmap] using this.symm
  · intro hx
    change G.Nmap x ∈ Submodule.span (ZMod 2) ({G.oneFun} : Set (G.Line → ZMod 2))
    rw [Submodule.mem_span_singleton]
    obtain ⟨c, hc⟩ := hx
    refine ⟨c, ?_⟩
    ext l
    simp [oneFun, Nmap, hc l]

lemma Nf_chi (A : Finset G.Pt) (l : G.Line) :
    G.Nf (G.chi A) l = (((G.linePts l) ∩ A).card : ZMod 2) := by
  classical
  rw [Nf]
  have h1 : (∑ Q ∈ G.linePts l, G.chi A Q) =
      ∑ Q ∈ G.linePts l, (if Q ∈ A then (1 : ZMod 2) else 0) := rfl
  rw [h1, ← Finset.sum_filter]
  have hf : (G.linePts l).filter (fun Q => Q ∈ A) = G.linePts l ∩ A := by
    ext Q; simp [and_comm]
  rw [hf]
  simp

lemma natCast_two_one (h : Odd s) : (s : ZMod 2) = 1 := by
  obtain ⟨k, hk⟩ := h
  rw [hk]
  push_cast
  have h2 : (2 : ZMod 2) = 0 := (ZMod.natCast_eq_zero_iff 2 2).mpr (by decide)
  rw [h2]; ring

/-- Lemma 2.1(a): `X_P ∈ S` and its line parity is 1. -/
lemma chi_XP_Nf (P : G.Pt) (l : G.Line) :
    G.Nf (G.chi (G.XP P)) l = 1 := by
  rw [Nf_chi]
  have hinter : G.linePts l ∩ G.XP P =
      univ.filter (fun Q => G.on Q l ∧ Q ≠ P ∧ G.col P Q) := by
    ext Q; simp [linePts, XP, and_left_comm]
  rw [hinter]
  rcases G.line_meets_XP P l with h | h
  · rw [h]; exact natCast_two_one G.hs
  · rw [h]; simp

lemma chi_XP_mem_Ssub (P : G.Pt) : G.chi (G.XP P) ∈ G.Ssub := by
  rw [mem_Ssub_iff]
  exact ⟨1, fun l => G.chi_XP_Nf P l⟩

/-- The span of the sets `X_P` and the rank of the collinearity matrix over GF(2). -/
def spanXP : Submodule (ZMod 2) (G.Pt → ZMod 2) :=
  Submodule.span (ZMod 2) (Set.range (fun P : G.Pt => G.chi (G.XP P)))

noncomputable def rankA : ℕ := Module.finrank (ZMod 2) G.spanXP

noncomputable def rankN : ℕ := Module.finrank (ZMod 2) (LinearMap.range G.Nmap)

/-- Condition (R): the sets `X_P` span `S`. -/
def ConditionR : Prop := G.spanXP = G.Ssub

lemma kerN_le_Ssub : LinearMap.ker G.Nmap ≤ G.Ssub := by
  intro x hx
  rw [mem_Ssub_iff]
  refine ⟨0, fun l => ?_⟩
  have h : G.Nmap x = 0 := hx
  have := congrFun h l
  simpa [Nmap] using this

lemma spanXP_le_Ssub : G.spanXP ≤ G.Ssub := by
  rw [spanXP, Submodule.span_le]
  rintro _ ⟨P, rfl⟩
  exact G.chi_XP_mem_Ssub P

lemma chi_mem_spanXP (P : G.Pt) : G.chi (G.XP P) ∈ G.spanXP :=
  Submodule.subset_span ⟨P, rfl⟩

/-! ### Lemma 2.1(c): dimension of `S` -/

lemma finrank_ker_restrict :
    Module.finrank (ZMod 2) (LinearMap.ker (G.Nmap.comp G.Ssub.subtype)) =
      Module.finrank (ZMod 2) (LinearMap.ker G.Nmap) := by
  let e : LinearMap.ker (G.Nmap.comp G.Ssub.subtype) ≃ₗ[ZMod 2] LinearMap.ker G.Nmap :=
  { toFun := fun z => ⟨z.1.1, by
      have hz : G.Nmap z.1 = 0 := z.2
      simpa using hz⟩
    invFun := fun w => ⟨⟨w.1, G.kerN_le_Ssub w.2⟩, by
      change G.Nmap w.1 = 0
      exact w.2⟩
    map_add' := by intro a b; ext Q; rfl
    map_smul' := by intro c a; ext Q; rfl
    left_inv := by intro z; rfl
    right_inv := by intro w; rfl }
  exact e.finrank_eq

lemma dim_S : Module.finrank (ZMod 2) G.Ssub = Fintype.card G.Pt - G.rankN + 1 := by
  let φ := G.Nmap.comp G.Ssub.subtype
  have hrange : LinearMap.range φ = Submodule.span (ZMod 2) ({G.oneFun} : Set (G.Line → ZMod 2)) := by
    apply le_antisymm
    · rintro y ⟨x, rfl⟩
      exact x.2
    · intro y hy
      rw [Submodule.mem_span_singleton] at hy
      obtain ⟨c, rfl⟩ := hy
      obtain ⟨P0⟩ := G.ptExists
      refine ⟨⟨c • G.chi (G.XP P0), G.Ssub.smul_mem c (G.chi_XP_mem_Ssub P0)⟩, ?_⟩
      ext l
      change G.Nf (c • G.chi (G.XP P0)) l = (c • G.oneFun) l
      simp only [Nf, Pi.smul_apply, smul_eq_mul, oneFun, mul_one]
      rw [← Finset.mul_sum]
      have hsum : (∑ i ∈ G.linePts l, G.chi (G.XP P0) i) = 1 := G.chi_XP_Nf P0 l
      rw [hsum, mul_one]
  have hφ := LinearMap.finrank_range_add_finrank_ker φ
  rw [hrange] at hφ
  have hone : Module.finrank (ZMod 2) (Submodule.span (ZMod 2) ({G.oneFun} : Set (G.Line → ZMod 2))) = 1 := by
    rw [show Submodule.span (ZMod 2) ({G.oneFun} : Set (G.Line → ZMod 2)) = (ZMod 2) ∙ G.oneFun from rfl]
    apply finrank_span_singleton
    intro h
    obtain ⟨l0⟩ := G.lineExists
    have := congrFun h l0
    simp [oneFun] at this
  have hN := LinearMap.finrank_range_add_finrank_ker G.Nmap
  have hdimV : Module.finrank (ZMod 2) (G.Pt → ZMod 2) = Fintype.card G.Pt := by simp
  rw [hdimV] at hN
  have hker := G.finrank_ker_restrict
  change Module.finrank (ZMod 2) (LinearMap.ker φ) = _ at hker
  -- dim S = dim (range φ) + dim (ker φ) = 1 + finrank ker N
  have hs : Module.finrank (ZMod 2) G.Ssub = Module.finrank (ZMod 2) (LinearMap.ker G.Nmap) + 1 := by
    rw [← hφ, hone, hker, add_comm]
  -- finrank ker N + rankN = |Pt|
  have hsplit : Module.finrank (ZMod 2) (LinearMap.ker G.Nmap) + G.rankN = Fintype.card G.Pt := by
    have := hN
    rw [add_comm] at this
    exact this
  omega

/-- The equivalence between condition (R) and the rank identity. -/
lemma conditionR_of_rank_eq (h : G.rankA = Fintype.card G.Pt - G.rankN + 1) : G.ConditionR := by
  have hle := G.spanXP_le_Ssub
  have hdim : Module.finrank (ZMod 2) G.spanXP = Module.finrank (ZMod 2) G.Ssub := by
    change G.rankA = _
    rw [G.dim_S]
    exact h
  exact Submodule.eq_of_le_of_finrank_eq hle hdim

lemma conditionR_rank_eq (hR : G.ConditionR) :
    G.rankA = Fintype.card G.Pt - G.rankN + 1 := by
  have hdim : Module.finrank (ZMod 2) G.spanXP = Module.finrank (ZMod 2) G.Ssub := by
    rw [hR]
  change Module.finrank (ZMod 2) G.spanXP = _
  rw [hdim, G.dim_S]

/-! ### The dot product and even intersections -/

lemma supp_chi (A : Finset G.Pt) : G.supp (G.chi A) = A := by
  ext Q; simp [supp, chi]

lemma size_chi (A : Finset G.Pt) : G.size (G.chi A) = A.card := by
  simp [size, supp_chi]

lemma dot_eq_card_inter_supp (x y : G.Pt → ZMod 2) :
    G.dot x y = ((G.supp x ∩ G.supp y).card : ZMod 2) := by
  classical
  have hpt : ∀ Q, x Q * y Q =
      (if Q ∈ G.supp x ∩ G.supp y then (1 : ZMod 2) else 0) := by
    intro Q
    rcases zmod2_cases (x Q) with hx | hx <;> rcases zmod2_cases (y Q) with hy | hy <;>
      simp [supp, hx, hy]
  rw [dot]
  rw [Finset.sum_congr rfl (fun Q _ => hpt Q)]
  rw [← Finset.sum_filter]
  have hf : (univ : Finset G.Pt).filter (fun Q => Q ∈ G.supp x ∩ G.supp y) =
      G.supp x ∩ G.supp y := by
    ext Q; simp
  rw [hf]
  simp

lemma dot_chiXP_chiXP (P Q : G.Pt) :
    G.dot (G.chi (G.XP P)) (G.chi (G.XP Q)) = 0 := by
  rw [dot_eq_card_inter_supp, supp_chi, supp_chi, ZMod.natCast_eq_zero_iff_even]
  by_cases hPQ : P = Q
  · subst hPQ
    have : G.XP P ∩ G.XP P = G.XP P := by simp
    rw [this, G.card_XP P]
    obtain ⟨k, hk⟩ := G.ht
    refine ⟨s * (k + 1), ?_⟩
    rw [hk]; ring
  · exact G.XP_inter_even P Q hPQ

/-- A finite sum of characteristic vectors of the sets `X_P`. -/
def sumXP (T : Finset G.Pt) : G.Pt → ZMod 2 := ∑ P ∈ T, G.chi (G.XP P)

lemma Nf_sumXP (T : Finset G.Pt) (l : G.Line) :
    G.Nf (G.sumXP T) l = (T.card : ZMod 2) := by
  rw [Nf]
  simp only [sumXP, Finset.sum_apply]
  rw [Finset.sum_comm]
  have : ∀ P ∈ T, (∑ Q ∈ G.linePts l, G.chi (G.XP P) Q) = 1 := by
    intro P _
    exact G.chi_XP_Nf P l
  rw [Finset.sum_congr rfl this]
  simp

lemma dot_sumXP_chiXP (T : Finset G.Pt) (P : G.Pt) :
    G.dot (G.sumXP T) (G.chi (G.XP P)) = 0 := by
  rw [dot]
  simp only [sumXP, Finset.sum_apply]
  have h1 : ∀ Q, (∑ P' ∈ T, G.chi (G.XP P') Q) * G.chi (G.XP P) Q =
      ∑ P' ∈ T, G.chi (G.XP P') Q * G.chi (G.XP P) Q := by
    intro Q; rw [Finset.sum_mul]
  rw [Finset.sum_congr rfl (fun Q _ => h1 Q)]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro P' _
  exact G.dot_chiXP_chiXP P' P

lemma exists_sumXP_of_mem_Ssub (hR : G.ConditionR) {x : G.Pt → ZMod 2} (hx : x ∈ G.Ssub) :
    ∃ T : Finset G.Pt, x = G.sumXP T := by
  have hx' : x ∈ G.spanXP := by rw [hR]; exact hx
  rw [spanXP, Submodule.mem_span_range_iff_exists_fun] at hx'
  obtain ⟨c, hc⟩ := hx'
  refine ⟨univ.filter (fun P => c P ≠ 0), ?_⟩
  rw [← hc, sumXP]
  have hterm : ∀ P, c P • G.chi (G.XP P) =
      if c P ≠ 0 then G.chi (G.XP P) else 0 := by
    intro P
    rcases zmod2_cases (c P) with h | h <;> rw [h] <;> simp
  rw [Finset.sum_congr rfl (fun P _ => hterm P)]
  rw [← Finset.sum_filter]

/-! ### The mod-4 counting lemmas -/

lemma even_of_zmod2_zero {n : ℕ} (h : (n : ZMod 2) = 0) : Even n :=
  ZMod.natCast_eq_zero_iff_even.mp h

/-- Cardinality identity: adding `chi B` changes the weight by `|B| - 2|supp ∩ B|`. -/
lemma size_add_chi_card (x : G.Pt → ZMod 2) (B : Finset G.Pt) :
    G.size (x + G.chi B) + 2 * (G.supp x ∩ B).card = G.size x + B.card := by
  classical
  have h11 : (1 : ZMod 2) + 1 = 0 := by decide
  have hsupp_add : G.supp (x + G.chi B) = G.supp x ∆ B := by
    ext Q
    rcases zmod2_cases (x Q) with h | h <;> by_cases hB : Q ∈ B <;>
      simp [supp, chi, h, hB, Finset.mem_symmDiff, h11]
  rw [size, hsupp_add]
  -- cardinality of symmetric difference
  have hdisj1 : Disjoint (G.supp x \ B) (B \ G.supp x) := by
    rw [Finset.disjoint_iff_inter_eq_empty]
    ext Q; simp [Finset.mem_sdiff]; tauto
  have hsymm : G.supp x ∆ B = (G.supp x \ B) ∪ (B \ G.supp x) := rfl
  rw [hsymm, Finset.card_union_of_disjoint hdisj1]
  have hcard1 := Finset.card_sdiff_add_card_inter (G.supp x) B
  have hcard2 := Finset.card_sdiff_add_card_inter B (G.supp x)
  rw [Finset.inter_comm B (G.supp x)] at hcard2
  simp only [size]
  omega

lemma size_add_chi_mod4 (x : G.Pt → ZMod 2) (B : Finset G.Pt)
    (hB : Even (G.supp x ∩ B).card) :
    (G.size (x + G.chi B) : ZMod 4)
      = (G.size x : ZMod 4) + (B.card : ZMod 4) := by
  have h := G.size_add_chi_card x B
  have hcast : (((G.size (x + G.chi B)) + 2 * (G.supp x ∩ B).card : ℕ) : ZMod 4)
      = (((G.size x) + B.card : ℕ) : ZMod 4) := by rw [← h]
  push_cast at hcast
  have h2 : (2 : ZMod 4) * (((G.supp x ∩ B).card : ℕ) : ZMod 4) = 0 := by
    obtain ⟨k, hk⟩ := hB
    rw [hk]
    push_cast
    have h4 : (4 : ZMod 4) = 0 := (ZMod.natCast_eq_zero_iff 4 4).mpr (by decide)
    ring_nf
    rw [h4]; ring
  rw [h2, add_zero] at hcast
  exact hcast

lemma dot_sumXP_chiXP_zero (T : Finset G.Pt) (P : G.Pt) :
    Even ((G.supp (G.sumXP T) ∩ G.XP P).card) := by
  have h := G.dot_sumXP_chiXP T P
  rw [dot_eq_card_inter_supp, supp_chi, ZMod.natCast_eq_zero_iff_even] at h
  exact h

/-- Lemma 2.2 / Lemma 2.14 (sums): `|Σ X_P| ≡ |T| · s(t+1) (mod 4)`. -/
lemma sumXP_size_mod4 (T : Finset G.Pt) :
    (G.size (G.sumXP T) : ZMod 4)
      = (T.card : ZMod 4) * ((s * (t + 1) : ℕ) : ZMod 4) := by
  classical
  induction T using Finset.induction_on with
  | empty =>
      simp [sumXP, size, supp]
  | @insert P T hP ih =>
      have hsum : G.sumXP (insert P T) = G.sumXP T + G.chi (G.XP P) := by
        rw [sumXP, Finset.sum_insert hP, sumXP, add_comm]
      rw [hsum]
      have hsize := G.size_add_chi_mod4 (G.sumXP T) (G.XP P) (G.dot_sumXP_chiXP_zero T P)
      rw [hsize, ih, G.card_XP P, Finset.card_insert_of_notMem hP]
      push_cast
      ring

/-- The parity of a sum of sets `X_P` is the parity of the number of terms. -/
lemma parity_sumXP (T : Finset G.Pt) (l : G.Line) :
    G.Nf (G.sumXP T) l = (T.card : ZMod 2) := G.Nf_sumXP T l

/-! ### Lemma 2.14 and Theorem 2.7 -/

/-- Lemma 2.14: for a generalized quadrangle of order `(s,t)`, `s,t` odd, under condition (R),
a set in `S` with line parity `ε` has `ε · s(t+1)` points modulo 4. -/
theorem gq_mod4 (hR : G.ConditionR) (x : G.Pt → ZMod 2) (hx : x ∈ G.Ssub)
    (ε : ZMod 2) (hε : ∀ l, G.Nf x l = ε) :
    ∃ T : Finset G.Pt, x = G.sumXP T ∧ (T.card : ZMod 2) = ε ∧
      (G.size x : ZMod 4) = (T.card : ZMod 4) * ((s * (t + 1) : ℕ) : ZMod 4) := by
  obtain ⟨T, rfl⟩ := G.exists_sumXP_of_mem_Ssub hR hx
  refine ⟨T, rfl, ?_, G.sumXP_size_mod4 T⟩
  -- Nf (sumXP T) l = T.card, and equals ε
  obtain ⟨l0⟩ := G.lineExists
  have := hε l0
  rw [G.Nf_sumXP] at this
  exact this

/-- An m-ovoid of a generalized quadrangle. -/
def IsMOvoid (m : ℕ) (O : Finset G.Pt) : Prop :=
  ∀ l : G.Line, (O ∩ G.linePts l).card = m

lemma chi_ovoid_mem_Ssub {m : ℕ} {O : Finset G.Pt} (hO : G.IsMOvoid m O) :
    G.chi O ∈ G.Ssub := by
  rw [mem_Ssub_iff]
  refine ⟨(m : ZMod 2), fun l => ?_⟩
  rw [Nf_chi]
  have : G.linePts l ∩ O = O ∩ G.linePts l := Finset.inter_comm _ _
  rw [this, hO l]

lemma sum_lines_inter_card (O : Finset G.Pt) :
    (∑ l : G.Line, (O ∩ G.linePts l).card) = O.card * (t + 1) := by
  classical
  have h1 : ∀ l : G.Line, (O ∩ G.linePts l).card =
      ∑ P ∈ O, (if G.on P l then 1 else 0) := by
    intro l
    rw [← Finset.sum_filter]
    have hset : O.filter (fun P => G.on P l) = O ∩ G.linePts l := by
      ext P; simp [linePts]
    rw [← hset]
    simp
  simp only [h1]
  rw [Finset.sum_comm]
  have h2 : ∀ P : G.Pt, (∑ l : G.Line, if G.on P l then 1 else 0) = t + 1 := by
    intro P
    rw [← Finset.sum_filter]
    have hset : (univ : Finset G.Line).filter (fun l => G.on P l) = G.linesThrough P := by
      ext l; simp [linesThrough]
    rw [hset]
    simpa [linesThrough] using G.n_linesThrough P
  simp only [h2]
  simp

lemma ovoid_size {m : ℕ} {O : Finset G.Pt} (hO : G.IsMOvoid m O) :
    O.card = m * (s * t + 1) := by
  have hsum := G.sum_lines_inter_card O
  have hleft : (∑ l : G.Line, (O ∩ G.linePts l).card) = Fintype.card G.Line * m := by
    rw [Finset.sum_congr rfl (fun l _ => hO l)]
    simp [Finset.sum_const]
  rw [hleft, G.card_line] at hsum
  have htpos : 0 < t + 1 := by omega
  have h2 : O.card * (t + 1) = (m * (s * t + 1)) * (t + 1) := by
    rw [← hsum]
    ring
  exact Nat.eq_of_mul_eq_mul_right htpos h2

/-- Theorem 2.7 for W(3,q): an m-ovoid with m odd forces q ≡ 1 (mod 4). -/
theorem odd_ovoid_imp_q_mod4 {q : ℕ} (G : GQ q q) (hR : G.ConditionR) {m : ℕ} (hm : Odd m)
    {O : Finset G.Pt} (hO : G.IsMOvoid m O) : q % 4 = 1 := by
  have hmem := G.chi_ovoid_mem_Ssub hO
  have hε : ∀ l, G.Nf (G.chi O) l = 1 := by
    intro l
    rw [Nf_chi]
    have : G.linePts l ∩ O = O ∩ G.linePts l := Finset.inter_comm _ _
    rw [this, hO l]
    exact natCast_two_one hm
  obtain ⟨T, hx, hTcard, hsize⟩ := G.gq_mod4 hR (G.chi O) hmem 1 hε
  -- size chi O = O.card
  have hsize' : (O.card : ZMod 4) =
      (T.card : ZMod 4) * ((q * (q + 1) : ℕ) : ZMod 4) := by
    rw [← G.size_chi O]
    exact hsize
  -- T.card is odd
  have hTodd : Odd T.card := by
    have h := hTcard
    have hnot : ¬ Even T.card := by
      intro he
      have hz : (T.card : ZMod 2) = 0 := ZMod.natCast_eq_zero_iff_even.mpr he
      rw [hz] at h
      exact absurd h (by decide)
    exact Nat.not_even_iff_odd.mp hnot
  -- q*(q+1) ≡ q+1 (mod 4) for q odd
  have hqq : ((q * (q + 1) : ℕ) : ZMod 4) = ((q + 1 : ℕ) : ZMod 4) := by
    have hq4 := zmod4_odd_cases G.hs
    push_cast
    rcases hq4 with h | h <;> rw [h] <;> decide
  -- odd T.card times q(q+1) = q(q+1) mod 4
  have hodd_even : (T.card : ZMod 4) * ((q * (q + 1) : ℕ) : ZMod 4) =
      ((q * (q + 1) : ℕ) : ZMod 4) := by
    have hq4 := zmod4_odd_cases G.hs
    have hT4 := zmod4_odd_cases hTodd
    push_cast
    rcases hq4 with hq2 | hq2 <;> rw [hq2]
    · rcases hT4 with hT2 | hT2 <;> rw [hT2] <;> decide
    · rcases hT4 with hT2 | hT2 <;> rw [hT2] <;> decide
  -- O.card ≡ 2 mod 4
  have hOsize := G.ovoid_size hO
  have hO2 : (O.card : ZMod 4) = 2 := by
    rw [hOsize]
    have hq4 := zmod4_odd_cases G.hs
    have hm4 := zmod4_odd_cases hm
    push_cast
    rcases hq4 with hq2 | hq2 <;> rw [hq2]
    · rcases hm4 with hm2 | hm2 <;> rw [hm2] <;> decide
    · rcases hm4 with hm2 | hm2 <;> rw [hm2] <;> decide
  -- combine: q+1 ≡ 2 mod 4
  have hq1 : ((q + 1 : ℕ) : ZMod 4) = 2 := by
    rw [← hqq, ← hodd_even, ← hsize', hO2]
  have hv : (((q + 1 : ℕ) : ZMod 4).val) = ((2 : ZMod 4).val) := by rw [hq1]
  rw [ZMod.val_natCast] at hv
  have h2v : ((2 : ZMod 4).val) = 2 := rfl
  rw [h2v] at hv
  omega

/-- Theorem 2.7 / Corollary 2.8: for q ≡ 3 (mod 4) there is no m-ovoid with m odd. -/
theorem no_odd_ovoid {q : ℕ} (G : GQ q q) (hR : G.ConditionR) (hq : q % 4 = 3) {m : ℕ} (hm : Odd m)
    {O : Finset G.Pt} : ¬ G.IsMOvoid m O := by
  intro hO
  have h1 := G.odd_ovoid_imp_q_mod4 hR hm hO
  omega

/-- Corollary 2.10: any two elements of `S` meet in an even number of points. -/
lemma inter_even (hR : G.ConditionR) {x y : G.Pt → ZMod 2} (hx : x ∈ G.Ssub) (hy : y ∈ G.Ssub) :
    Even ((G.supp x ∩ G.supp y).card) := by
  obtain ⟨T, rfl⟩ := G.exists_sumXP_of_mem_Ssub hR hx
  obtain ⟨U, rfl⟩ := G.exists_sumXP_of_mem_Ssub hR hy
  have hdot : G.dot (G.sumXP T) (G.sumXP U) = 0 := by
    simp only [dot, sumXP, Finset.sum_apply]
    have hprod : ∀ Q, (∑ P ∈ T, G.chi (G.XP P) Q) * (∑ P' ∈ U, G.chi (G.XP P') Q)
        = ∑ P ∈ T, ∑ P' ∈ U, G.chi (G.XP P) Q * G.chi (G.XP P') Q := by
      intro Q
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro P _
      rw [Finset.mul_sum]
    simp only [hprod]
    rw [Finset.sum_comm]
    apply Finset.sum_eq_zero
    intro P _
    rw [Finset.sum_comm]
    apply Finset.sum_eq_zero
    intro P' _
    exact G.dot_chiXP_chiXP P P'
  rw [dot_eq_card_inter_supp, ZMod.natCast_eq_zero_iff_even] at hdot
  exact hdot

/-- Corollary 2.11 (conditional relation): if `rank_N = (q^3+2q^2+q+2)/2` then
`rank_A = (q^3+q+2)/2`. -/
theorem rankA_of_rankN {q : ℕ} (G : GQ q q) (hR : G.ConditionR)
    (hN : 2 * G.rankN = q ^ 3 + 2 * q ^ 2 + q + 2) :
    2 * G.rankA = q ^ 3 + q + 2 := by
  have hdim := G.conditionR_rank_eq hR
  have hcard : 2 * Fintype.card G.Pt = 2 * q ^ 3 + 2 * q ^ 2 + 2 * q + 2 := by
    rw [G.card_pt]
    ring
  omega

/-- The double sum over a family of lines that partitions a point set. -/
lemma sum_inter_eq_card (S : Finset G.Pt) (A : Finset G.Line)
    (huniq : ∀ P ∈ S, ∃! l, l ∈ A ∧ G.on P l) :
    (∑ l ∈ A, (S ∩ G.linePts l).card) = S.card := by
  have hterm : ∀ l : G.Line, (S ∩ G.linePts l).card =
      ∑ P ∈ S, (if G.on P l then 1 else 0) := by
    intro l
    rw [← Finset.sum_filter]
    have hset : S.filter (fun P => G.on P l) = S ∩ G.linePts l := by
      ext P; simp [linePts]
    rw [← hset]
    simp
  rw [Finset.sum_congr rfl (fun l _ => hterm l)]
  rw [Finset.sum_comm]
  have hinner : ∀ P ∈ S, (∑ l ∈ A, if G.on P l then 1 else 0) = 1 := by
    intro P hP
    obtain ⟨l0, hl0, huniq0⟩ := huniq P hP
    rw [Finset.sum_eq_single l0]
    · simp [hl0.2]
    · intro l hl hne
      have hnot : ¬ G.on P l := by
        intro hon
        exact hne (huniq0 l ⟨hl, hon⟩)
      simp [hnot]
    · intro hnot
      exact absurd hl0.1 hnot
  rw [Finset.sum_congr rfl hinner]
  simp

/-- Corollary 2.24: for q ≡ 3 (mod 4) and c odd, no set of points of W(3,q) meets every
t.i. line in a number of points congruent to c modulo 4. -/
theorem no_mod4_c_spread {q : ℕ} (G : GQ q q) (hR : G.ConditionR) (hq : q % 4 = 3)
    (Spr : Finset G.Line) (hSpr : ∀ P : G.Pt, ∃! l, l ∈ Spr ∧ G.on P l)
    (hSprCard : Spr.card = q ^ 2 + 1)
    {x : G.Pt → ZMod 2} (hx : x ∈ G.Ssub) (hε : ∀ l, G.Nf x l = 1)
    (c : ℕ) (hc : Odd c)
    (hcnt : ∀ l : G.Line, ((G.supp x ∩ G.linePts l).card : ZMod 4) = (c : ZMod 4)) :
    False := by
  have hq4 : (q : ZMod 4) = 3 := by
    have h := ZMod.natCast_eq_natCast_iff q 3 4 |>.mpr hq
    simpa using h
  -- size x ≡ 0 mod 4 by the parity theorem
  obtain ⟨T, rfl, hTcard, hsize⟩ := G.gq_mod4 hR x hx 1 hε
  have hTodd : Odd T.card := by
    have h := hTcard
    have hnot : ¬ Even T.card := by
      intro he
      have hz : (T.card : ZMod 2) = 0 := ZMod.natCast_eq_zero_iff_even.mpr he
      rw [hz] at h
      exact absurd h (by decide)
    exact Nat.not_even_iff_odd.mp hnot
  have h0 : (G.size (G.sumXP T) : ZMod 4) = 0 := by
    rw [hsize]
    have hT4 := zmod4_odd_cases hTodd
    push_cast
    rcases hT4 with h | h <;> rw [h] <;> rw [hq4] <;> decide
  -- partition the support along the spread
  have hpart := G.sum_inter_eq_card (G.supp (G.sumXP T)) Spr (fun P _ => hSpr P)
  have hsum : (G.size (G.sumXP T) : ZMod 4) =
      ∑ l ∈ Spr, ((G.supp (G.sumXP T) ∩ G.linePts l).card : ZMod 4) := by
    rw [size, ← hpart]
    push_cast
    simp
  rw [h0] at hsum
  have hcval : (c : ZMod 4) = 1 ∨ (c : ZMod 4) = 3 := zmod4_odd_cases hc
  have hsum2 : (∑ l ∈ Spr, ((G.supp (G.sumXP T) ∩ G.linePts l).card : ZMod 4)) =
      (Spr.card : ZMod 4) * (c : ZMod 4) := by
    rw [Finset.sum_congr rfl (fun l _ => hcnt l)]
    simp [Finset.sum_const, nsmul_eq_mul, mul_comm]
  rw [hsum2, hSprCard] at hsum
  push_cast at hsum
  rw [hq4] at hsum
  rcases hcval with hc1 | hc3
  · rw [hc1] at hsum; exact absurd hsum (by decide)
  · rw [hc3] at hsum; exact absurd hsum (by decide)

end GQ

end MOvoidA
