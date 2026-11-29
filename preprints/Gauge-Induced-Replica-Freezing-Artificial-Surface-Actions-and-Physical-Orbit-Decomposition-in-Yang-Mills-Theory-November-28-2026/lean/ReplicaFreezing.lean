import Lean

/-!
# Gauge-induced replica freezing: finite algebraic core

This standalone file uses Lean 4 only (no Mathlib). The signed-coupling
inequality is proved for integer weights, not arbitrary real couplings.
Haar integration, Wilson measures, Bessel functions, probability estimates,
and continuum mass-gap statements are outside the scope of this file.
-/

namespace ReplicaFreezing

/-- Exchange the two entries when a link is selected. -/
def swapPair {α : Type} (selected : Bool) (p : α × α) : α × α :=
  if selected then (p.2, p.1) else p

/-- A raw replica swap is an involution at each link. -/
theorem swapPair_twice {α : Type} (selected : Bool) (p : α × α) :
    swapPair selected (swapPair selected p) = p := by
  cases selected <;> cases p <;> rfl

/-- A linkwise partial exchange of arbitrary configurations. -/
def swapLinks {E α : Type} (mask : E → Bool) (u : E → α × α) :
    E → α × α := fun e => swapPair (mask e) (u e)

/-- The full exchange is an involution, for any set of links. -/
theorem swapLinks_twice {E α : Type} (mask : E → Bool) (u : E → α × α) :
    swapLinks mask (swapLinks mask u) = u := by
  funext e
  exact swapPair_twice (mask e) (u e)

/-- The excess action of any involution reverses sign on the reverse move.
Integer action is used here to keep the file dependency-free. -/
theorem reverse_excess {α : Type} (τ : α → α) (S : α → Int)
    (h : ∀ x, τ (τ x) = x) (x : α) :
    S (τ (τ x)) - S (τ x) = -(S (τ x) - S x) := by
  rw [h x]
  omega

/-- Sign of a term under global exchange: `odd = true` reverses it. -/
def signedTerm (odd : Bool) (c : Int) : Int := if odd then -c else c

/-- Abstract even/odd cancellation for a pair of replica expansions. -/
theorem cancel_odd (odd : Bool) (c : Int) :
    c + signedTerm odd c = (if odd then 0 else 2 * c) := by
  cases odd <;> simp [signedTerm] <;> omega

/-- Positive part of a signed integer coupling. -/
def positivePart (j : Int) : Int := if 0 ≤ j then j else 0

theorem positivePart_nonneg (j : Int) : 0 ≤ positivePart j := by
  unfold positivePart
  split <;> omega

theorem le_positivePart (j : Int) : j ≤ positivePart j := by
  unfold positivePart
  split <;> omega

/-- Sum of positive parts over the interaction labels reversed by a swap. -/
def positiveSum (js : List Int) : Int := (js.map positivePart).sum

theorem positiveSum_nonneg (js : List Int) : 0 ≤ positiveSum js := by
  induction js with
  | nil => simp [positiveSum]
  | cons j js ih =>
    have hj := positivePart_nonneg j
    simp only [positiveSum, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem signedSum_le_positiveSum (js : List Int) : js.sum ≤ positiveSum js := by
  induction js with
  | nil => simp [positiveSum]
  | cons j js ih =>
    have hj := le_positivePart j
    simp only [positiveSum, List.map_cons, List.sum_cons] at ih ⊢
    omega

/-- Twice the signed sum is the excess dimensionless action in the parity model. -/
def excessCost (js : List Int) : Int := 2 * js.sum

/-- Negative logarithm of the parity-accessibility probability (integer weights). -/
def parityCost (js : List Int) : Int := 2 * positiveSum js

/-- Negative logarithm of Metropolis acceptance (integer weights). -/
def metropolisCost (js : List Int) : Int := positivePart (excessCost js)

/-- The algebraic heart of the parity-accessibility bound in the paper.
Exponentiating its negation reverses the inequality, once real exponential
monotonicity and the probabilistic identifications have been supplied. -/
theorem metropolisCost_le_parityCost (js : List Int) :
    metropolisCost js ≤ parityCost js := by
  have hn := positiveSum_nonneg js
  have hs := signedSum_le_positiveSum js
  unfold metropolisCost positivePart excessCost parityCost
  split <;> omega

/-- The bound can be strict: cancellation of signed terms leaves the
Metropolis cost zero while positive interactions still block exchange. -/
example : metropolisCost [3, -3] = 0 := by decide
example : parityCost [3, -3] = 6 := by decide

#print axioms swapLinks_twice
#print axioms reverse_excess
#print axioms cancel_odd
#print axioms metropolisCost_le_parityCost

end ReplicaFreezing
