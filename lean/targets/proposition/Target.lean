import Mathlib

def wishpool_target_prop : Prop :=
  ∀ v : ℝ, 1 < v →
    let isOverRamanujan (p : ℕ) : Prop :=
      p.Prime ∧
      2 * v < (p : ℝ) ∧
      (∀ r q : ℕ, r.Prime → q.Prime → v = (r : ℝ) / (q : ℝ) → (r : ℝ) < (p : ℝ)) ∧
      ∃ a b : ℕ,
        a.Prime ∧ b.Prime ∧
        (a : ℝ) < (p : ℝ) / v ∧ (p : ℝ) / v < (b : ℝ) ∧
        (∀ t : ℕ, a < t → t < b → ¬t.Prime) ∧
        ∃ s : ℕ, s.Prime ∧ p < s ∧ (s : ℝ) < v * (b : ℝ)
    let overCount (x : ℝ) : ℕ := by
      classical
      exact ((Finset.range (⌊x⌋₊ + 1)).filter isOverRamanujan).card
    ∀ ε : ℝ, 0 < ε →
      ∃ X : ℝ, 2 ≤ X ∧ ∀ x : ℝ, X ≤ x →
        |(overCount x : ℝ) / (Nat.primeCounting ⌊x⌋₊ : ℝ) -
          (1 - Real.exp (-(v - 1)))| < ε
