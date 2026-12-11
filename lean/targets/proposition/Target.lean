import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [LinearOrder F] [IsStrictOrderedRing F] (e : F → F),
    (∀ t : F, 0 < e t) →
    (∀ s t : F, e (s + t) = e s * e t) →
    (∀ s t : F, s < t → e s < e t) →
    (∀ t : F, 0 < t → ∃ s : F, t = e s) →
    (∀ n : ℕ, Odd n → ∀ t : F,
      Finset.sum (Finset.range (n + 1)) (fun k => t ^ k / (Nat.factorial k : F)) ≤ e t) →
    ∀ (m : ℕ) (a : Fin m → F), ∃ b : Fin m → ℝ,
      (∀ i j : Fin m, a i = a j ↔ b i = b j) ∧
      (∀ i j : Fin m, a i ≤ a j ↔ b i ≤ b j) ∧
      (∀ i : Fin m, a i = 0 ↔ b i = 0) ∧
      (∀ i : Fin m, a i = 1 ↔ b i = 1) ∧
      (∀ i j k : Fin m, a i + a j = a k ↔ b i + b j = b k) ∧
      (∀ i j : Fin m, -a i = a j ↔ -b i = b j) ∧
      (∀ i j k : Fin m, a i * a j = a k ↔ b i * b j = b k) ∧
      (∀ i j : Fin m, e (a i) = a j ↔ Real.exp (b i) = b j)
