/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib
public import BakerLinearForms

public section

/-!
# Proved solution

The proved counterpart of the declaration stated in `Challenge.lean`. Comparator
checks that it has exactly the same name and type as its counterpart there, and
that it depends on no axiom beyond `propext`, `Quot.sound` and `Classical.choice`.

The proof is the library theorem `BakerLinearForms.Transcendence.baker_linear_forms_in_logarithms`,
whose statement is the same. The library follows the route of D. Bertrand and D. W. Masser
(*Linear forms in elliptic integrals*, Invent. Math. 58 (1980), 283–288), as M. Waldschmidt
writes it in Chapter 4 of *Diophantine Approximation on Linear Algebraic Groups* (2000):

* `BakerLinearForms.Transcendence.schneider_lang_cartesian` is the criterion of Schneider–Lang
  for `ℂ^{d₀} × (ℂ^×)^{d₁}` with `d₀ ≤ 1` (the book's Corollary 4.2), proved directly as in §4.6:
  an auxiliary function from Siegel's lemma (Proposition 4.10), a Schwarz lemma for Cartesian
  products (`BakerLinearForms.Transcendence.cartesian_schwarz`, Proposition 4.7), Liouville's
  inequality, and a first derivative that does not vanish. No zero estimate is used.
* `BakerLinearForms.Transcendence.baker_number_field_basis` is the book's Theorem 4.5: for a
  basis `(βₖ)` of a number field `K ⊂ ℂ` and logarithms `ℓₖ` of algebraic numbers, if
  `∑ βₖ ℓₖ` is algebraic then every `ℓₖ` is zero. It applies the criterion to the conjugates of
  the form, through the trace form of `K`.
* The theorem follows as in §4.2.5: write the `bⱼ` in a basis of `ℚ(b₁, …, bₙ)` over `ℚ`, apply
  Theorem 4.5 to the resulting rational combinations of the `lⱼ`, and conclude by the linear
  independence of the `lⱼ` over `ℚ`.
-/

namespace BakerLinearForms

theorem baker_linear_forms_in_logarithms_theorem (n : ℕ) (l : Fin n → ℂ)
    (hl : LinearIndependent ℚ l) (hlalg : ∀ i, IsAlgebraic ℚ (Complex.exp (l i)))
    (b₀ : ℂ) (b : Fin n → ℂ) (hb₀ : IsAlgebraic ℚ b₀) (hb : ∀ i, IsAlgebraic ℚ (b i))
    (hne : b₀ ≠ 0 ∨ ∃ i, b i ≠ 0) :
    b₀ + ∑ i, b i * l i ≠ 0 :=
  Transcendence.baker_linear_forms_in_logarithms n l hl hlalg b₀ b hb₀ hb hne

end BakerLinearForms
