module

public import Mathlib.NumberTheory.BernoulliPolynomials
public import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
public import Mathlib.NumberTheory.Padics.PadicVal.Basic

@[expose] public section

namespace OeisA245329

/-- The cubic binomial sequence `A245329(n) = ∑_{k=0}^n C(n, k)^3 (-8)^k`. -/
def a (n : ℕ) : ℤ :=
  ∑ k ∈ Finset.range (n + 1), (Nat.choose n k : ℤ) ^ 3 * (-8) ^ k

/-- The second-order harmonic number `H_k^{(2)} = ∑_{j=1}^k 1 / j^2`. -/
def H2 (k : ℕ) : ℚ :=
  ∑ j ∈ Finset.Icc 1 k, 1 / (j : ℚ) ^ 2

/-- Rational congruence modulo `p^r`: equality or `p`-adic valuation at least `r`. -/
def RatCong (p r : ℕ) (x y : ℚ) : Prop :=
  x = y ∨ (r : ℤ) ≤ padicValRat p (x - y)

/-- The Bernoulli polynomial value `B_m(1/3)`. -/
noncomputable def B (m : ℕ) : ℚ :=
  (Polynomial.bernoulli m).eval (1 / 3)

/-- The Fermat quotient `q_p(b) = ((b : ℚ)^(p - 1) - 1) / p`. -/
def fermatQuot (p b : ℕ) : ℚ :=
  ((b : ℚ) ^ (p - 1) - 1) / (p : ℚ)

/-- Fourth conjecture of Sun for `A245329` (Mu and Sun 2018, Theorem 1.3): for every `n ≥ 1`,
`n` divides `∑_{k=0}^{n-1} (6k + 5) (-1)^k a(k)` and the quotient is an odd integer. -/
theorem weighted_sum_div_odd :
    ∀ n : ℕ, 1 ≤ n → ∃ m : ℤ, Odd m ∧
      ∑ k ∈ Finset.range n, (6 * (k : ℤ) + 5) * (-1) ^ k * a k = n * m := by
  sorry

/-- Sharp modulo-`p^3` refinement of the fifth conjecture of Sun for `A245329`:
for every prime `p > 3`, setting `q_2 = (2^(p - 1) - 1) / p`,
`∑_{k=0}^{p-1} (6k + 5) (-1)^k a(k) ≡ 3p + p^2 (2 + 8 q_2) (mod p^3)`. -/
theorem weighted_sum_mod_cube :
    ∀ p : ℕ, p.Prime → 3 < p → ∃ m : ℤ,
      ∑ k ∈ Finset.range p, (6 * (k : ℤ) + 5) * (-1) ^ k * a k -
        (3 * (p : ℤ) + (p : ℤ) ^ 2 * (2 + 8 * ((2 : ℤ) ^ (p - 1) - 1) / (p : ℤ))) =
        (p : ℤ) ^ 3 * m := by
  sorry

/-- Fifth conjecture of Sun for `A245329`: for every prime `p`,
`∑_{k=0}^{p-1} (6k + 5) (-1)^k a(k) ≡ 3p (mod p^2)`. -/
theorem weighted_sum_mod_sq :
    ∀ p : ℕ, p.Prime → ∃ m : ℤ,
      ∑ k ∈ Finset.range p, (6 * (k : ℤ) + 5) * (-1) ^ k * a k - 3 * p =
        (p : ℤ) ^ 2 * m := by
  sorry

/-- Third conjecture of Sun for `A245329`: for every prime `p`,
`∑_{k=1}^{p-1} (-1)^k a(k) / k ≡ -3 (2^p - 2) / p (mod p)`. -/
theorem alternating_reciprocal_sum_mod_prime :
    ∀ p : ℕ, p.Prime →
      RatCong p 1 (∑ k ∈ Finset.Ico 1 p, ((-1) ^ k * a k : ℚ) / k)
        (-3 * ((2 : ℚ) ^ p - 2) / p) := by
  sorry

/-- Second conjecture of Sun for `A245329`: for every prime `p > 3`,
`∑_{k=0}^{p-1} (-1)^k a(k) H_k^{(2)} ≡ B_{p-2}(1/3) (mod p)`. -/
theorem alternating_harmonic_sq_sum_mod_prime :
    ∀ p : ℕ, p.Prime → 3 < p →
      RatCong p 1 (∑ k ∈ Finset.range p, ((-1) ^ k * a k : ℚ) * H2 k) (B (p - 2)) := by
  sorry

/-- First conjecture of Sun for `A245329`: for every prime `p > 3`,
`∑_{k=0}^{p-1} (-1)^k a(k) ≡ (p/3) - (p^2 / 12) B_{p-2}(1/3) (mod p^3)`. -/
theorem alternating_sum_mod_cube :
    ∀ p : ℕ, p.Prime → 3 < p →
      RatCong p 3 (∑ k ∈ Finset.range p, ((-1) ^ k * a k : ℚ))
        ((jacobiSym p 3 : ℚ) - (p : ℚ) ^ 2 / 12 * B (p - 2)) := by
  sorry

/-- Companion first-moment supercongruence modulo `p^3`: for every prime `p > 3`,
`∑_{k=0}^{p-1} k (-1)^k a(k) ≡ -(5/6) (p/3) + (1/2) p + (1/3) p^2 (1 + 4 q_p(2))
+ (5/72) p^2 B_{p-2}(1/3) (mod p^3)`. -/
theorem alternating_first_moment_mod_cube :
    ∀ p : ℕ, p.Prime → 3 < p →
      RatCong p 3 (∑ k ∈ Finset.range p, ((k : ℤ) * (-1) ^ k * a k : ℚ))
        (-(5 / 6 : ℚ) * (jacobiSym p 3 : ℚ) + (1 / 2 : ℚ) * (p : ℚ) +
          (1 / 3 : ℚ) * (p : ℚ) ^ 2 * (1 + 4 * (((2 : ℚ) ^ (p - 1) - 1) / (p : ℚ))) +
          (5 / 72 : ℚ) * (p : ℚ) ^ 2 * B (p - 2)) := by
  sorry

/-- Full five-part theorem resolving all conjectures of Zhi-Wei Sun for `A245329`. -/
theorem oeis_a245329 :
    (∀ p : ℕ, p.Prime → 3 < p →
      RatCong p 3 (∑ k ∈ Finset.range p, ((-1) ^ k * a k : ℚ))
        ((jacobiSym p 3 : ℚ) - (p : ℚ) ^ 2 / 12 * B (p - 2))) ∧
    (∀ p : ℕ, p.Prime → 3 < p →
      RatCong p 1 (∑ k ∈ Finset.range p, ((-1) ^ k * a k : ℚ) * H2 k) (B (p - 2))) ∧
    (∀ p : ℕ, p.Prime →
      RatCong p 1 (∑ k ∈ Finset.Ico 1 p, ((-1) ^ k * a k : ℚ) / k)
        (-3 * ((2 : ℚ) ^ p - 2) / p)) ∧
    (∀ n : ℕ, 1 ≤ n → ∃ m : ℤ, Odd m ∧
      ∑ k ∈ Finset.range n, (6 * (k : ℤ) + 5) * (-1) ^ k * a k = n * m) ∧
    (∀ p : ℕ, p.Prime → ∃ m : ℤ,
      ∑ k ∈ Finset.range p, (6 * (k : ℤ) + 5) * (-1) ^ k * a k - 3 * p = (p : ℤ) ^ 2 * m) := by
  sorry

end OeisA245329

end
