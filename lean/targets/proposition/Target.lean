import Mathlib.Data.Nat.Prime.Defs

def deVliegerEligible (k : ℕ) : Prop :=
  0 < k ∧ (∃ p : ℕ, Nat.Prime p ∧ p ^ 2 ∣ k) ∧
    ∃ q : ℕ, Nat.Prime q ∧ q ∣ k ∧ ¬ q ^ 2 ∣ k

def deVliegerValid (a : ℕ → ℕ) : Prop :=
  Function.Injective a ∧ (∀ i, deVliegerEligible (a i)) ∧
    ∀ p : ℕ, Nat.Prime p → ∀ i : ℕ,
      p ∣ a i → (i = 0 ∨ ¬ p ∣ a (i - 1)) →
        p ∣ a (i + 1) ∧ ¬ p ∣ a (i + 2)

def deVliegerFirst (a : ℕ → ℕ) : Prop :=
  deVliegerValid a ∧ ∀ b : ℕ → ℕ, deVliegerValid b →
    ∀ i : ℕ, (∀ j : ℕ, j < i → a j = b j) → a i ≤ b i

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, deVliegerFirst a ∧
    ∀ k : ℕ, deVliegerEligible k → ∃ i : ℕ, a i = k
