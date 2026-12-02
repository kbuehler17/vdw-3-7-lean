# W(3,7) = 46 in Lean

A Lean 4 proof that the van der Waerden number `W(3,7)` is 46. Colour the numbers `1..N` red or
blue. `W(3,7)` is the least `N` for which every such colouring has a red 3-term arithmetic
progression or a blue 7-term arithmetic progression.

- `Challenge.lean`: the statement (with `sorry`), the same as `Green14.W_3_7` in
  [formal-conjectures](https://github.com/google-deepmind/formal-conjectures).
- `Solution.lean`: the proved statement. Axioms: `propext`, `Classical.choice`, `Quot.sound`. No `native_decide`.
- `VdW37/`: the proof. `Base` is the search procedure and its soundness lemma, `L0`-`L4` hold the 86 leaves of the
  search tree (each closed by `decide +kernel`), `Root` stitches them into the full tree (160,477 nodes),
  and `Main` turns that into `W 3 7 = 46`. `AP` is a copy of the arithmetic-progression library from formal-conjectures.
- `formalization.yaml`: provenance, authorship, AI disclosure and review status.

Lower bound: an explicit 2-colouring of `1..45` with no red 3-term and no blue 7-term progression.

Written with AI assistance (an AI agent via Instinct, operated by @Kbuehler17). Checked by the Lean kernel;
`scripts/verify-comparator.sh` runs Lean's `lake comparator` (Lean, NanoDa and con-ron kernels). The external
kernels need several GB of RAM for this proof.

Build: `lake exe cache get && lake build` (Lean v4.35.0-rc2).
