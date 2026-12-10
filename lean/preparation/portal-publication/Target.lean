import Mathlib

/-- An actual three-element permutation. Coordinates 0,1,2 label the source columns. -/
abbrev A222001Target.Row := Equiv.Perm (Fin 3)

/-- The source symbols 1,2,3, using the strictly increasing relabeling x ↦ x.val + 1. -/
def A222001Target.sourceEntry (r : A222001Target.Row) (j : Fin 3) : ℕ := (r j).val + 1

/-- The literal number of the two adjacent downsteps. -/
def A222001Target.descents (r : A222001Target.Row) : ℕ :=
  (if A222001Target.sourceEntry r 1 < A222001Target.sourceEntry r 0 then 1 else 0) +
    (if A222001Target.sourceEntry r 2 < A222001Target.sourceEntry r 1 then 1 else 0)

/-- Non-strict lexicographic comparison of the three actual entries. -/
def A222001Target.lexLE (r s : A222001Target.Row) : Prop :=
  A222001Target.sourceEntry r 0 < A222001Target.sourceEntry s 0 ∨ A222001Target.sourceEntry r 0 = A222001Target.sourceEntry s 0 ∧
    (A222001Target.sourceEntry r 1 < A222001Target.sourceEntry s 1 ∨ A222001Target.sourceEntry r 1 = A222001Target.sourceEntry s 1 ∧
      A222001Target.sourceEntry r 2 ≤ A222001Target.sourceEntry s 2)

/-- Rows may repeat. The two order conditions refer to the original row indices. -/
def A222001Target.Arrays (n : ℕ) := {a : Fin n → A222001Target.Row //
  Monotone (fun i => A222001Target.descents (a i)) ∧ ∀ i j, i ≤ j → A222001Target.lexLE (a j) (a i)}

/-- Barker’s cubic count for the arrays in OEIS A222001. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n →
    Nat.card (A222001Target.Arrays n) = 2 + (n + 1) * (n + 2) * (n + 3) / 6
