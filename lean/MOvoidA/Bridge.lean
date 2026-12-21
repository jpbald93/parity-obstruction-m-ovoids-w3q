import MOvoidA.Parity

/-!
# Definition bridges (layer 10)

Bridges between the local definitions of `MOvoidA.Parity` and the informal notions of the paper:
`XP`, `Ssub`, `Nmap`, `sumXP`, `IsMOvoid`, `ConditionR`, `dot`.
-/

open Finset

namespace MOvoidA

namespace GQ

variable {s t : ℕ} (G : GQ s t)

/-- `XP P` is the set of points distinct from `P` and collinear with `P`. -/
lemma bridge_XP (P : G.Pt) :
    G.XP P = univ.filter (fun Q => Q ≠ P ∧ G.col P Q) := rfl

/-- `Ssub` consists exactly of the vectors with constant line parity. -/
lemma bridge_mem_Ssub (x : G.Pt → ZMod 2) :
    x ∈ G.Ssub ↔ ∃ c : ZMod 2, ∀ l, G.Nf x l = c :=
  G.mem_Ssub_iff x

/-- `Nmap x` is the line-sum (incidence-matrix times vector) map over GF(2). -/
lemma bridge_Nmap_apply (x : G.Pt → ZMod 2) (l : G.Line) :
    (G.Nmap x) l = ∑ Q ∈ G.linePts l, x Q := rfl

/-- `sumXP T` is the characteristic vector of the symmetric difference of the sets `X_P`,
`P ∈ T`: its value at `Q` is the parity of the number of `P ∈ T` with `Q ∈ X_P`. -/
lemma bridge_sumXP_apply (T : Finset G.Pt) (Q : G.Pt) :
    G.sumXP T Q = ((T.filter (fun P => Q ∈ G.XP P)).card : ZMod 2) := by
  rw [sumXP]
  simp only [Finset.sum_apply, chi]
  rw [← Finset.sum_filter]
  simp

/-- `IsMOvoid m O` is the definition: every line meets `O` in exactly `m` points. -/
lemma bridge_IsMOvoid {m : ℕ} {O : Finset G.Pt} :
    G.IsMOvoid m O ↔ ∀ l : G.Line, (O ∩ G.linePts l).card = m := Iff.rfl

/-- Condition (R) is the rank identity `rank₂(A) = v − rank₂(N) + 1`. -/
lemma bridge_ConditionR_iff_rank :
    G.ConditionR ↔ G.rankA = Fintype.card G.Pt - G.rankN + 1 := by
  constructor
  · exact G.conditionR_rank_eq
  · exact G.conditionR_of_rank_eq

/-- The GF(2) dot product is the parity of the intersection of the supports. -/
lemma bridge_dot_eq (x y : G.Pt → ZMod 2) :
    G.dot x y = ((G.supp x ∩ G.supp y).card : ZMod 2) :=
  G.dot_eq_card_inter_supp x y

end GQ

end MOvoidA
