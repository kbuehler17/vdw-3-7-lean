module

public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Data.ENat.Lattice
public import Mathlib.Data.Set.Card
public import Mathlib.Order.ConditionallyCompleteLattice.Basic
public import Mathlib.Data.Nat.Lattice

@[expose] public section

/-!
# The van der Waerden number `W(3, 7) = 46`

Colour each of `1, ..., N` red (`0`) or blue (`1`). `W(3, r)` is the least `N` such that every
such two-colouring contains a red 3-term arithmetic progression or a blue `r`-term arithmetic
progression. The claim is `W(3, 7) = 46`. The definitions below match those of the
`formal-conjectures` repository (`FormalConjectures/GreensOpenProblems/14.lean`, namespace
`Green14`, and `FormalConjecturesForMathlib/Combinatorics/AP/Basic.lean`).
-/

variable {α : Type*} [AddCommMonoid α]

/-- `s` is the arithmetic progression of length `l` with first term `a` and difference `d`. -/
def Set.IsAPOfLengthWith (s : Set α) (l : ℕ∞) (a d : α) : Prop :=
  ENat.card s = l ∧ s = {a + n • d | (n : ℕ) (_ : n < l)}

/-- `s` is an arithmetic progression of length `l`, for some first term and difference. -/
def Set.IsAPOfLength (s : Set α) (l : ℕ∞) : Prop :=
  ∃ a d : α, s.IsAPOfLengthWith l a d

open Set

namespace Green14

/-- `N` is in this set if every 2-colouring of `{1, ..., N}` has a colour-`0` AP of length `k` or a
colour-`1` AP of length `r`. -/
def mixedMonoAPGuaranteeSet (k r : ℕ) : Set ℕ :=
  { N | ∀ coloring : Icc 1 N → Fin 2,
    (∃ s : Finset (Icc 1 N), ({(s' : ℕ) | s' ∈ s}).IsAPOfLength k ∧ ∀ x ∈ s, coloring x = 0) ∨
    (∃ s : Finset (Icc 1 N), ({(s' : ℕ) | s' ∈ s}).IsAPOfLength r ∧ ∀ x ∈ s, coloring x = 1) }

/-- The least `N` in `mixedMonoAPGuaranteeSet k r`. -/
noncomputable def W (k r : ℕ) : ℕ := sInf (mixedMonoAPGuaranteeSet k r)

/-- `W(3, 7) = 46` (Ahmed-Kullmann-Snevily 2014). -/
theorem W_3_7 : W 3 7 = 46 := by
  sorry

end Green14
