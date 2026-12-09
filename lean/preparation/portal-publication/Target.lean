import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Rat.Defs

/-- The coefficient of degree `j` in the `r`th Catalan power, extended by zero. -/
def CiglerConjecture11.catalanPowerCoeff (r : ℕ) (j : ℤ) : ℚ :=
  if 0 ≤ j then
    (r : ℚ) / (2 * (j.toNat : ℚ) + r) * ((2 * j.toNat + r).choose j.toNat : ℚ)
  else 0

/-- The order-`N` Hankel determinant of the Catalan power with integer shift `s`. -/
def CiglerConjecture11.shiftedHankel (r : ℕ) (s : ℤ) (N : ℕ) : ℚ :=
  (Matrix.of fun i j : Fin N => catalanPowerCoeff r ((i : ℤ) + j + s)).det

/-- Johann Cigler, arXiv:2308.07642v2, §2.2, Conjecture 11. -/
def wishpool_target_prop : Prop :=
  ∀ k m n : ℕ, 1 ≤ k → m ≤ k + 1 →
    CiglerConjecture11.shiftedHankel (2 * k + 1) ((m : ℤ) - k + 1) ((2 * k + 1) * n + k) =
      (-1) ^ (k * n + k.choose 2) * ((2 * k + 1 : ℕ) : ℚ) ^ m * ((n + 1 : ℕ) : ℚ) ^ m
