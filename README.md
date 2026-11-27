# Only quadratics compare the two Jensen slacks (Lean-checked for finite couplings): an answer to MathOverflow 451543

## 1. The question and the result

MathOverflow [451543](https://mathoverflow.net/questions/451543) (Guy Blanc, 27 July 2023; unanswered as of
27 November 2026) asks the following. Let f : ℝ → ℝ be convex, and let X, Y be coupled so that E[Y | X] = X. Put
μ(Y) = E[X | Y]. For which f does

    E[f(X) − f(μ(Y))] ≤ E[f(Y) − f(X)]        (1)

hold for every such coupling? The asker proves (1) for x², shows that it fails for |x|, and conjectures that it holds
whenever f'' is convex.

**Answer: the conjecture is false, and only quadratics work.**

- **Counterexample.** f(x) = x⁴ is convex with convex f'' = 12x², but (1) fails for the coupling
  P(X = 0, Y = −1/2) = 1/3, P(X = 0, Y = 1) = 1/6, P(X = 1, Y = 1) = 1/2. Here LHS = 37/128 > RHS = 24/128.
  It also fails with independent noise Y = X + Z. One example has P(X = 0) = 9/10, P(X = 1) = 1/10, with Z
  independent of X, Z = −1/100 with probability 99/100 and Z = 99/100 with probability 1/100. A symmetric example
  is given in NOTE.md §2.1. Lean proves the explicit three-atom violation and, through Theorem 2, the existence of
  an independent-noise violation. The two displayed independent examples are checked in exact rational arithmetic
  by `code/examples.py`, not in Lean.
- **Theorem 1 (Lean-checked).** A convex f : ℝ → ℝ satisfies (1) for every finitely supported coupling with
  E[Y | X] = X if and only if f(t) = α t² + β t + γ with α ≥ 0.
- **Theorem 2 (Lean-checked).** The same holds within the smaller class Y = X + Z, where Z is independent of X,
  E Z = 0, and X, Z are finitely supported. The asker's |x| example is in this class.
- **Proved on paper only.** Convex quadratics satisfy (1) for every square-integrable coupling with E[Y | X] = X;
  this is the asker's own argument. Both theorems also hold for arbitrary f : ℝ → ℝ, because (1) forces
  convexity (NOTE.md, Remark 6.1).

The proof (NOTE.md §3) is short. A three-atom coupling (for Theorem 1) and a product of two two-point laws (for
Theorem 2), differentiated in a small parameter, force the trapezoid identity
f(d) − f(c) = ((d − c)/2)(f'(c) + f'(d)). That identity makes f quadratic. Averaging over shifts handles f that is
only continuous.

## 2. How to check

