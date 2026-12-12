# Baker's theorem on linear forms in logarithms in Lean 4

This repository holds one theorem and its proof, extracted from a larger
library so that it can be checked on its own. It is registered in
[Palomar](https://palomar-registry.org/), a registry of machine-checked proofs, as
[PALOMAR-2026-12-04-000041](https://palomar-registry.org/entry?id=PALOMAR-2026-12-04-000041&version=1)
(version 1, at commit `8b89043`).

A shorter port of it was merged into [LeanPool](https://github.com/LeanPool/lean-pool) on
5 December 2026, as the project
[`baker-linear-forms`](https://github.com/LeanPool/lean-pool/blob/main/LeanPool/projects/baker-linear-forms.yaml)
([LeanPool/lean-pool#1185](https://github.com/LeanPool/lean-pool/pull/1185)).

**Theorem** (Baker 1966–67). Let λ₁, …, λₙ be logarithms of algebraic numbers,
linearly independent over ℚ. Then 1, λ₁, …, λₙ are linearly independent over the
field of algebraic numbers: if β₀, β₁, …, βₙ are algebraic numbers, not all
zero, then β₀ + β₁λ₁ + ⋯ + βₙλₙ ≠ 0.

```lean
theorem BakerLinearForms.baker_linear_forms_in_logarithms_theorem (n : ℕ) (l : Fin n → ℂ)
    (hl : LinearIndependent ℚ l) (hlalg : ∀ i, IsAlgebraic ℚ (Complex.exp (l i)))
    (b₀ : ℂ) (b : Fin n → ℂ) (hb₀ : IsAlgebraic ℚ b₀) (hb : ∀ i, IsAlgebraic ℚ (b i))
    (hne : b₀ ≠ 0 ∨ ∃ i, b i ≠ 0) :
    b₀ + ∑ i, b i * l i ≠ 0
```

This is the qualitative theorem, with a constant term β₀. **No lower bound for
the linear form is stated**: the effective theorems of Baker and of
Baker–Wüstholz are not formalised here. Hermite–Lindemann and Gelfond–Schneider
are among its classical consequences.

The intended readers are those working in transcendental number theory and
Diophantine approximation, those who use Baker's theorem as a black box, and
those working on formal analytic number theory. M. Karatarakis and F. Wiedijk,
who formalised the Gelfond–Schneider theorem (Hilbert's seventh problem) in
Lean, name Baker's theorem in their conclusion as the most natural extension of
that work (*A formalization of the Gelfond–Schneider theorem*,
[arXiv:2603.24823](https://arxiv.org/abs/2603.24823), 2026, §5). Baker was
awarded the Fields Medal in 1970
([IMU](https://www.mathunion.org/imu-awards/fields-medal/fields-medals-1970)).

Sources: A. Baker, Linear forms in the logarithms of algebraic numbers I–IV,
*Mathematika* 13 (1966), 204–216; 14 (1967), 102–107 and 220–228; 15 (1968),
204–216; A. Baker, *Transcendental Number Theory*, Cambridge University Press,
1975, Theorem 2.1; M. Waldschmidt, *Diophantine Approximation on Linear
Algebraic Groups*, Grundlehren 326, Springer, 2000, Theorem 1.6, which
Waldschmidt dates to 1966 (Chapter 4), his reference being the whole series.
Part I treats linear forms without a constant term; part III (1967) proves that
a non-vanishing linear form in logarithms with algebraic coefficients is not
algebraic, which gives the constant term β₀. `Challenge.lean` explains how to
read the Lean statement.

## Where the proof lives

The canonical home of this proof, and of the wider library on Diaz's conjecture
it belongs to, is **https://github.com/carlok/diaz-modulus-lean**. There the
theorem is `Transcendence.baker_linear_forms_in_logarithms`, in
[`Diaz/Mirror/baker_linear_forms_in_logarithms.lean`](https://github.com/carlok/diaz-modulus-lean/blob/master/Diaz/Mirror/baker_linear_forms_in_logarithms.lean),
since 2 October 2026. The thirty-five modules in `BakerLinearForms/Basic/` are
its import closure at commit `ab0da60`, copied verbatim apart from the renamed
import paths and namespaces (`Diaz` to `BakerLinearForms`, `Transcendence` to
`BakerLinearForms.Transcendence`). Each file's header names the file it came
from. Corrections are made in the library first.

Twenty-six of the modules come from `Diaz/Mirror/`: each is a proof submitted
to the Prove2Me platform and accepted there. Twenty-four of them are the steps
of Baker's theorem, of 2 October 2026; the other two, `expPoly_ne_zero` and
`liouville_house`, are earlier lemmas they use. The other nine are library
modules from `Diaz/`. They come in through `Diaz.Quantisation`, which supplies
one lemma: if exp λ is algebraic, so is exp(qλ) for rational q. That module sits
on the library's base, which brings in the rest, among them Hermite–Lindemann
and the Lindemann–Weierstrass development it rests on.

**Credit.** `BakerLinearForms/Basic/LindemannWeierstrass.lean` is not our work.
It is Yuyang Zhao's Lean proof of the Lindemann–Weierstrass theorem, from the
unmerged Mathlib pull request
[leanprover-community/mathlib4#28013](https://github.com/leanprover-community/mathlib4/pull/28013),
released under Apache-2.0. diaz-modulus-lean adapted it to its Mathlib
revision, and the file keeps his copyright notices.

## What is here

| File | Contents |
| --- | --- |
| `Challenge.lean` | The statement, with `sorry`, and how to read it. Imports Mathlib only. |
| `Solution.lean` | The same declaration, proved by `BakerLinearForms.Transcendence.baker_linear_forms_in_logarithms`. |
| `BakerLinearForms/` | The proof development: thirty-five modules, 6,963 lines in the original. |
| `comparator.json` | Which declaration Comparator compares, and the permitted axioms. |
| `formalization.yaml` | Sources, provenance, scope, automation and review. |

The proof is not Baker's own. It is the route that D. Bertrand and D. W. Masser
found (Linear forms in elliptic integrals, *Invent. Math.* 58 (1980), 283–288;
D. W. Masser, A note on Baker's theorem, 1981), as Waldschmidt writes it in
Chapter 4 of his book: Baker's theorem from the criterion of Schneider–Lang in
several variables, with no zero estimate.

- `schneider_lang_cartesian` is the criterion of Schneider–Lang for
  ℂ^{d₀} × (ℂ^×)^{d₁} with d₀ ≤ 1 and a Cartesian set of points (the book's
  Corollary 4.2), proved directly as in §4.6: Siegel's lemma gives an auxiliary
  function with small values (Proposition 4.10, `siegel_small_values`), and
  Cauchy's upper estimate against Liouville's lower estimate makes it vanish on
  an initial grid. A Schwarz lemma for Cartesian products (Proposition 4.7,
  `cartesian_schwarz`), followed by Cauchy's inequality, then bounds a first
  non-vanishing derivative from above, which contradicts Liouville's lower
  estimate there.
- `baker_number_field_basis` is the book's Theorem 4.5: if (βₖ) is a basis of a
  number field K ⊂ ℂ over ℚ and ℓₖ are logarithms of algebraic numbers with
  ∑ βₖℓₖ algebraic, then every ℓₖ is zero. The criterion is applied to the
  conjugate forms, whose matrix is invertible by the trace form of K.
- `baker_linear_forms_in_logarithms` is the theorem, deduced as in §4.2.5: write
  the βⱼ in a basis of ℚ(β₁, …, βₙ) and use the independence of the λⱼ over ℚ.

Two points of the formal proof differ in form from the printed one; only the
constants change. In step 5 of §4.6 the vanishing is tracked to a given total
order rather than to a given order in each coordinate, because the change of
variables made there preserves the former. The asymptotic inequalities that the
parameters of §4.6 must satisfy, which the book states without proof, are
proved.

## Other formal work

- **HOL Light.** Commit
  [078839e](https://github.com/jrh13/hol-light/commit/078839ea84531bd6c6cec9a58ebf69ba37149e0e)
  of jrh13/hol-light (2026-11-07 17:18 UTC, committed by John Harrison, whose
  message describes the development as produced by Claude) adds the directory
  `Baker/`. Its README lists `BAKER_LINEAR_INDEPENDENCE` (Baker 1975,
  Theorem 2.1, the theorem stated here), `BAKER_FELDMAN` (Theorem 3.1, the
  effective lower bound), Gelfond–Schneider and Hermite–Lindemann as corollaries,
  and Diophantine applications.
- **Lean, a port of HOL Light.**
  [mccorvie/riemann-masullo](https://github.com/mccorvie/riemann-masullo), a
  formalisation of A. M. Masullo's *The Music of the Primes*, ports HOL Light's
  Baker core in `RiemannMasullo/ForMathlib/NumberTheory/Transcendental/`
  (`BakerLowerBound.lean`, `BakerCoreBridge.lean`; commits of 2026-11-25 UTC).
  According to its commit messages it proves the lower bound for linear forms in
  ℚ-independent logarithms (`BAKER_LOWER_BOUND_INDEPENDENT`), which implies the
  qualitative theorem.
- **Lean, the same route.** M. Karatarakis formalises the same chapter of
  Waldschmidt's book, by the same route, on the branch `baker` of
  [github.com/mkaratarakis/mathlib4](https://github.com/mkaratarakis/mathlib4/tree/baker)
  (last commit 2026-09-24 22:37 UTC), not in Mathlib; the branch `baker-padic`
  treats Brumer's p-adic analogue. The proofs here were written without use of
  it.
- **Lean, Baker's method.**
  [jcobosmeta/lean-matveev-theorem](https://github.com/jcobosmeta/lean-matveev-theorem),
  created on 2026-11-24 (13:38 UTC), proves the same theorem
  (`Matveev.Baker.baker`) by Baker's own method, following Chapter 2 of his book,
  as part of a formalisation of Matveev's lower bound.
- **Lean, in LeanPool, by another theorem.** The LeanPool project
  `roy-strong-six` (S. Krisman, N. Guan, Y. Hu; announced 2026-10-18) proves
  Waldschmidt's quotient theorem, `LeanPool.StrongSix.M2.waldschmidtTheorem1`.
  Its card does not list Baker's theorem, but the theorem follows from it, as
  LeanPool's review of the port of this repository sketches
  ([LeanPool/lean-pool#1185](https://github.com/LeanPool/lean-pool/pull/1185)).
  Its code was not read.
- **LeanEval.** The problem
  [`bakerWustholz_linearForms_logs`](https://lean-lang.org/eval/problems/bakerWustholz_linearForms_logs/)
  states the Baker–Wüstholz lower bound for homogeneous forms with integer
  coefficients, a different theorem. The leaderboard lists six accepted
  solutions, the earliest accepted at 2026-09-21 23:37 UTC, and lists none of
  them as public. The public repository
  [SkidanovAlex/leaneval-deepseek](https://github.com/SkidanovAlex/leaneval-deepseek)
  holds a solution to that problem, according to the message of its commit
  `972c32c` (2026-09-30 00:56 UTC).

## Build and check

Lean `v4.36.0` and Mathlib `v4.36.0`, as pinned in `lean-toolchain` and
`lake-manifest.json`.

```sh
lake exe cache get                                # Mathlib build cache
lake build                                        # library, Challenge, Solution
python3 scripts/check_axioms.py                   # propext, Classical.choice, Quot.sound only
python3 scripts/check-lean-sources.py             # module headers, 10,000-line cap
ruby scripts/validate-formalization.rb formalization.yaml
./scripts/verify-comparator.sh                    # Linux only
```

`verify-comparator.sh` runs the `lake comparator` that ships with the pinned
toolchain. It checks that `Solution` proves exactly the statement of
`Challenge` with only the permitted axioms, replaying the proof through Lean's
kernel and the toolchain's independent kernels NanoDa and con-ron. Its sandbox
uses bubblewrap, which needs Linux, so this step does not run on macOS; CI runs it
on Ubuntu.

## How it was made

Claude agents (Anthropic) wrote the Lean proofs and the texts in this
repository under the direction of Carlo Perassi, who is responsible for them.
The exception is the Lindemann–Weierstrass module credited above. The
twenty-six proofs from `Diaz/Mirror/` were first submitted to the Prove2Me
platform, which checked and accepted them, and then mirrored into
diaz-modulus-lean; the other nine modules were written in, or ported to, the
library itself. No mathematician has reviewed the Lean code; its correctness
rests on Lean's kernel, and in Comparator on the independent kernels as well.

## Licence

Apache-2.0; see [`LICENSE`](LICENSE).
