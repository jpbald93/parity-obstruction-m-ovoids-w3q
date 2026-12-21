```lean
import Mathlib

open Classical

/-- Abstract structure representing a Generalised Quadrangle of order `(s, t)` with the
incidence and GF(2)-rank data specified in the text. `W(3, q)` is the special case `s = q, t = q`. -/
structure GQ (s t : ℕ) where
  Point : Type
  Line : Type
  [fintypePoint : Fintype Point]
  [decEqPoint : DecidableEq Point]
  [fintypeLine : Fintype Line]
  [decEqLine : DecidableEq Line]
  inc : Line → Finset Point
  collinear : Point → Point → Prop
  [decCollinear : DecidableRel collinear]
  rank2_N : ℕ
  rank2_A : ℕ
  dim_scriptS : ℕ
  dim_span_X : ℕ

attribute [instance] GQ.fintypePoint GQ.decEqPoint GQ.fintypeLine GQ.decEqLine GQ.decCollinear

namespace GQ

variable {s t : ℕ} (G : GQ s t)

/-- Number of points of `W(3, q)` when `s = q`. -/
def v (q : ℕ) : ℕ := (q + 1) * (q ^ 2 + 1)

/-- Number of points of a general GQ(s, t). -/
def v_st (s t : ℕ) : ℕ := (s + 1) * (s * t + 1)

/-- `X_P = P⊥ \ {P}`, the set of points collinear with `P` and different from `P`. -/
def X (P : G.Point) : Finset G.Point :=
  Finset.univ.filter (fun Q => G.collinear P Q ∧ Q ≠ P)

/-- Symmetric difference (sum modulo 2 of characteristic vectors over GF(2)). -/
def symmDiffSet (A B : Finset G.Point) : Finset G.Point :=
  symmDiff A B

/-- Sum modulo 2 of the sets `X_P` for `P` in `T`, i.e., points collinear with an odd number of
points of `T` (distinct from themselves). -/
def sumMod2X (T : Finset G.Point) : Finset G.Point :=
  Finset.univ.filter (fun Q => Odd (T.filter (fun P => Q ∈ G.X P)).card)

/-- `HasParity G S e` means `e ∈ {0, 1}` and for every line `ℓ`, `|ℓ ∩ S| ≡ e (mod 2)`. -/
def HasParity (S : Finset G.Point) (e : ℕ) : Prop :=
  (e = 0 ∨ e = 1) ∧ ∀ ℓ : G.Line, (G.inc ℓ ∩ S).card % 2 = e

/-- The family `𝒮` (`scriptS`) of point sets meeting all lines with the same parity. -/
def scriptS : Set (Finset G.Point) :=
  {S | ∃ e, G.HasParity S e}

/-- The parity `epsilon(S) ∈ {0, 1}` of `S ∈ 𝒮`. -/
noncomputable def epsilon (S : Finset G.Point) : ℕ :=
  if ∃ ℓ : G.Line, (G.inc ℓ ∩ S).card % 2 = 1 then 1 else 0

/-- The subspace spanned over GF(2) by the sets `X_P`. -/
def spanX : Set (Finset G.Point) :=
  {S | ∃ T : Finset G.Point, S = G.sumMod2X T}

/-- An `m`-ovoid is a point set meeting every line in `m` points. -/
def IsMOvoid (m : ℕ) (O : Finset G.Point) : Prop :=
  ∀ ℓ : G.Line, (G.inc ℓ ∩ O).card = m

/-- A spread of `W(3, q)` is a set of `q^2 + 1` lines partitioning the points. -/
def IsSpread (q : ℕ) (G : GQ q q) (L : Finset G.Line) : Prop :=
  L.card = q ^ 2 + 1 ∧
  (∀ P : G.Point, ∃! ℓ : G.Line, ℓ ∈ L ∧ P ∈ G.inc ℓ)

/-- Condition (R) for `W(3, q)`: `rank_2(A) = v - rank_2(N) + 1`. -/
def CondR (q : ℕ) (G : GQ q q) : Prop :=
  G.rank2_A = v q - G.rank2_N + 1

/-- Condition (R) for a general `GQ(s, t)`. -/
def CondR_st (s t : ℕ) (G : GQ s t) : Prop :=
  G.rank2_A = v_st s t - G.rank2_N + 1

end GQ

open GQ

-- Lemma 2.1 (a), (b), (c)
theorem blind_1 (q : ℕ) (hq : Odd q) (W : GQ q q) :
    ((∀ P : W.Point, W.X P ∈ W.scriptS ∧ W.epsilon (W.X P) = 1) ∧
     (∀ P Q : W.Point, P ≠ Q →
       (W.X P ∩ W.X Q).card = if W.collinear P Q then q - 1 else q + 1) ∧
     (W.dim_scriptS = v q - W.rank2_N + 1 ∧
      W.spanX ⊆ W.scriptS ∧
      W.dim_span_X = W.rank2_A)) := by
  sorry

-- Lemma 2.2
theorem blind_2 (q : ℕ) (hq : Odd q) (W : GQ q q)
    (T : Finset W.Point) (t : ℕ) (ht : T.card = t)
    (S : Finset W.Point) (hS : S = W.sumMod2X T) :
    W.epsilon S = t % 2 ∧ S.card % 4 = (t * (q + 1)) % 4 := by
  sorry

-- Lemma 2.14
theorem blind_3 (s t : ℕ) (hs : Odd s) (ht : Odd t) (G : GQ s t) :
    (∀ (T : Finset G.Point) (k : ℕ), T.card = k →
      (G.sumMod2X T).card % 4 = (k * s * (t + 1)) % 4) ∧
    (CondR_st s t G →
      (∀ S ∈ G.scriptS, S.card % 4 = (G.epsilon S * s * (t + 1)) % 4) ∧
      (∀ m : ℕ, Odd m → (∃ O, G.IsMOvoid m O) →
        (m * (s * t + 1)) % 4 = (s * (t + 1)) % 4)) := by
  sorry

-- Theorem 2.7
theorem blind_4 (q : ℕ) (hq : Odd q) (W : GQ q q) (hR : CondR q W) :
    (∀ S ∈ W.scriptS, S.card % 4 = (W.epsilon S * (q + 1)) % 4) ∧
    (q % 4 = 3 → ∀ m : ℕ, Odd m → ¬ ∃ O, W.IsMOvoid m O) := by
  sorry

-- Corollary 2.8
theorem blind_5 (q : ℕ) (hq : Odd q) (W : GQ q q) (hR : CondR q W) (hq4 : q % 4 = 3) :
    ¬ ∃ O, W.IsMOvoid 3 O := by
  sorry

-- Corollary 2.10
theorem blind_6 (q : ℕ) (hq : Odd q) (W : GQ q q) (hR : CondR q W) :
    (∀ S₁ ∈ W.scriptS, ∀ S₂ ∈ W.scriptS, Even (S₁ ∩ S₂).card) ∧
    (∀ (m m' : ℕ) (O₁ O₂ : Finset W.Point),
      W.IsMOvoid m O₁ → W.IsMOvoid m' O₂ → Even (O₁ ∩ O₂).card) := by
  sorry

-- Corollary 2.11
theorem blind_7 (q : ℕ) (hq : Odd q) (W : GQ q q) (hR : CondR q W)
    (hN : W.rank2_N = (q ^ 3 + 2 * q ^ 2 + q + 2) / 2) :
    W.rank2_A = (q ^ 3 + q + 2) / 2 := by
  sorry

-- Corollary 2.24
theorem blind_8 (q c : ℕ) (hq : Odd q) (W : GQ q q) (hR : CondR q W)
    (hq4 : q % 4 = 3) (hc : Odd c) (hSpread : ∃ L, IsSpread q W L) :
    ¬ ∃ S : Finset W.Point, ∀ ℓ : W.Line, (W.inc ℓ ∩ S).card % 4 = c % 4 := by
  sorry
```

**Ambiguities resolved:**
1. **Point count $v$ in Lemma 2.14:** Condition (R) for a general generalised quadrangle of order $(s, t)$ is described as "the same rank equality with $s, t$ in place of $q$". In $W(3, q)$, $v = (q+1)(q^2+1)$ and an $m$-ovoid has $m(q^2+1)$ points; Lemma 2.14 explicitly writes $m(st+1)$ for the $m$-ovoid size, so the general point count was formalized as `v_st s t = (s + 1) * (s * t + 1)`.
2. **Grouping of numbered items:** Since the prompt asked for 8 items (`Lemma 2.1 (a),(b),(c)` as the first item, through `Corollary 2.24` as the eighth) named `blind_1`, `blind_2`, ..., parts (a), (b), and (c) of Lemma 2.1 were combined into a single conjunction in `blind_1`.
3. **Explicit Condition (R) hypotheses:** Following the instruction to state Condition (R) as an explicit hypothesis where needed, `CondR q W` was included as a hypothesis in `blind_4` through `blind_8` (Theorem 2.7 and its corollaries), as these depend on the subspace equality $\mathcal{S} = \langle X_P \rangle$ given by (R).