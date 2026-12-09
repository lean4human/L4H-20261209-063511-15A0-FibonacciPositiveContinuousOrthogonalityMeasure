import Mathlib.Algebra.Polynomial.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

open MeasureTheory

/-- The size-`n` determinant `A_n` in (2.10). The sequence indices start at one. -/
noncomputable def PetrovScott10_5.A (x y : ℕ → ℝ) (n : ℕ) : ℝ :=
  Matrix.det (Matrix.of fun i j : Fin n =>
    if i = j then x (i.val + 1)
    else if j.val = i.val + 1 then y (i.val + 1)
    else if i.val = j.val + 1 then 1 else 0)

/-- The size-`k + 1` determinant `B_k` in (2.10) with both sequences shifted by `r`. -/
noncomputable def PetrovScott10_5.B (x y : ℕ → ℝ) (k r : ℕ) : ℝ :=
  Matrix.det (Matrix.of fun i j : Fin (k + 1) =>
    if i.val = 0 ∧ j.val = 0 then y (r + 1)
    else if i.val = 0 ∧ j.val = 1 then x (r + 1) * y (r + 2)
    else if i = j then x (r + i.val + 2)
    else if j.val = i.val + 1 then y (r + i.val + 2)
    else if i.val = j.val + 1 then 1 else 0)

/-- Strict positivity of all clone Schur evaluations, using the equivalent determinant
criterion in §4.1, including `A_0 = 1` and all shifted `B_0`. -/
def PetrovScott10_5.FibonacciPositive (x y : ℕ → ℝ) : Prop :=
  (∀ n : ℕ, 0 < PetrovScott10_5.A x y n) ∧
    (∀ k r : ℕ, 0 < PetrovScott10_5.B x y k r)

/-- The monic polynomials from the three-term recurrence in Theorem 7.1. -/
noncomputable def PetrovScott10_5.polynomial (x y : ℕ → ℝ) : ℕ → Polynomial ℝ
  | 0 => 1
  | 1 => Polynomial.X - Polynomial.C (x 1)
  | n + 2 =>
      (Polynomial.X - Polynomial.C (x (n + 2))) * polynomial x y (n + 1) -
        Polynomial.C (y (n + 1)) * polynomial x y n

/-- A normalized Stieltjes orthogonality measure for the recurrence of `(x, y)`. -/
def PetrovScott10_5.OrthogonalityMeasure (x y : ℕ → ℝ) (ν : Measure ℝ) : Prop :=
  ν Set.univ = 1 ∧ ν (Set.Iio 0) = 0 ∧
    (∀ n : ℕ, Integrable (fun t : ℝ => t ^ n) ν) ∧
    (∀ m n : ℕ, m ≠ n →
      (∫ t, (PetrovScott10_5.polynomial x y m).eval t *
        (PetrovScott10_5.polynomial x y n).eval t ∂ν) = 0)

/-- Petrov–Scott Problem 10.5, with continuity of the measure expressed by zero singleton mass. -/
def wishpool_target_prop : Prop :=
  ∃ (x y : ℕ → ℝ) (ν : Measure ℝ),
    PetrovScott10_5.FibonacciPositive x y ∧
      PetrovScott10_5.OrthogonalityMeasure x y ν ∧
      ∀ t : ℝ, ν {t} = 0
