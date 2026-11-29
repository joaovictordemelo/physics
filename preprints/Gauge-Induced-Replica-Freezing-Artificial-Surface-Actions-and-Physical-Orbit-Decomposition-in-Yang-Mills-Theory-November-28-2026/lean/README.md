# Lean 4 formalization draft

`ReplicaFreezing.lean` is a standalone, dependency-free Lean 4 development of selected algebraic lemmas from the preprint. It is intended for Lean 4.19.0; no Mathlib or Lake cache is required. No `sorry` or custom axioms are used. **The file has not yet been compiled in the authoring environment; it is a formalization draft, not a certified proof.**

From this directory:

```sh
lean ReplicaFreezing.lean
```

If you already have a compatible Lean 4 toolchain installed, run it directly with `elan run <installed-toolchain> lean ReplicaFreezing.lean` (substitute the actual name from `elan toolchain list`) to avoid installing another toolchain.

The declarations address:

- `swapPair_twice`, `swapLinks_twice`: the raw partial exchange is an involution (arbitrary link types).
- `reverse_excess`: the excess-action reversal identity for integer actions.
- `cancel_odd`: the sign-cancellation identity for individual integer coefficients, not the full quaternion expansion.
- `metropolisCost_le_parityCost`: the negative-log acceptance inequality for finite lists of signed integer interaction weights. It is the discrete algebraic analogue of the preprint's real-valued parity-accessibility bound, not a formalization of the probability model itself.

The file prints axiom dependencies for the main declarations. The Haar-law, Hoeffding/Markov bounds, real-valued probability identifications, Bessel integral, and orbit-kernel results remain mathematical proofs in `../paper.tex`, not Lean-certified statements. No continuum mass-gap claim is made.
