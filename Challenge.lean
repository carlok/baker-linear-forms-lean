/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
-- The whole of Mathlib is imported on purpose. `Solution` sees all of Mathlib
-- through the proof development, and Comparator compares the two statements as
-- elaborated terms, instance arguments included. Importing the same closure here
-- makes the instances found for `Module ℚ ℂ` and for the finite sum the same in both.
module

public import Mathlib

public section

/-!
# Baker's theorem on linear forms in logarithms

Let `λ₁, …, λₙ` be logarithms of algebraic numbers, that is, complex numbers whose exponentials
are algebraic, and suppose that they are linearly independent over the rational numbers. Then
`1, λ₁, …, λₙ` are linearly independent over the field of algebraic numbers: if `β₀, β₁, …, βₙ`
are algebraic numbers, not all zero, then

  `β₀ + β₁ λ₁ + ⋯ + βₙ λₙ ≠ 0`.

This is the qualitative theorem of A. Baker (*Linear forms in the logarithms of algebraic
numbers I–IV*, Mathematika 13 (1966) – 15 (1968)), in its inhomogeneous form, with the constant term
`β₀`. It is Theorem 2.1 of Baker's *Transcendental Number Theory* (Cambridge University Press,
1975) and Theorem 1.6 of M. Waldschmidt's *Diophantine Approximation on Linear Algebraic Groups*
(Grundlehren 326, Springer, 2000). It gives no lower bound for the linear form; the effective
theorems of Baker and of Baker–Wüstholz are not stated here.

## Reading the Lean statement

* `l : Fin n → ℂ` is the family `λ₁, …, λₙ`. The hypothesis `IsAlgebraic ℚ (Complex.exp (l i))`
  says that `exp λᵢ` is a root of a non-zero polynomial with rational coefficients, so `λᵢ` is a
  logarithm of the algebraic number `αᵢ = exp λᵢ`, which is non-zero. No branch of the logarithm
  is chosen: every complex number whose exponential is algebraic is allowed, as in Baker's
  statement, where `log αᵢ` may be any determination.
* `LinearIndependent ℚ l` says that the `λᵢ` are linearly independent over `ℚ`.
* `b₀ : ℂ` and `b : Fin n → ℂ` are `β₀` and `β₁, …, βₙ`; `IsAlgebraic ℚ` says that each is an
  algebraic number. The hypothesis `b₀ ≠ 0 ∨ ∃ i, b i ≠ 0` says that they are not all zero.
* The conclusion `b₀ + ∑ i, b i * l i ≠ 0` is `β₀ + β₁ λ₁ + ⋯ + βₙ λₙ ≠ 0`. Holding for every such
  choice of the `β`, it is the linear independence of `1, λ₁, …, λₙ` over the algebraic numbers.

The homogeneous form (`β₀ = 0`) is the special case `b₀ = 0`. For `n = 0` the statement says only
that a non-zero algebraic number is non-zero.
-/

namespace BakerLinearForms

/-- **Baker's theorem** (Baker 1966–67), qualitative, with a constant term. If `λ₁, …, λₙ` are
logarithms of algebraic numbers, linearly independent over `ℚ`, and `β₀, …, βₙ` are algebraic
numbers, not all zero, then `β₀ + β₁ λ₁ + ⋯ + βₙ λₙ ≠ 0`. -/
theorem baker_linear_forms_in_logarithms_theorem (n : ℕ) (l : Fin n → ℂ)
    (hl : LinearIndependent ℚ l) (hlalg : ∀ i, IsAlgebraic ℚ (Complex.exp (l i)))
    (b₀ : ℂ) (b : Fin n → ℂ) (hb₀ : IsAlgebraic ℚ b₀) (hb : ∀ i, IsAlgebraic ℚ (b i))
    (hne : b₀ ≠ 0 ∨ ∃ i, b i ≠ 0) :
    b₀ + ∑ i, b i * l i ≠ 0 := by
  sorry

end BakerLinearForms
