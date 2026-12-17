import Mathlib

/-- Erdős's question whether distinct covering systems have arbitrarily large least moduli. -/
def wishpool_target_prop : Prop :=
  ∀ c : ℕ, ∃ S : Finset (ℤ × ℕ),
    (∀ u ∈ S, 1 < u.2 ∧ c < u.2) ∧
    (∀ u ∈ S, ∀ v ∈ S, u.2 = v.2 → u = v) ∧
    (∀ z : ℤ, ∃ u ∈ S, (u.2 : ℤ) ∣ z - u.1)
