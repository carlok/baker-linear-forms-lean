/-
Copyright (c) 2026 Carlo Perassi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import BakerLinearForms.Basic.baker_linear_forms_in_logarithms
public import BakerLinearForms.Basic.baker_number_field_basis
public import BakerLinearForms.Basic.cartesian_schwarz
public import BakerLinearForms.Basic.coord_hermite_step
public import BakerLinearForms.Basic.exists_exp_monomials_small_on_grid
public import BakerLinearForms.Basic.exists_schneider_lang_parameters
public import BakerLinearForms.Basic.expPoly_ne_zero
public import BakerLinearForms.Basic.exp_monomial_derivs
public import BakerLinearForms.Basic.exp_monomials_deriv_lattice
public import BakerLinearForms.Basic.exp_monomials_liouville_lower
public import BakerLinearForms.Basic.exp_monomials_ne_zero
public import BakerLinearForms.Basic.grid_schwarz_cauchy
public import BakerLinearForms.Basic.hermite_basis
public import BakerLinearForms.Basic.hermite_division_bound
public import BakerLinearForms.Basic.liouville_house
public import BakerLinearForms.Basic.partials_eq_iteratedFDeriv
public import BakerLinearForms.Basic.polydisc_cauchy
public import BakerLinearForms.Basic.schneider_lang_cartesian
public import BakerLinearForms.Basic.schneider_lang_extrapolation_ineq
public import BakerLinearForms.Basic.schneider_lang_vanishing_ineq
public import BakerLinearForms.Basic.siegel_small_values
public import BakerLinearForms.Basic.siegel_small_values_of_count
public import BakerLinearForms.Basic.siegel_small_values_parameters
public import BakerLinearForms.Basic.taylor_coeff_forms
public import BakerLinearForms.Basic.taylor_tail_le
public import BakerLinearForms.Basic.thue_siegel_real
public import BakerLinearForms.Basic.Axioms
public import BakerLinearForms.Basic.Closure
public import BakerLinearForms.Basic.Instantiation
public import BakerLinearForms.Basic.LindemannWeierstrass
public import BakerLinearForms.Basic.Model
public import BakerLinearForms.Basic.Multipliers
public import BakerLinearForms.Basic.Quantisation
public import BakerLinearForms.Basic.Rigidity
public import BakerLinearForms.Basic.Transfer

/-!
# Baker's theorem on linear forms in logarithms: the proof development

The thirty-five modules below `BakerLinearForms/Basic/` are the import closure of
`Transcendence.baker_linear_forms_in_logarithms` in https://github.com/carlok/diaz-modulus-lean,
copied with the import paths and the namespaces renamed. Twenty-six come from `Diaz/Mirror/` and
are proofs accepted on Prove2Me; nine are library modules from `Diaz/` that come in through
`Diaz.Quantisation`, among them the Lindemann–Weierstrass development, which is Yuyang Zhao's
(Mathlib pull request #28013).

The main theorem is `BakerLinearForms.Transcendence.baker_linear_forms_in_logarithms`. It is
deduced from `BakerLinearForms.Transcendence.baker_number_field_basis`, Baker's theorem for a basis
of a number field (Waldschmidt's Theorem 4.5), which rests on
`BakerLinearForms.Transcendence.schneider_lang_cartesian`, the criterion of Schneider–Lang for
Cartesian products (Waldschmidt's Corollary 4.2, with `d₀ ≤ 1`), and on the Schwarz lemma for
Cartesian products `BakerLinearForms.Transcendence.cartesian_schwarz` (Proposition 4.7).
-/
