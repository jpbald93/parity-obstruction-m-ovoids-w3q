import MOvoidA.Parity

/-!
# A concrete model of `GQ 1 1` (the quadrangle `C_4`)

Four points `0,1,2,3` and four lines `{i, i+1 mod 4}`.  This witnesses that the axioms of
`MOvoidA.GQ 1 1` are consistent (layer-8 satisfiability witness).  No Lean proof of `ConditionR`
for `gq11` is included.
-/

namespace MOvoidA

namespace Model

open Finset

/-- Point `P` lies on line `L = {L, L+1}`. -/
def onF (P L : Fin 4) : Prop := P.val = L.val ∨ P.val = (L.val + 1) % 4

/-- Collinearity in `C_4`: equal or adjacent vertices. -/
def colF (P Q : Fin 4) : Prop :=
  P = Q ∨ P.val = (Q.val + 1) % 4 ∨ Q.val = (P.val + 1) % 4

instance : DecidableRel onF := fun P L => by unfold onF; infer_instance
instance : DecidableRel colF := fun P Q => by unfold colF; infer_instance

instance existsUniqueFin4 (p : Fin 4 → Prop) [DecidablePred p] :
    Decidable (∃! x : Fin 4, p x) := by
  unfold ExistsUnique
  infer_instance

lemma odd_one : Odd 1 := ⟨0, by decide⟩

def gq11 : GQ 1 1 where
  hs := odd_one
  ht := odd_one
  Pt := Fin 4
  Line := Fin 4
  ptFintype := inferInstance
  lineFintype := inferInstance
  ptDecEq := inferInstance
  lineDecEq := inferInstance
  ptExists := ⟨0⟩
  lineExists := ⟨0⟩
  on := onF
  onDec := inferInstance
  n_ptsOnLine := by decide
  n_linesThrough := by decide
  col := colF
  colDec := inferInstance
  col_iff := by decide
  col_self := by intro P; left; rfl
  unique_line := by
    intro P Q hPQ hcol
    fin_cases P <;> fin_cases Q <;> simp_all [onF, colF] <;> decide
  gq_axiom := by
    intro P l hnot
    fin_cases P <;> fin_cases l <;> simp_all [onF, colF] <;> decide
  XP_card := by decide
  XP_inter_col := by decide
  XP_inter_noncol := by decide
  line_meets_XP := by decide
  card_pt := by simp
  card_line := by simp

end Model

end MOvoidA
