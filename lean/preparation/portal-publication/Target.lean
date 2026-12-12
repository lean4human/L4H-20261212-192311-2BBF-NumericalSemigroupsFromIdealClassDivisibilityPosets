import Mathlib

open scoped Pointwise

/-- The representatives of ideal classes with minimum zero. -/
def CasabellaQ62NormalizedIdeal (S : AddSubmonoid ℕ) :=
  {I : Set ℕ // 0 ∈ I ∧ I + (S : Set ℕ) ⊆ I}

/-- Divisibility by addition of a normalized ideal of the same semigroup. -/
def casabellaQ62Divides {S : AddSubmonoid ℕ}
    (I J : CasabellaQ62NormalizedIdeal S) : Prop :=
  ∃ K : CasabellaQ62NormalizedIdeal S, J.1 = I.1 + K.1

/-- Question 6.2 of arXiv:2302.09647v2, with the divisibility order. -/
def wishpool_target_prop : Prop :=
  ∀ (S₁ S₂ : AddSubmonoid ℕ),
    Set.Finite {n : ℕ | n ∉ S₁} →
    Set.Finite {n : ℕ | n ∉ S₂} →
    (∃ f : CasabellaQ62NormalizedIdeal S₁ ≃ CasabellaQ62NormalizedIdeal S₂,
      ∀ I J : CasabellaQ62NormalizedIdeal S₁,
        casabellaQ62Divides I J ↔ casabellaQ62Divides (f I) (f J)) →
    S₁ = S₂
