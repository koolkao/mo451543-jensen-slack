import Mathlib

/-!
# MO 451543 follow-up: Gaussian noise. The algebraic and pointwise steps of Theorem A

Paper proof: `NOTE-gaussian.md`. With noise variance 1, the estimator is `m y = 2y^3(y^2-1)/(2y^4+1)` and the
Stein (SURE) integrand of its risk is `H`, so that `risk(x) - (6x^2+3) = F(x) := E H(x + Z)`. This file proves:

* `hasDerivAt_m`, `hasDerivAt_m_cube`, `H_eq`, `H_decomp`: the derivative of `m` (and of `m^3`, the function in
  Stein's identity), the closed form `H y = Q (y^2) / (2y^4+1)^4`, and the pointwise decomposition behind
  `F(0) = 3 (E m(Z)^4 - 1)`;
* `Q_pos_of_le_half`, `Q_sign`, `Q_strict_anti`, `H_sign`, `exists_root`: `H` has exactly the sign pattern
  `-, +, -`: there is `0 < r < 1` with `H > 0` on `|y| < r` and `H < 0` on `|y| > r`;
* `cosh_comparison`, `cosh_comparison_strict`: the pointwise inequality
  `H y * (cosh (x y) - cosh (x r)) ≤ 0` (strict for `x ≠ 0`, `|y| < r`) behind `F(x) < e^{-x^2/2} cosh(x r) F(0)`;
* `abs_m_le`, `m_pow_four_le`, `m_pow_four_le_central`, `tail_bound_three_halves`, `tail_bound_two`: the pointwise
  bounds on `m` used in the proof of `E m(Z)^4 < 1`;
* `bregman_factor`, `bregman_gap`: the conditional Bregman excess `3a^4 - 4a^3 μ + μ^4 = (a-μ)^2 (2a^2 + (a+μ)^2) ≥ 0`;
* `exp_tangent`, `exp_case`: the tangent-line bound and the final inequality of Theorem B.

Not formalized: Stein's identity, the Gaussian integrals and normal-distribution constants, conditional
expectations, and Fubini (see `NOTE-gaussian.md`, Section 6).
-/

namespace MO451543Gauss

noncomputable section

/-- The estimator (noise variance 1). -/
def m (y : ℝ) : ℝ := 2 * y ^ 3 * (y ^ 2 - 1) / (2 * y ^ 4 + 1)

/-- Its derivative. -/
def dm (y : ℝ) : ℝ := (4 * y ^ 8 + 4 * y ^ 6 + 10 * y ^ 4 - 6 * y ^ 2) / (2 * y ^ 4 + 1) ^ 2

/-- The numerator polynomial, in `u = y^2`. -/
def Q (u : ℝ) : ℝ :=
  -128 * u ^ 7 - 888 * u ^ 6 + 800 * u ^ 5 - 136 * u ^ 4 - 96 * u ^ 3 + 49 * u ^ 2 - 12 * u + 6

/-- Stein/SURE integrand: `risk(x) - (6x^2+3) = E[H(x+Z)]`. -/
def H (y : ℝ) : ℝ :=
  3 * m y ^ 4 - 4 * y * m y ^ 3 + y ^ 4 + 12 * m y ^ 2 * dm y - 12 * y ^ 2 + 6

lemma den_pos (y : ℝ) : 0 < 2 * y ^ 4 + 1 := by positivity

theorem hasDerivAt_m (y : ℝ) : HasDerivAt m (dm y) y := by
  have h1 : HasDerivAt (fun y : ℝ => 2 * y ^ 3 * (y ^ 2 - 1))
      (2 * (3 * y ^ 2) * (y ^ 2 - 1) + 2 * y ^ 3 * (2 * y)) y := by
    have := ((hasDerivAt_pow 3 y).const_mul 2).mul ((hasDerivAt_pow 2 y).sub_const 1)
    convert this using 1
    push_cast
    ring
  have h2 : HasDerivAt (fun y : ℝ => 2 * y ^ 4 + 1) (2 * (4 * y ^ 3)) y := by
    have := ((hasDerivAt_pow 4 y).const_mul 2).add_const 1
    convert this using 1
  have h := h1.div h2 (den_pos y).ne'
  have hm : m = fun y : ℝ => 2 * y ^ 3 * (y ^ 2 - 1) / (2 * y ^ 4 + 1) := rfl
  rw [hm]
  convert h using 1
  unfold dm
  have := (den_pos y).ne'
  field_simp
  ring

theorem H_eq (y : ℝ) : H y = Q (y ^ 2) / (2 * y ^ 4 + 1) ^ 4 := by
  have := (den_pos y).ne'
  unfold H m dm Q
  field_simp
  ring

/-- Homogeneous (Bernstein-type) form of `Q` on `[0, 1/2]`. -/
lemma Q_hom (u s : ℝ) (h : u + s = 1 / 2) :
    Q u = (1 / 2 : ℝ) ^ 7 + (239 * u ^ 7 + 3817 * u ^ 6 * s + 10987 * u ^ 5 * s ^ 2
      + 19933 * u ^ 4 * s ^ 3 + 21629 * u ^ 3 * s ^ 4 + 13067 * u ^ 2 * s ^ 5
      + 4601 * u * s ^ 6 + 767 * s ^ 7) := by
  have hs : s = 1 / 2 - u := by linarith
  subst hs
  unfold Q
  ring

theorem Q_pos_of_le_half {u : ℝ} (h0 : 0 ≤ u) (h1 : u ≤ 1 / 2) : 0 < Q u := by
  obtain ⟨a, rfl⟩ : ∃ a : ℝ, u = a ^ 2 := ⟨Real.sqrt u, (Real.sq_sqrt h0).symm⟩
  obtain ⟨b, hb⟩ : ∃ b : ℝ, 1 / 2 - a ^ 2 = b ^ 2 :=
    ⟨Real.sqrt (1 / 2 - a ^ 2), (Real.sq_sqrt (by linarith)).symm⟩
  rw [Q_hom (a ^ 2) (b ^ 2) (by linarith)]
  positivity

/-- `Q` is decreasing on `[1/2, ∞)`. -/
lemma Q_decr (s d : ℝ) :
    Q (1 / 2 + s) - Q (1 / 2 + s + d) =
      896 * s ^ 6 * d + 2688 * s ^ 5 * d ^ 2 + 8016 * s ^ 5 * d + 4480 * s ^ 4 * d ^ 3
      + 20040 * s ^ 4 * d ^ 2 + 12680 * s ^ 4 * d + 4480 * s ^ 3 * d ^ 4 + 26720 * s ^ 3 * d ^ 3
      + 25360 * s ^ 3 * d ^ 2 + 8104 * s ^ 3 * d + 2688 * s ^ 2 * d ^ 5 + 20040 * s ^ 2 * d ^ 4
      + 25360 * s ^ 2 * d ^ 3 + 12156 * s ^ 2 * d ^ 2 + 2604 * s ^ 2 * d + 896 * s * d ^ 6
      + 8016 * s * d ^ 5 + 12680 * s * d ^ 4 + 8104 * s * d ^ 3 + 2604 * s * d ^ 2 + 431 * s * d
      + 128 * d ^ 7 + 1336 * d ^ 6 + 2536 * d ^ 5 + 2026 * d ^ 4 + 868 * d ^ 3
      + 431 / 2 * d ^ 2 + 67 / 2 * d := by
  unfold Q
  ring

/-- Single sign change of `Q` on `[0, ∞)`: once `Q u ≤ 0`, `Q v ≤ 0` for all `v ≥ u`. -/
theorem Q_sign {u v : ℝ} (h0 : 0 ≤ u) (huv : u ≤ v) (hQ : Q u ≤ 0) : Q v ≤ 0 := by
  by_cases hu : u ≤ 1 / 2
  · exact absurd (Q_pos_of_le_half h0 hu) (by linarith)
  push Not at hu
  obtain ⟨a, ha⟩ : ∃ a : ℝ, u - 1 / 2 = a ^ 2 :=
    ⟨Real.sqrt (u - 1 / 2), (Real.sq_sqrt (by linarith)).symm⟩
  obtain ⟨b, hb⟩ : ∃ b : ℝ, v - u = b ^ 2 := ⟨Real.sqrt (v - u), (Real.sq_sqrt (by linarith)).symm⟩
  have key := Q_decr (a ^ 2) (b ^ 2)
  have e1 : (1 / 2 : ℝ) + a ^ 2 = u := by linarith
  have e2 : u + b ^ 2 = v := by linarith
  rw [e1, e2] at key
  have : 0 ≤ Q u - Q v := by rw [key]; positivity
  linarith

theorem H_pos_of_sq_le_half {y : ℝ} (hy : y ^ 2 ≤ 1 / 2) : 0 < H y := by
  rw [H_eq]
  exact div_pos (Q_pos_of_le_half (sq_nonneg y) hy) (by positivity)

/-- Sign pattern of `H`: once `H y ≤ 0`, `H z ≤ 0` for every `|z| ≥ |y|`. -/
theorem H_sign {y z : ℝ} (hyz : |y| ≤ |z|) (hH : H y ≤ 0) : H z ≤ 0 := by
  rw [H_eq] at hH ⊢
  have hd : ∀ t : ℝ, 0 < (2 * t ^ 4 + 1) ^ 4 := fun t => by positivity
  have hQy : Q (y ^ 2) ≤ 0 := by
    by_contra h
    push Not at h
    exact absurd hH (not_le.mpr (div_pos h (hd y)))
  have hsq : y ^ 2 ≤ z ^ 2 := by
    rw [← sq_abs y, ← sq_abs z]
    exact pow_le_pow_left₀ (abs_nonneg y) hyz 2
  exact div_nonpos_of_nonpos_of_nonneg (Q_sign (sq_nonneg y) hsq hQy) (hd z).le

/-- The factorization of the conditional Bregman excess for `x^4`. -/
theorem bregman_factor (a μ : ℝ) :
    3 * a ^ 4 - 4 * a ^ 3 * μ + μ ^ 4 = (a - μ) ^ 2 * (2 * a ^ 2 + (a + μ) ^ 2) := by
  ring

/-- Conditional Bregman excess for `x^4`: `E[D(X,a)|Y] - E[D(X,μ)|Y] = 3a^4 - 4a^3 μ + μ^4 ≥ 0`. -/
theorem bregman_gap (a μ : ℝ) : 0 ≤ 3 * a ^ 4 - 4 * a ^ 3 * μ + μ ^ 4 := by
  have : 3 * a ^ 4 - 4 * a ^ 3 * μ + μ ^ 4 = (a - μ) ^ 2 * (2 * a ^ 2 + (a + μ) ^ 2) := by ring
  rw [this]
  positivity

/-- Exponential case: `e^{-s} ≥ 2 - e^{s}`. -/
theorem exp_case (s : ℝ) : 2 - Real.exp s ≤ Real.exp (-s) := by
  have h := Real.exp_pos s
  have h2 : Real.exp (-s) * Real.exp s = 1 := by rw [← Real.exp_add]; simp
  nlinarith [sq_nonneg (Real.exp s - 1), Real.exp_pos (-s)]


/-- `m^3`, the function in Stein's identity `E[Z g(x+Z)] = E[g'(x+Z)]`, has derivative `3 m^2 m'`. -/
theorem hasDerivAt_m_cube (y : ℝ) : HasDerivAt (fun t => m t ^ 3) (3 * m y ^ 2 * dm y) y := by
  have h := (hasDerivAt_m y).fun_pow 3
  convert h using 1

