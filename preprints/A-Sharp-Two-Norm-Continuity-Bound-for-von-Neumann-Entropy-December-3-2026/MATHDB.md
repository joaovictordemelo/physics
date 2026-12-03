# MathDB #382242 — proposed solution for review

## Summary
Conjecture 1 follows from Theorem 1 (Eq. 19) of Audenaert et al. (arXiv:2408.15306v4) by bounding the entropies of the orthogonal Jordan–Hahn components using their ranks and capped spectra. This covers all feasible distance ratios, including nonintegers. The equality construction was already described by Jabbour and Datta. Historical priority is not claimed.

## Solution
Let ε = ½‖ρ−σ‖₁, ν = ‖ρ−σ‖∞. If ε = 0 then ρ = σ. Otherwise let β = ν/ε, k = floor(1/β), t = 1−kβ, r = ceil(1/β), m = d−r. Write ρ−σ = ε(τ₊−τ₋) for orthogonally supported density matrices τ₊ and τ₋. Both have operator norm at most β, hence rank at least r. Orthogonality gives d ≥ 2r and each rank at most m. Thus S(τ₊) ≤ log₂ m.

The spectrum of τ₋ is majorized by the vector v = (β repeated k times, t, zeros), since the first j ≤ k coordinates of its decreasing spectrum sum to at most jβ, and all later partial sums are at most 1. By Schur concavity, S(τ₋) ≥ −kβ log₂ β − t log₂ t. The cited theorem yields

$$S(\rho)-S(\sigma)\le h_2(\varepsilon)+\varepsilon(S(\tau_+)-S(\tau_-))\le h_2(\varepsilon)+\varepsilon\log_2 m+k\nu\log_2(\nu/\varepsilon)+\mu\log_2(\mu/\varepsilon)=f_d(\varepsilon,\nu),$$

where μ = ε−kν, using 0 log 0 = 0. Interchange the states for the absolute-value inequality.

For equality choose A = diag(v) on Cʳ (omit zeros), B = Iₘ/m, σ = A ⊕ 0ₘ, ρ = (1−ε)A ⊕ εB. Their difference is −εA ⊕ εB. Since m ≥ r and 1/m ≤ β, the trace and operator-norm distances are exactly ε and ν. Direct-sum entropy gives S(ρ)−S(σ) = h₂(ε)+ε(log₂ m−S(A)) = f_d(ε,ν). The zero case is trivial. QED.

References: https://arxiv.org/abs/2310.17329v3 (Eqs. 18–19, 108; Section VI); https://arxiv.org/abs/2408.15306v4 (Theorem 1).

Verification disclosure: the repository contains a written proof and an uncompiled partial Lean scalar certificate, not a full machine-checked quantum proof. Submit as a written solution for review, not as a verified Lean solution.
