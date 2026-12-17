import Mathlib

def wishpool_target_prop : Prop :=
  ∃ ω : ℕ → ℝ, Filter.Tendsto ω Filter.atTop Filter.atTop ∧
    ∀ A : Finset ℕ, (∀ a ∈ A, 0 < a) →
      ∃ B : Finset ℕ, B ⊆ A ∧ IsSumFree (B : Set ℕ) ∧
        (A.card : ℝ) / 3 + ω A.card ≤ (B.card : ℝ)