/-- Pointwise decomposition: `H = (3m^4 - 3) + (12 m^2 m' - 4 y m^3) + (y^4 - 12 y^2 + 9)`. The last two groups
have mean zero under `y = Z ~ N(0,1)` (Stein, and `E Z^4 = 3`, `E Z^2 = 1`), so `F(0) = 3 (E m(Z)^4 - 1)`. -/
theorem H_decomp (y : ℝ) :
    H y = (3 * m y ^ 4 - 3) + (12 * m y ^ 2 * dm y - 4 * y * m y ^ 3) + (y ^ 4 - 12 * y ^ 2 + 9) := by
  unfold H
  ring

/-- Strict form of `Q_decr`, isolating the linear term `67/2 * d`. -/
lemma Q_decr_strict_form (s d : ℝ) :
    Q (1 / 2 + s) - Q (1 / 2 + s + d) - 67 / 2 * d =
      128 * d ^ 7 + 896 * d ^ 6 * s + 1336 * d ^ 6 + 2688 * d ^ 5 * s ^ 2 + 8016 * d ^ 5 * s
      + 2536 * d ^ 5 + 4480 * d ^ 4 * s ^ 3 + 20040 * d ^ 4 * s ^ 2 + 12680 * d ^ 4 * s + 2026 * d ^ 4
      + 4480 * d ^ 3 * s ^ 4 + 26720 * d ^ 3 * s ^ 3 + 25360 * d ^ 3 * s ^ 2 + 8104 * d ^ 3 * s
      + 868 * d ^ 3 + 2688 * d ^ 2 * s ^ 5 + 20040 * d ^ 2 * s ^ 4 + 25360 * d ^ 2 * s ^ 3
      + 12156 * d ^ 2 * s ^ 2 + 2604 * d ^ 2 * s + 431 / 2 * d ^ 2 + 896 * d * s ^ 6 + 8016 * d * s ^ 5
      + 12680 * d * s ^ 4 + 8104 * d * s ^ 3 + 2604 * d * s ^ 2 + 431 * d * s := by
  unfold Q
  ring

