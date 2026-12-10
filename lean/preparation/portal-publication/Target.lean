import Mathlib

def wishpool_target_prop : Prop :=
  ∀ p q r : ℕ, Nat.Prime p → Nat.Prime q → Nat.Prime r →
    p ≠ q → p ≠ r → q ≠ r → p ≠ 2 →
    let a : Polynomial ℤ :=
      Polynomial.X * (Polynomial.cyclotomic p ℤ)^2 *
        (Polynomial.cyclotomic q ℤ)^2 * Polynomial.cyclotomic (p * q) ℤ *
        Polynomial.cyclotomic (p * r) ℤ * Polynomial.cyclotomic (q * r) ℤ *
        Polynomial.cyclotomic (p * q * r) ℤ
    let b : Polynomial ℤ :=
      Polynomial.X * (Polynomial.cyclotomic r ℤ)^2 *
        Polynomial.cyclotomic (p * q) ℤ * Polynomial.cyclotomic (p * r) ℤ *
        Polynomial.cyclotomic (q * r) ℤ * Polynomial.cyclotomic (p * q * r) ℤ
    (∃ n : ℕ, a.coeff n < 0) ∨ (∃ n : ℕ, b.coeff n < 0)
