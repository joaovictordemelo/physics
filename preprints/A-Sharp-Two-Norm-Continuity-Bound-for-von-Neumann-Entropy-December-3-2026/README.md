# A sharp two-norm continuity bound for von Neumann entropy

Research note for review — João Víctor de Mello, 3 December 2026.

**Target:** [MathDB #382242](https://mathdb.com/p/382242/uniform-tight-continuity-bound-for-von-neumann-entropy), Conjecture 1 of Jabbour–Datta.

[Read the complete mathematical proof (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [MathDB submission text](MATHDB.md)

## Result
For arbitrary finite-dimensional density operators, let ε = ½‖ρ−σ‖₁ and ν = ‖ρ−σ‖∞. For ε > 0, put k = floor(ε/ν), μ = ε−kν, m = d−ceil(ε/ν). Then

$$|S(\rho)-S(\sigma)|\le h_2(\varepsilon)+k\nu\log_2\nu+\mu\log_2\mu+\varepsilon\log_2 m-\varepsilon\log_2\varepsilon.$$

The bound is attained for every feasible pair of exact distances; the zero-distance bound is defined as zero. The proof invokes the published Jordan–Hahn entropy theorem and then optimizes its right-hand side using orthogonal supports and Schur concavity. It requires no additional conjectures.

## Verification status
- Written proof: complete deduction from the cited published theorem, subject to independent review.
- Historical originality: unverified. The rank constraint and equality construction are already in Jabbour–Datta; this note does not claim them as new.
- `Submission.lean`: a **partial scalar certificate only**, not an end-to-end Lean proof of the conjecture. The spectral inequalities and published entropy theorem are explicit premises, not formalized. Lean was unavailable during preparation, so compilation is untested. Do not represent this file or a passing scalar CI job as verification of the full conjecture.
- `check_extremizers.py`: exact rational checks of the distances and floating-point checks of the entropy equality for sample feasible pairs; not a universal proof.

## Repository placement

This preprint is intended for `joaovictordemelo/physics`, branch `main`, under `preprints/A-Sharp-Two-Norm-Continuity-Bound-for-von-Neumann-Entropy-December-3-2026/`. All links in this note are relative to that directory. `Submission.lean` is at the preprint root, not the root of the physics repository. MathDB automatic verification may require a separate public repository with the file at its repository root, and in any case the current scalar certificate is not a full formalization.

## Reproduce
With Lean/Elan installed, run `lake update`, `lake exe cache get`, and `lake build`. Run these commands from this preprint directory; no repository-wide GitHub Actions workflow is installed by this package. Run `python3 check_extremizers.py` for the independent numerical sanity checks. Rebuild the PDF using `pdflatex paper.tex` twice.

## References
1. M. G. Jabbour and N. Datta, [Tightening continuity bounds for entropies and bounds on quantum capacities](https://arxiv.org/abs/2310.17329v3), Conjecture 1, Eqs. (18) and (108).
2. K. Audenaert et al., [Continuity bounds for quantum entropies arising from a fundamental entropic inequality](https://arxiv.org/abs/2408.15306v4), Theorem 1, Eq. (19), DOI 10.1109/TIT.2025.3586478.
