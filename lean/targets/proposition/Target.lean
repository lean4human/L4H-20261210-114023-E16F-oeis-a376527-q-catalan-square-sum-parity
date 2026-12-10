import Mathlib

open Finset
open scoped BigOperators

/-- The row polynomials from the bivariate generating function of OEIS A227543. -/
noncomputable def oeisA376527Row : ℕ → Polynomial ℤ
  | 0 => 1
  | n + 1 => ∑ i : Fin (n + 1),
      Polynomial.monomial i 1 * oeisA376527Row i * oeisA376527Row (n - i)
termination_by n => n
decreasing_by all_goals omega

/-- The coefficient in column k of row n. -/
noncomputable def oeisA376527Coeff (n k : ℕ) : ℤ := (oeisA376527Row n).coeff k

/-- The sum of squared entries across the finite row. -/
noncomputable def oeisA376527SquareSum (n : ℕ) : ℤ :=
  ∑ k ∈ range (n * (n - 1) / 2 + 1), oeisA376527Coeff n k ^ 2

/-- Hanna's parity conjecture from OEIS A376527. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, Odd (oeisA376527SquareSum n) ↔ ∃ k : ℕ, n = 2 ^ k - 1
