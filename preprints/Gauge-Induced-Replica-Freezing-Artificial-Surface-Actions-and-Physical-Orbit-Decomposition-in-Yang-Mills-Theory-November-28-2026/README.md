# Gauge-Induced Replica Freezing, Artificial Surface Actions and Physical Orbit Decomposition in Four-Dimensional Yang–Mills Theory

**João Víctor de Mello — November 28, 2026**  
Research preprint, draft for review. Not peer reviewed.

## Abstract

This note studies a gauge-representative artifact in raw partial replica swaps of SU(2) Wilson lattice gauge fields. Mixed plaquette holonomies become exactly Haar distributed after independent gauge randomization of one replica. This yields volume-uniform upper bounds on swap acceptance and lower-tail bounds on artificial excess action. A binary parity expansion connects these bounds to replica accessibility. A reversible tree-coordinate swap is proposed as an alternative.

**Scope:** These are finite-lattice results about replica dynamics, not a proof of continuum Yang–Mills existence, confinement or the mass gap. Priority of the specific estimates has not been independently established. The proposed orbit-coordinate sampler has not been shown to improve mixing.

## Files

- [`paper.pdf`](paper.pdf): compiled preprint, with proofs and references.
- [`paper.tex`](paper.tex): complete LaTeX source.
- [`benchmark.py`](benchmark.py): reproducible Haar-quaternion test of the exact flat-replica single-link formula.
- [`benchmark.csv`](benchmark.csv): output of the default seeded benchmark. Not interacting Wilson data.
- [`requirements.txt`](requirements.txt): Python dependencies.

## Build and reproduce

With a standard TeX Live installation:

```sh
latexmk -pdf -interaction=nonstopmode -halt-on-error paper.tex
```

For the numerical check (Python 3):

```sh
python -m pip install -r requirements.txt
python benchmark.py > benchmark.csv
```

The script samples 500,000 independent Haar quaternions, using seed 20261128. It compares sample mean acceptance with the exact formula `2 * ive(1, 12*beta)/(12*beta)` and reports the Monte Carlo standard error. The aligned flat-replica acceptance is exactly one. The same Haar sample is reused across coupling values; errors across rows are correlated. This benchmark is not a lattice equilibrium simulation.

## Main theorem

For a deterministic raw swap with `K >= 1` mixed plaquettes on a periodic four-dimensional cubic lattice, the excess Wilson action is at least `c K` except on an event of probability at most `C log(2+beta)/beta + exp(-c' K)` at `beta >= 1`, with constants independent of lattice volume. The exact expected excess is `2 K (1-u_beta)`, where `u_beta` is the mean plaquette action.

## Citation

João Víctor de Mello, *Gauge-Induced Replica Freezing, Artificial Surface Actions and Physical Orbit Decomposition in Four-Dimensional Yang–Mills Theory*, research preprint draft, November 28, 2026.

## Lean 4 companion

[`lean/ReplicaFreezing.lean`](lean/ReplicaFreezing.lean) contains a dependency-free formalization draft of the raw-swap involution and selected integer-valued parity-cost identities. See [`lean/README.md`](lean/README.md) for scope and build instructions. Compilation has not been verified in the authoring environment; this is not a formal proof of the full paper or of the mass gap.
