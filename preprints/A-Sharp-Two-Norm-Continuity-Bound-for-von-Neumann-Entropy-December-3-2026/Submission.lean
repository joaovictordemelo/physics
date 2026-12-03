import Mathlib

/-!
Scalar certificate for MathDB #382242. NOT an end-to-end formalization.
The input inequalities are the published Jordan-Hahn entropy bound (in both
orders) and the spectral entropy bounds proved in paper.pdf. No axioms or
sorry are introduced. This file has not been compiled in the authoring environment.
-/
namespace QuantumEntropyContinuity

/-- Combine the two directional entropy inequalities with spectral bounds. -/
theorem scalar_certificate (e h sρ sσ sPlus sMinus L U : ℝ)
    (he : 0 ≤ e)
    (hforward : sρ - sσ ≤ h + e * (sPlus - sMinus))
    (hreverse : sσ - sρ ≤ h + e * (sMinus - sPlus))
    (hpL : L ≤ sPlus) (hmL : L ≤ sMinus)
    (hpU : sPlus ≤ U) (hmU : sMinus ≤ U) :
    |sρ - sσ| ≤ h + e * (U - L) := by
  have hf : sPlus - sMinus ≤ U - L := by linarith
  have hr : sMinus - sPlus ≤ U - L := by linarith
  have hf' := mul_le_mul_of_nonneg_left hf he
  have hr' := mul_le_mul_of_nonneg_left hr he
  apply abs_le.mpr
  constructor <;> linarith

/-- Algebraic expansion of the normalized logarithmic expression.
The log quotient identities (when their arguments are positive) are inputs.
For μ = 0, the corresponding multiplied term is interpreted as zero. -/
theorem expand_bound (e k v μ h logm logv logμ loge : ℝ)
    (hmass : k * v + μ = e) :
    h + e * logm + k * v * (logv - loge) + μ * (logμ - loge) =
      h + k * v * logv + μ * logμ + e * logm - e * loge := by
  calc
    _ = h + k * v * logv + μ * logμ + e * logm -
        (k * v + μ) * loge := by ring
    _ = _ := by rw [hmass]

end QuantumEntropyContinuity
