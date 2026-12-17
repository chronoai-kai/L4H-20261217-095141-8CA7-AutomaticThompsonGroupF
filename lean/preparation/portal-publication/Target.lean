import Mathlib.Computability.DFA
import Mathlib.GroupTheory.PresentedGroup

def thompsonRelations : Set (FreeGroup Bool) :=
  let x : FreeGroup Bool := FreeGroup.of false
  let y : FreeGroup Bool := FreeGroup.of true
  let comm := fun u v : FreeGroup Bool => u * v * u⁻¹ * v⁻¹
  {comm y (x * y * (x ^ 2)⁻¹), comm y (x ^ 2 * y * (x ^ 3)⁻¹)}

abbrev ThompsonF := PresentedGroup thompsonRelations

def valueOfWord (S : Set ThompsonF) (w : List S) : ThompsonF :=
  (w.map fun a => a.val).prod

def wishpool_target_prop : Prop :=
  ∃ S : Set ThompsonF, S.Finite ∧ 1 ∉ S ∧ (∀ s ∈ S, s⁻¹ ∈ S) ∧
    ∃ L : Language S, L.IsRegular ∧
      (∀ g : ThompsonF, ∃ w ∈ L, valueOfWord S w = g) ∧
      ∃ M : ℕ, ∀ u ∈ L, ∀ v ∈ L,
        (valueOfWord S u = valueOfWord S v ∨
         (valueOfWord S u)⁻¹ * valueOfWord S v ∈ S) →
        ∀ t : ℕ, ∃ z : List S, z.length ≤ M ∧
          valueOfWord S z =
            (valueOfWord S (u.take t))⁻¹ * valueOfWord S (v.take t)