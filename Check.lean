import MO451543

/-!
# Independent check: MathOverflow 451543 restated from the question text

Question (MathOverflow 451543, "Comparing the slackness of Jensen's inequality for some coupled random
variables", asked by Guy Blanc (MathOverflow user 509354) on 27 July 2023; CC BY-SA 4.0): let `f : ℝ → ℝ` be
convex and let `X, Y` be random variables with a coupling such that `E[Y | X = x] = x`. Put
`μ(y) := E[X | Y = y]`. What conditions on `f` guarantee

  `E[f(X) - f(μ(Y))] ≤ E[f(Y) - f(X)]`   (1)?

The asker's hunch: `f` convex with `f''` convex suffices.

Here the finitely supported version of (1) is written out by hand. A coupling is a list of `n` atoms
`(x i, y i)` with weights `w i` (`w i ≥ 0`, `∑ w = 1`; atoms may repeat). `E[Y | X] = X` is imposed on every
fibre `{X = x₀}`, and `μ` is the fibrewise conditional mean of `x` on `{Y = y₀}`. The independent-noise class
is `X = a i` with probability `p i`, `Z = z j` with probability `r j`, `Z` independent of `X`, `E Z = 0`,
`Y = X + Z`, indexed by `Fin n × Fin m` with product weights.
-/

open MO451543

/-! ## The asker's hunch is false: `x ^ 4` -/

-- `x ^ 4` is convex, its second derivative is `12 x ^ 2`, and `12 x ^ 2` is convex
example : ConvexOn ℝ Set.univ (fun t : ℝ => t ^ 4) ∧ ConvexOn ℝ Set.univ (fun t : ℝ => 12 * t ^ 2) ∧
    deriv (deriv (fun t : ℝ => t ^ 4)) = fun t => 12 * t ^ 2 := pow_four_in_class

-- (1) fails for `x ^ 4` on some finite coupling (the three-atom coupling of NOTE.md §2)
example : ¬ Comparison (fun t => t ^ 4) := not_comparison_pow_four

/-- `x ^ 4` is not a quadratic: evaluate at `0, 1, -1, 2`. -/
theorem pow_four_not_quadratic : ¬ ∃ α β γ : ℝ, 0 ≤ α ∧ ∀ t : ℝ, t ^ 4 = α * t ^ 2 + β * t + γ := by
  rintro ⟨α, β, γ, -, h⟩
  have h0 := h 0
  have h1 := h 1
  have hm := h (-1)
  have h2 := h 2
  norm_num at h0 h1 hm h2
  linarith

-- (1) also fails for `x ^ 4` on some independent-noise coupling (Theorem 2)
theorem not_indepComparison_pow_four : ¬ IndepComparison (fun t => t ^ 4) := fun h =>
  pow_four_not_quadratic ((indepComparison_iff_of_convex _ pow_four_in_class.1).1 h)

/-! ## Theorem 1: all finite couplings -/

example (f : ℝ → ℝ) (hf : ConvexOn ℝ Set.univ f) :
    (∀ (n : ℕ) (x y w : Fin n → ℝ), (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1 →
      (∀ x₀ : ℝ, ∑ i ∈ Finset.univ.filter (fun i => x i = x₀), w i * y i =
        x₀ * ∑ i ∈ Finset.univ.filter (fun i => x i = x₀), w i) →
      ∑ i, w i * (f (x i) - f (mu x y w (y i))) ≤ ∑ i, w i * (f (y i) - f (x i)))
    ↔ ∃ α β γ : ℝ, 0 ≤ α ∧ ∀ t, f t = α * t ^ 2 + β * t + γ :=
  comparison_iff_of_convex f hf

example (f : ℝ → ℝ) (hf : Differentiable ℝ f) :
    Comparison f ↔ ∃ α β γ : ℝ, 0 ≤ α ∧ ∀ t, f t = α * t ^ 2 + β * t + γ := comparison_iff f hf

example (f : ℝ → ℝ) (hf : Continuous f) :
    Comparison f ↔ ∃ α β γ : ℝ, 0 ≤ α ∧ ∀ t, f t = α * t ^ 2 + β * t + γ :=
  comparison_iff_of_continuous f hf

/-! ## Theorem 2: independent additive noise `Y = X + Z` -/

example (f : ℝ → ℝ) (hf : ConvexOn ℝ Set.univ f) :
    (∀ (n m : ℕ) (a p : Fin n → ℝ) (z r : Fin m → ℝ),
      ((∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1) → ((∀ j, 0 ≤ r j) ∧ ∑ j, r j = 1) → ∑ j, r j * z j = 0 →
      ∑ k : Fin n × Fin m, p k.1 * r k.2 * (f (a k.1) -
          f (mu (fun k : Fin n × Fin m => a k.1) (fun k => a k.1 + z k.2) (fun k => p k.1 * r k.2)
            (a k.1 + z k.2))) ≤
        ∑ k : Fin n × Fin m, p k.1 * r k.2 * (f (a k.1 + z k.2) - f (a k.1)))
    ↔ ∃ α β γ : ℝ, 0 ≤ α ∧ ∀ t, f t = α * t ^ 2 + β * t + γ :=
  indepComparison_iff_of_convex f hf

example (f : ℝ → ℝ) (hf : Continuous f) :
    IndepComparison f ↔ ∃ α β γ : ℝ, 0 ≤ α ∧ ∀ t, f t = α * t ^ 2 + β * t + γ :=
  indepComparison_iff_of_continuous f hf

/-! ## The definitions, pinned by `rfl` -/

-- `mu` is literally `E[X | Y = y₀]` on the fibre, on `Fin n` ...
example {n : ℕ} (x y w : Fin n → ℝ) (y₀ : ℝ) : mu x y w y₀ =
    (∑ i ∈ Finset.univ.filter (fun i => y i = y₀), w i * x i) /
      (∑ i ∈ Finset.univ.filter (fun i => y i = y₀), w i) := rfl

-- ... and on the product index `Fin n × Fin m` used by `IndepComparison`
example {n m : ℕ} (x y w : Fin n × Fin m → ℝ) (y₀ : ℝ) : mu x y w y₀ =
    (∑ k ∈ Finset.univ.filter (fun k => y k = y₀), w k * x k) /
      (∑ k ∈ Finset.univ.filter (fun k => y k = y₀), w k) := rfl

example {n : ℕ} (w : Fin n → ℝ) : IsLaw w ↔ (∀ i, 0 ≤ w i) ∧ ∑ i, w i = 1 := Iff.rfl

example {n : ℕ} (x y w : Fin n → ℝ) : IsMart x y w ↔ ∀ x₀ : ℝ,
    ∑ i ∈ Finset.univ.filter (fun i => x i = x₀), w i * y i =
      x₀ * ∑ i ∈ Finset.univ.filter (fun i => x i = x₀), w i := Iff.rfl

example (f : ℝ → ℝ) : Comparison f ↔ ∀ (n : ℕ) (x y w : Fin n → ℝ), IsLaw w → IsMart x y w →
    ∑ i, w i * (f (x i) - f (mu x y w (y i))) ≤ ∑ i, w i * (f (y i) - f (x i)) := Iff.rfl

example (f : ℝ → ℝ) : IndepComparison f ↔ ∀ (n m : ℕ) (a p : Fin n → ℝ) (z r : Fin m → ℝ),
    ((∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1) → ((∀ j, 0 ≤ r j) ∧ ∑ j, r j = 1) → ∑ j, r j * z j = 0 →
      ∑ k : Fin n × Fin m, p k.1 * r k.2 * (f (a k.1) -
          f (mu (fun k : Fin n × Fin m => a k.1) (fun k => a k.1 + z k.2) (fun k => p k.1 * r k.2)
            (a k.1 + z k.2))) ≤
        ∑ k : Fin n × Fin m, p k.1 * r k.2 * (f (a k.1 + z k.2) - f (a k.1)) := Iff.rfl

/-! ## Axiom report: each line must read `[propext, Classical.choice, Quot.sound]` -/

#print axioms pow_four_in_class
#print axioms not_comparison_pow_four
#print axioms pow_four_not_quadratic
#print axioms not_indepComparison_pow_four
#print axioms comparison_iff
#print axioms comparison_iff_of_continuous
#print axioms comparison_iff_of_convex
#print axioms indepComparison_iff_of_continuous
#print axioms indepComparison_iff_of_convex