/-- `Q` is strictly decreasing on `[1/2, ∞)`. -/
theorem Q_strict_anti {u v : ℝ} (hu : 1 / 2 ≤ u) (huv : u < v) : Q v < Q u := by
  obtain ⟨a, ha⟩ : ∃ a : ℝ, u - 1 / 2 = a ^ 2 :=
    ⟨Real.sqrt (u - 1 / 2), (Real.sq_sqrt (by linarith)).symm⟩
  obtain ⟨b, hb⟩ : ∃ b : ℝ, v - u = b ^ 2 := ⟨Real.sqrt (v - u), (Real.sq_sqrt (by linarith)).symm⟩
  have key := Q_decr_strict_form (a ^ 2) (b ^ 2)
  have e1 : (1 / 2 : ℝ) + a ^ 2 = u := by linarith
  have e2 : u + b ^ 2 = v := by linarith
  rw [e1, e2] at key
  have h0 : 0 ≤ Q u - Q v - 67 / 2 * b ^ 2 := by rw [key]; positivity
  have hb2 : 0 < b ^ 2 := by rw [← hb]; linarith
  linarith

/-- The sign pattern of `H`: one sign change at `±r`, with `0 < r < 1`. -/
theorem exists_root : ∃ r : ℝ, 0 < r ∧ r < 1 ∧ (∀ y : ℝ, |y| < r → 0 < H y) ∧
    (∀ y : ℝ, r < |y| → H y < 0) := by
  have hc : Continuous Q := by unfold Q; fun_prop
  have hQ1 : Q 1 = -405 := by unfold Q; norm_num
  have hQh : Q (1 / 2) = 15 / 8 := by unfold Q; norm_num
  have hmem : (0 : ℝ) ∈ Q '' Set.Icc (1 / 2 : ℝ) 1 :=
    intermediate_value_Icc' (by norm_num) hc.continuousOn
      (Set.mem_Icc.mpr ⟨by rw [hQ1]; norm_num, by rw [hQh]; norm_num⟩)
  obtain ⟨u0, ⟨hu0a, hu0b⟩, hQu0⟩ := hmem
  have hu0pos : 0 < u0 := by linarith
  have hne : u0 ≠ 1 := by rintro rfl; rw [hQ1] at hQu0; norm_num at hQu0
  have hs := Real.sq_sqrt hu0pos.le
  have hs0 := Real.sqrt_nonneg u0
  have hd : ∀ t : ℝ, 0 < (2 * t ^ 4 + 1) ^ 4 := fun t => by positivity
  refine ⟨Real.sqrt u0, Real.sqrt_pos.mpr hu0pos, ?_, ?_, ?_⟩
  · rw [Real.sqrt_lt' one_pos, one_pow]
    exact lt_of_le_of_ne hu0b hne
  · intro y hy
    have hy2 : y ^ 2 < u0 := by nlinarith [abs_nonneg y, sq_abs y]
    rw [H_eq]
    refine div_pos ?_ (hd y)
    by_cases h : y ^ 2 ≤ 1 / 2
    · exact Q_pos_of_le_half (sq_nonneg y) h
    · push Not at h
      have := Q_strict_anti h.le hy2
      linarith
  · intro y hy
    have hy2 : u0 < y ^ 2 := by nlinarith [abs_nonneg y, sq_abs y]
    rw [H_eq]
    refine div_neg_of_neg_of_pos ?_ (hd y)
    have := Q_strict_anti hu0a hy2
    linarith

/-- Astra's comparison: if `H` is positive inside `|y| < r` and negative outside, then
`H y (cosh (x y) - cosh (x r)) ≤ 0` for all `x, y`. Integrating against `φ(y) dy` gives
`F(x) ≤ e^{-x^2/2} cosh(x r) F(0)`. -/
theorem cosh_comparison {r : ℝ} (hr : 0 ≤ r) (hpos : ∀ y : ℝ, |y| < r → 0 < H y)
    (hneg : ∀ y : ℝ, r < |y| → H y < 0) (x y : ℝ) :
    H y * (Real.cosh (x * y) - Real.cosh (x * r)) ≤ 0 := by
  rcases lt_trichotomy (|y|) r with h | h | h
  · have h1 := hpos y h
    have h2 : Real.cosh (x * y) ≤ Real.cosh (x * r) := by
      rw [Real.cosh_le_cosh, abs_mul, abs_mul, abs_of_nonneg hr]
      exact mul_le_mul_of_nonneg_left h.le (abs_nonneg x)
    nlinarith
  · have h2 : Real.cosh (x * y) = Real.cosh (x * r) := by
      rw [← Real.cosh_abs (x * y), ← Real.cosh_abs (x * r), abs_mul, abs_mul, h, abs_of_nonneg hr]
    rw [h2]
    simp
  · have h1 := hneg y h
    have h2 : Real.cosh (x * r) ≤ Real.cosh (x * y) := by
      rw [Real.cosh_le_cosh, abs_mul, abs_mul, abs_of_nonneg hr]
      exact mul_le_mul_of_nonneg_left h.le (abs_nonneg x)
    nlinarith

/-- The strict case, on `|y| < r` with `x ≠ 0` (a set of positive measure), gives `F(x) < e^{-x^2/2} cosh(x r) F(0)`. -/
theorem cosh_comparison_strict {r : ℝ} (hr : 0 ≤ r) (hpos : ∀ y : ℝ, |y| < r → 0 < H y)
    {x y : ℝ} (hx : x ≠ 0) (hy : |y| < r) :
    H y * (Real.cosh (x * y) - Real.cosh (x * r)) < 0 := by
  have h1 := hpos y hy
  have h2 : Real.cosh (x * y) < Real.cosh (x * r) := by
    rw [Real.cosh_lt_cosh, abs_mul, abs_mul, abs_of_nonneg hr]
    exact mul_lt_mul_of_pos_left hy (abs_pos.mpr hx)
  nlinarith

/-- `|m y| ≤ |y|` (in squared form), so `m` has the linear growth needed for Stein's identity. -/
theorem abs_m_le (y : ℝ) : m y ^ 2 ≤ y ^ 2 := by
  have hd := den_pos y
  have hne := hd.ne'
  have key : (y ^ 2 - m y ^ 2) * (2 * y ^ 4 + 1) ^ 2 =
      y ^ 2 * (2 * y ^ 2 + 1) * (4 * y ^ 4 - 2 * y ^ 2 + 1) := by
    unfold m
    field_simp
    ring
  have h3 : 0 ≤ 4 * y ^ 4 - 2 * y ^ 2 + 1 := by nlinarith [sq_nonneg (2 * y ^ 2 - 1), sq_nonneg y]
  have h4 : 0 ≤ y ^ 2 * (2 * y ^ 2 + 1) * (4 * y ^ 4 - 2 * y ^ 2 + 1) :=
    mul_nonneg (mul_nonneg (sq_nonneg y) (by positivity)) h3
  have h5 : 0 < (2 * y ^ 4 + 1) ^ 2 := by positivity
  by_contra hc
  push Not at hc
  nlinarith

/-- `m y = (y - 1/y) * (2y^4/(2y^4+1))` for `y ≠ 0`. -/
lemma m_eq_mul {y : ℝ} (hy : y ≠ 0) : m y = (y - 1 / y) * (2 * y ^ 4 / (2 * y ^ 4 + 1)) := by
  have := (den_pos y).ne'
  unfold m
  field_simp

/-- `m(y)^4 ≤ (y - 1/y)^4` for `y ≠ 0`. -/
theorem m_pow_four_le {y : ℝ} (hy : y ≠ 0) : m y ^ 4 ≤ (y - 1 / y) ^ 4 := by
  have hd := den_pos y
  have hne := hd.ne'
  have hk0 : 0 ≤ 2 * y ^ 4 / (2 * y ^ 4 + 1) := by positivity
  have hk1 : 2 * y ^ 4 / (2 * y ^ 4 + 1) ≤ 1 := by
    rw [div_le_one hd]
    linarith
  rw [m_eq_mul hy, mul_pow]
  have h4 : (2 * y ^ 4 / (2 * y ^ 4 + 1)) ^ 4 ≤ 1 := pow_le_one₀ hk0 hk1
  have h5 : 0 ≤ (y - 1 / y) ^ 4 := by positivity
  nlinarith

/-- Central bound: `m(y)^2 ≤ 2/27` for `y^2 ≤ 1`. -/
theorem m_sq_le_central {y : ℝ} (hy : y ^ 2 ≤ 1) : m y ^ 2 ≤ 2 / 27 := by
  have hd := den_pos y
  have hne := hd.ne'
  have e : m y ^ 2 = (y ^ 2 * (y ^ 2 - 1) ^ 2) * (4 * y ^ 4 / (2 * y ^ 4 + 1) ^ 2) := by
    unfold m
    field_simp
    ring
  have h1 : y ^ 2 * (y ^ 2 - 1) ^ 2 ≤ 4 / 27 := by
    have e1 : 4 / 27 - y ^ 2 * (y ^ 2 - 1) ^ 2 = (1 - 3 * y ^ 2) ^ 2 * (4 - 3 * y ^ 2) / 27 := by ring
    have e2 : 0 ≤ (1 - 3 * y ^ 2) ^ 2 * (4 - 3 * y ^ 2) / 27 := by
      refine div_nonneg ?_ (by norm_num)
      exact mul_nonneg (sq_nonneg _) (by linarith)
    linarith
  have h2 : 4 * y ^ 4 / (2 * y ^ 4 + 1) ^ 2 ≤ 1 / 2 := by
    rw [div_le_iff₀ (by positivity)]
    nlinarith [sq_nonneg (2 * y ^ 4 - 1)]
  have h3 : 0 ≤ y ^ 2 * (y ^ 2 - 1) ^ 2 := mul_nonneg (sq_nonneg _) (sq_nonneg _)
  have h4 : 0 ≤ 4 * y ^ 4 / (2 * y ^ 4 + 1) ^ 2 := by positivity
  rw [e]
  calc (y ^ 2 * (y ^ 2 - 1) ^ 2) * (4 * y ^ 4 / (2 * y ^ 4 + 1) ^ 2) ≤ 4 / 27 * (1 / 2) :=
        mul_le_mul h1 h2 h4 (by norm_num)
    _ = 2 / 27 := by norm_num

/-- Central bound: `m(y)^4 ≤ 4/729` for `|y| ≤ 1`. -/
theorem m_pow_four_le_central {y : ℝ} (hy : y ^ 2 ≤ 1) : m y ^ 4 ≤ 4 / 729 := by
  have h := m_sq_le_central hy
  have h0 := sq_nonneg (m y)
  have e : m y ^ 4 = (m y ^ 2) ^ 2 := by ring
  rw [e]
  nlinarith

/-- The polynomial `T_c(u) = (u-1)^4 ((2u^2+1)^4 - 16u^8) - c u^2 (2u^2+1)^4`, the numerator of
`(y - 1/y)^4 - m(y)^4 - c` at `u = y^2`. -/
def T (c u : ℝ) : ℝ := (u - 1) ^ 4 * ((2 * u ^ 2 + 1) ^ 4 - 16 * u ^ 8) - c * u ^ 2 * (2 * u ^ 2 + 1) ^ 4

lemma tail_identity (c : ℝ) {y : ℝ} (hy : y ≠ 0) :
    ((y - 1 / y) ^ 4 - m y ^ 4 - c) * (y ^ 4 * (2 * y ^ 4 + 1) ^ 4) = T c (y ^ 2) := by
  have := (den_pos y).ne'
  unfold m T
  field_simp
  ring

lemma T_shift_three_halves (t : ℝ) :
    T (7 / 50) (9 / 4 + t) = (744 / 25) * t ^ 10 + (2708 / 5) * t ^ 9 + (219961 / 50) * t ^ 8
      + (523339 / 25) * t ^ 7 + (5146721 / 80) * t ^ 6 + (106029659 / 800) * t ^ 5
      + (1173500997 / 6400) * t ^ 4 + (1055403531 / 6400) * t ^ 3 + (3621832389 / 40960) * t ^ 2
      + (9245724089 / 409600) * t + (2892961853 / 3276800) := by
  unfold T
  ring

lemma T_shift_two (t : ℝ) :
    T (29 / 50) (4 + t) = (568 / 25) * t ^ 10 + (3904 / 5) * t ^ 9 + (298696 / 25) * t ^ 8
      + (2671392 / 25) * t ^ 7 + (3078252 / 5) * t ^ 6 + (59259936 / 25) * t ^ 5
      + (152561389 / 25) * t ^ 4 + (253559628 / 25) * t ^ 3 + (99109683 / 10) * t ^ 2
      + (110374488 / 25) * t + (2989953 / 25) := by
  unfold T
  ring

lemma tail_of_T {c y : ℝ} (hy : y ≠ 0) (hy2 : 0 < y ^ 2) (hT : 0 ≤ T c (y ^ 2)) :
    c ≤ (y - 1 / y) ^ 4 - m y ^ 4 := by
  have key := tail_identity c hy
  have h4 : 0 < y ^ 4 := by
    have e : y ^ 4 = (y ^ 2) ^ 2 := by ring
    rw [e]
    exact pow_pos hy2 2
  have hpos : 0 < y ^ 4 * (2 * y ^ 4 + 1) ^ 4 := mul_pos h4 (pow_pos (den_pos y) 4)
  by_contra hc
  push Not at hc
  have : ((y - 1 / y) ^ 4 - m y ^ 4 - c) * (y ^ 4 * (2 * y ^ 4 + 1) ^ 4) < 0 :=
    mul_neg_of_neg_of_pos (by linarith) hpos
  linarith

/-- Tail bound: `(y - 1/y)^4 - m(y)^4 ≥ 7/50` for `|y| ≥ 3/2`. -/
theorem tail_bound_three_halves {y : ℝ} (hy : 9 / 4 ≤ y ^ 2) : 7 / 50 ≤ (y - 1 / y) ^ 4 - m y ^ 4 := by
  have hy0 : y ≠ 0 := by rintro rfl; norm_num at hy
  apply tail_of_T hy0 (by linarith)
  obtain ⟨s, hs⟩ : ∃ s : ℝ, y ^ 2 - 9 / 4 = s ^ 2 :=
    ⟨Real.sqrt (y ^ 2 - 9 / 4), (Real.sq_sqrt (by linarith)).symm⟩
  have e : y ^ 2 = 9 / 4 + s ^ 2 := by linarith
  rw [e, T_shift_three_halves]
  positivity

/-- Tail bound: `(y - 1/y)^4 - m(y)^4 ≥ 29/50` for `|y| ≥ 2`. -/
theorem tail_bound_two {y : ℝ} (hy : 4 ≤ y ^ 2) : 29 / 50 ≤ (y - 1 / y) ^ 4 - m y ^ 4 := by
  have hy0 : y ≠ 0 := by rintro rfl; norm_num at hy
  apply tail_of_T hy0 (by linarith)
  obtain ⟨s, hs⟩ : ∃ s : ℝ, y ^ 2 - 4 = s ^ 2 :=
    ⟨Real.sqrt (y ^ 2 - 4), (Real.sq_sqrt (by linarith)).symm⟩
  have e : y ^ 2 = 4 + s ^ 2 := by linarith
  rw [e, T_shift_two]
  positivity

/-- Tangent-line bound used in Theorem B: `e^b (1 + u - b) ≤ e^u`. -/
theorem exp_tangent (u b : ℝ) : Real.exp b * (1 + u - b) ≤ Real.exp u := by
  have h1 : 1 + u - b ≤ Real.exp (u - b) := by linarith [Real.add_one_le_exp (u - b)]
  have h2 : Real.exp u = Real.exp b * Real.exp (u - b) := by rw [← Real.exp_add]; congr 1; ring
  rw [h2]
  exact mul_le_mul_of_nonneg_left h1 (Real.exp_pos b).le

end

end MO451543Gauss