Requirements: [elan](https://github.com/leanprover/elan). The toolchain (Lean v4.36.0) and Mathlib (commit
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`) are pinned by `lean-toolchain`, `lakefile.toml` and
`lake-manifest.json`.

```
lake exe cache get   # downloads the compiled Mathlib (several GB)
lake build           # builds MO451543.lean and Check.lean
```

The build prints `#print axioms` for every main theorem. Each must report only
`[propext, Classical.choice, Quot.sound]`. `BUILD-LOG.txt` records a from-scratch build of both modules. Neither file contains `sorry`,
`admit`, `axiom` or `native_decide`.

Numerics (optional; Python 3, standard library only): `sh code/run_all.sh` reproduces every `code/*.out` file in a
few seconds. `code/examples.py` checks the x⁴ examples and the asker's examples in exact rational arithmetic,
and the x log x example of NOTE.md Remark 6.2 in floating point together with an exact integer sign check.

## 3. The Lean statements

- **`MO451543.lean`** contains the proof (838 lines). A finite coupling is a triple of functions on a finite index
  type: atoms (x i, y i) with weights w i. Atoms may repeat.
  ```lean
  def mu (x y w : ι → ℝ) (y₀ : ℝ) : ℝ :=
    (∑ i ∈ univ.filter (fun i => y i = y₀), w i * x i) / (∑ i ∈ univ.filter (fun i => y i = y₀), w i)
  def IsLaw (w : ι → ℝ) : Prop := (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1
  def IsMart (x y w : ι → ℝ) : Prop :=
    ∀ x₀ : ℝ, ∑ i ∈ univ.filter (fun i => x i = x₀), w i * y i =
      x₀ * ∑ i ∈ univ.filter (fun i => x i = x₀), w i
  def lhs (f : ℝ → ℝ) (x y w : ι → ℝ) : ℝ := ∑ i, w i * (f (x i) - f (mu x y w (y i)))
  def rhs (f : ℝ → ℝ) (x y w : ι → ℝ) : ℝ := ∑ i, w i * (f (y i) - f (x i))
  def Comparison (f : ℝ → ℝ) : Prop :=
    ∀ (n : ℕ) (x y w : Fin n → ℝ), IsLaw w → IsMart x y w → lhs f x y w ≤ rhs f x y w
  def IndepComparison (f : ℝ → ℝ) : Prop :=
    ∀ (n m : ℕ) (a p : Fin n → ℝ) (z r : Fin m → ℝ), IsLaw p → IsLaw r → ∑ j, r j * z j = 0 →
      lhs f (fun k : Fin n × Fin m => a k.1) (fun k => a k.1 + z k.2) (fun k => p k.1 * r k.2) ≤
      rhs f (fun k : Fin n × Fin m => a k.1) (fun k => a k.1 + z k.2) (fun k => p k.1 * r k.2)

  theorem not_comparison_pow_four : ¬ Comparison (fun t => t ^ 4)
  theorem pow_four_in_class :
      ConvexOn ℝ Set.univ (fun t : ℝ => t ^ 4) ∧ ConvexOn ℝ Set.univ (fun t : ℝ => 12 * t ^ 2) ∧
      deriv (deriv (fun t : ℝ => t ^ 4)) = fun t => 12 * t ^ 2
  theorem comparison_iff_of_convex (f : ℝ → ℝ) (hcvx : ConvexOn ℝ Set.univ f) :
      Comparison f ↔ ∃ α β γ : ℝ, 0 ≤ α ∧ ∀ t, f t = α * t ^ 2 + β * t + γ
  theorem indepComparison_iff_of_convex (f : ℝ → ℝ) (hcvx : ConvexOn ℝ Set.univ f) :
      IndepComparison f ↔ ∃ α β γ : ℝ, 0 ≤ α ∧ ∀ t, f t = α * t ^ 2 + β * t + γ
  ```
  - `IsMart` is E[Y | X] = X on every fibre {X = x₀}, and `mu x y w y₀` is E[X | Y = y₀].
  - `comparison_iff` (differentiable f), `comparison_iff_of_continuous` and `indepComparison_iff_of_continuous`
    are the versions assuming differentiability or continuity instead of convexity.
  - On a Y-fibre of total weight 0, `mu` is Lean's 0/0 = 0. This is harmless, because every atom of such a fibre has
    weight 0 (NOTE.md §5).
- **`Check.lean`** restates Theorems 1 and 2 with `Comparison`, `IndepComparison`, `IsLaw`, `IsMart`, `lhs` and
  `rhs` written out as explicit finite sums. It keeps the name `mu` and pins it separately by `rfl` on `Fin n` and on
  `Fin n × Fin m`, and pins `IsLaw`, `IsMart`, `Comparison` and `IndepComparison`
  by `Iff.rfl`. It proves `not_indepComparison_pow_four : ¬ IndepComparison (fun t => t ^ 4)`, and it prints the
  axioms of every main theorem.

**Not formalized:** the "if" direction for general square-integrable couplings, Remark 6.1 (no regularity
hypothesis needed), and the other remarks in NOTE.md §6. The explicit independent-noise examples are checked by
`code/examples.py`, not in Lean.

## 4. What is standard and what is new

- **New, as far as we have searched:** the counterexample to the asker's conjecture, and Theorems 1 and 2. The
  searches covered the MathOverflow thread, Math.SE, Zenodo, GitHub, arXiv and OpenAlex (NOTE.md §7).
- **Known ingredients.** The Bregman Pythagorean identity behind the heuristic is from Banerjee, Guo and Wang, IEEE
  Trans. Inform. Theory 51(7) (2005). That a symmetric Bregman divergence must come from a quadratic is folklore
  (stated as known by Nielsen and Nock, IEEE Trans. Inform. Theory 55(6) (2009)). Mean-value functional equations
  with quadratic solutions are classical (Haruki 1979, Aczél 1985, Sahoo–Riedel 1998, ch. 2). We cite these as
  background and have not read the last three in full. The formal proof uses none of them.
- **Closest result.** Hu and Wang (arXiv:2610.33786, 2026) show that a Jensen-gap functional is convex only for
  the variance. That is a different property. Neither theorem implies the other: on ℝ both select the convex
  quadratics, and on (0, ∞) the two properties differ (NOTE.md, Remark 6.2).
- **Credits.** The quadratic case and the |x| counterexample are the asker's. The independent-noise family behind
  Theorem 2 was found separately in brainstorms by Gemini 4 Neon and by Fable (NOTE.md §7).

## 5. Contents

| File | What it is |
|---|---|
| `NOTE.md` | the mathematics, the Lean summary, the remarks and the credits |
| `MO451543.lean` | the Lean proof |
| `Check.lean` | the restatement from the MathOverflow text, and the axiom report |
| `BUILD-LOG.txt` | a from-scratch build on the pinned toolchain |
| `code/` | exact-arithmetic checks of the examples and of the derivative formulas (not needed for the proof) |
| `REVIEW-RESPONSES.md`, `reviews/` | the referee reviews (of the mathematics and of this package before publication) and our responses |

## 6. Authorship, AI disclosure, license

- Ming-Chih Kao (Stanford University, GitHub @koolkao).
- The proofs, the Lean code and this text were written by Claude Code agents (Anthropic) directed by the owner.
- Brainstorms by Gemini 4 Neon and Fable contributed the independent-noise family. Independent automated reviews
  checked the mathematics (Fable, Astra 6.2, Gemini 4 Neon) and the package before publication (Astra 6.2 and
  Gemini 4 Neon, separately).
- The owner directed the work and is responsible for it.
- Code and text: Apache License 2.0 (`LICENSE`). The question quoted in `NOTE.md` and in the header of `Check.lean`
  is by Guy Blanc on MathOverflow, licensed CC BY-SA 4.0.
