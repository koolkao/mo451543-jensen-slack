# Gaussian noise: x⁴ and e^{cx} do satisfy the slack comparison (follow-up to MathOverflow 451543)

Ming-Chih Kao (Stanford University), 27 November 2026. Version 1.1 of this repository. `NOTE.md` shows that only
quadratics satisfy (1) for all couplings, or even for all independent-noise couplings. This note fixes the noise
law to be **Gaussian**. Then (1) holds for x⁴ and for every exponential e^{cx}, though not for |x|, and x⁴ fails
again under Laplace noise. Section 6 says which steps are checked in Lean, which are proved on paper only, and which
use a computer.

## 1. Setting and results

Let X be a real random variable and Z ~ N(0, 1) independent of X. Fix σ > 0 (throughout), put Y = X + σZ, and let
μ(Y) = E[X | Y]. Then E[Y | X] = X, so this is a coupling of the kind in MathOverflow 451543, and the comparison is

    E[f(X) − f(μ(Y))] ≤ E[f(Y) − f(X)].        (1)

As in `NOTE.md`, write Δ_f := E f(Y) + E f(μ(Y)) − 2 E f(X) = RHS − LHS.

**Theorem A (quartic).** If E X⁴ < ∞, then

    E X⁴ − E μ(Y)⁴ < 6σ² E X² + 3σ⁴,

so (1) holds for f(x) = x⁴, with strict inequality (Δ_{x⁴} > 0).

**Theorem B (exponential).** Let c ∈ ℝ. If E|X| < ∞ and E e^{cX} < ∞, then

    E e^{c μ(Y)} ≥ e^{−c²σ²/2} E e^{cX},

so (1) holds for f(x) = e^{cx}. Indeed Δ_{e^{cx}} ≥ 4 sinh²(c²σ²/4) E e^{cX}, which is > 0 for c ≠ 0. The constant
e^{−c²σ²/2} is sharp: for X ~ N(0, v), the ratio E e^{cμ}/E e^{cX} = exp(−c²σ²v/(2(v + σ²))) tends to
e^{−c²σ²/2} as v → ∞.

**Corollary C (a cone of functions).** Under Gaussian noise of any variance σ² > 0, (1) holds for every finite
nonnegative combination of convex quadratics, of the quartics (x + a)⁴ and of the exponentials e^{cx} (a, c ∈ ℝ),
provided X satisfies the moment hypothesis of **every** term with a positive coefficient: E X² < ∞ for a quadratic,
E X⁴ < ∞ for a quartic, and E|X| < ∞ with E e^{cX} < ∞ for e^{cx}. This cone contains every convex polynomial of
degree at most 4 and cosh(cx) (which needs E e^{cX} < ∞ and E e^{−cX} < ∞). The inequality is strict when some
quartic or some e^{cx} with c ≠ 0 has a positive coefficient.

**Contrast 1 (|x| fails under Gaussian noise).** For f(x) = |x|, X = ±1 with probability 1/2 each and σ = 1,

    Δ_{|x|} = 2φ(1) − 4(1 − Φ(1)) = −0.15067956669 (rounded) < 0.

**Contrast 2 (x⁴ fails under Laplace noise).** Let Z be Laplace with variance 1 (density e^{−√2|z|}/√2). For the
symmetric 17-atom law of X in Section 5.2, Δ_{x⁴} < −0.0678 < 0 (certified). So
in Theorem A the Gaussian hypothesis cannot be weakened to "symmetric and log-concave".

So for x⁴ the answer depends on the noise law, not only on the class "independent noise".

## 2. Proof of Theorem B

Put s = c²σ²/2 and a = cY − c²σ². Then a is a function of Y. For real u and b, e^u ≥ e^b (1 + u − b) (tangent
line; Lean `exp_tangent`). Apply it with u = cμ and b = a:

    e^{cμ} ≥ e^a (1 + cμ − a).

Let W = 1 + cX − a = 1 + c²σ² − cσZ. Then W is integrable and E[W | Y] = 1 + cμ − a, because a is a function of Y
and X is integrable. Also

    e^a W = e^{cX} · e^{cσZ − c²σ²} (1 + c²σ² − cσZ)

is a product of two independent integrable factors, so e^a W is integrable. Since e^a ≥ 0 is a function of Y,
E[e^a W | Y] = e^a E[W | Y] (pull-out property, valid because W and e^a W are integrable). Taking expectations,

    E e^{cμ} ≥ E[e^a W] = E e^{cX} · e^{−c²σ²} E[e^{tZ}(1 + t² − tZ)]   (t = cσ)
             = E e^{cX} · e^{−2s} · e^{s} = e^{−s} E e^{cX},

using E e^{tZ} = e^{t²/2} and E[Z e^{tZ}] = t e^{t²/2}. (The left side is finite: e^{cμ} ≤ E[e^{cX} | Y] by
conditional Jensen.) Also E e^{cY} = e^{s} E e^{cX}. Hence

    Δ_{e^{cx}} = (e^{s} − 2) E e^{cX} + E e^{cμ} ≥ (e^{s} + e^{−s} − 2) E e^{cX} = 4 sinh²(s/2) E e^{cX} ≥ 0,

with strict inequality for c ≠ 0 (Lean `exp_case`: 2 − e^{s} ≤ e^{−s}). ∎

For c ≠ 0 (for c = 0 there is nothing to prove), the estimator a/c = Y − cσ² is the best shift for this argument: with b = c(Y − τ), the same computation gives
e^{−cτ + s}(1 + cτ − c²σ²) E e^{cX}, which is largest at τ = cσ². Sharpness: for X ~ N(0, v), μ = vY/(v + σ²) is
Gaussian with variance v²/(v + σ²), which gives the ratio stated in Theorem B.

## 3. Proof of Theorem A

### Step 1: reduction

Replacing (X, Y, σ) by (X/σ, Y/σ, 1) generates the same σ-algebra, so it replaces μ by μ/σ. Every term of the
inequality scales by σ⁻⁴, so we may take **σ = 1**. By independence, E Y⁴ = E X⁴ + 6 E X² + 3, so

    Δ_{x⁴} = 6 E X² + 3 − (E X⁴ − E μ⁴).

### Step 2: a Bayes-risk bound

Let D(x, a) = x⁴ − a⁴ − 4a³(x − a) = x⁴ + 3a⁴ − 4a³x, the Bregman divergence of x⁴. Let m be a Borel function with
|m(y)| ≤ C(1 + |y|). Then X, μ and m(Y) are in L⁴, so all products below are integrable (Hölder). Since
E[X | Y] = μ,

    E[D(X, m(Y)) | Y] − E[D(X, μ) | Y] = 3m⁴ − 4m³μ + μ⁴ = (m − μ)²(2m² + (m + μ)²) ≥ 0

(Lean `bregman_factor`, `bregman_gap`), and E D(X, μ) = E X⁴ + 3E μ⁴ − 4E[μ³X] = E X⁴ − E μ⁴. Hence

    E X⁴ − E μ⁴ ≤ E D(X, m(Y)).        (2)

This is the excess-risk identity for Bregman losses (Banerjee, Guo and Wang 2005; Dytso, Fauss and Poor 2022,
Thm. 1). So **one** estimator m whose risk R(x) := E D(x, m(x + Z)) satisfies R(x) < 6x² + 3 for every real x
proves Theorem A.

### Step 3: the estimator and its risk

Take

    m(y) = 2y³(y² − 1)/(2y⁴ + 1) = y − y(2y² + 1)/(2y⁴ + 1).

It is smooth and odd, |m(y)| ≤ |y| (Lean `abs_m_le`, in the form m² ≤ y²), and m' is bounded. Fix x and put Y = x + Z. Then
x = Y − Z, and −4x m(Y)³ = −4Y m(Y)³ + 4Z m(Y)³. Stein's identity E[Z g(x + Z)] = E[g'(x + Z)], applied to the C¹
function g = m³ (g and g' grow at most polynomially; Lean `hasDerivAt_m_cube` gives g' = 3m²m'), turns the last term
into 12 m(Y)² m'(Y). With E Y⁴ = x⁴ + 6x² + 3 and E Y² = x² + 1 this gives

    R(x) = 6x² + 3 + F(x),    F(x) := E H(x + Z),

    H(y) := 3m⁴ − 4y m³ + y⁴ + 12 m² m' − 12y² + 6 = Q(y²)/(2y⁴ + 1)⁴,

    Q(u) = −128u⁷ − 888u⁶ + 800u⁵ − 136u⁴ − 96u³ + 49u² − 12u + 6.

The closed form is Lean `H_eq` (with `hasDerivAt_m` for m'). H is continuous and bounded (y²H(y) → −8).
`code/gauss/risk_check.py` computes 6x² + 3 − R(x) from the definition of R and as −F(x), at ten values of x; they
agree to 10⁻²⁰.

It remains to show **F(x) < 0 for every real x**. This is Lemmas 1–3.

### Lemma 1 (the sign pattern of H)

There is r ∈ (0, 1) with H(y) > 0 for |y| < r and H(y) < 0 for |y| > r. (Lean `exists_root`; r = 0.736408…, the
square root of the unique positive root u₀ = 0.542296… of Q.)

*Proof.* The denominator of H is positive. On [0, 1/2], Q is positive: with u + s = 1/2,

    Q(u) = (1/2)⁷ + 239u⁷ + 3817u⁶s + 10987u⁵s² + 19933u⁴s³ + 21629u³s⁴ + 13067u²s⁵ + 4601us⁶ + 767s⁷

(equivalently, the Bernstein coefficients of Q on [0, 1/2] are 6, 36/7, 409/84, 677/140, 156/35, 86/21, 239/56,
15/8, all positive). On [1/2, ∞), Q is strictly decreasing: Q(1/2 + s) − Q(1/2 + s + d) is a polynomial in (s, d)
whose 28 coefficients are all positive, one of them being the coefficient 67/2 of d (equivalently, the derivatives
Q^{(k)}(1/2), k = 1..7, are −67/2, −431, −5208, −48624, −304320, −961920, −645120). Since Q(1/2) = 15/8 > 0 and
Q(1) = −405 < 0, Q has exactly one root u₀ in (1/2, 1), and it is positive before and negative after it. Put
r = √u₀. (Lean: `Q_pos_of_le_half`, `Q_strict_anti`, `exists_root`; sympy and an exact Sturm count in
`code/gauss/algebra.py` agree.) ∎

### Lemma 2 (F is below a multiple of F(0)) — the argument is due to Astra 6.2

For every x ≠ 0, F(x) < e^{−x²/2} cosh(xr) F(0).

*Proof.* Write φ for the standard normal density. Since φ(x − y) = φ(y) e^{xy − x²/2} and H is even,

    F(x) = ∫ H(y) φ(x − y) dy = 2 e^{−x²/2} ∫₀^∞ H(y) φ(y) cosh(xy) dy,

and the integral converges absolutely because H is bounded. By Lemma 1 and the monotonicity of cosh in |·|,

    H(y) (cosh(xy) − cosh(xr)) ≤ 0   for all real x and y,

with strict inequality when x ≠ 0 and |y| < r (Lean `cosh_comparison`, `cosh_comparison_strict`). The function
y ↦ H(y)φ(y)(cosh(xy) − cosh(xr)) is continuous, ≤ 0, and < 0 on (0, r), so its integral over (0, ∞) is negative:

    ∫₀^∞ H φ cosh(xy) dy < cosh(xr) ∫₀^∞ H φ dy = cosh(xr) F(0)/2.

Multiply by 2e^{−x²/2}. ∎

So **F(0) < 0 implies F(x) < 0 for every x.**

### Lemma 3 (F(0) < 0)

F(0) = 3(E m(Z)⁴ − 1), and E m(Z)⁴ < 0.9909. Hence F(0) < −0.027. (The value is F(0) = −0.144067489851786…,
E m(Z)⁴ = 0.951977503…)

*Proof.* **The identity.** Pointwise (Lean `H_decomp`),

    H = (3m⁴ − 3) + (12 m² m' − 4y m³) + (y⁴ − 12y² + 9).

At y = Z the middle group has mean 4E[g'(Z)] − 4E[Z g(Z)] = 0 (Stein, g = m³), and the last has mean 3 − 12 + 9 = 0.
So F(0) = E H(Z) = 3(E m(Z)⁴ − 1). (Equivalently, R(0) = E D(0, m(Z)) = 3E m(Z)⁴.)

**The bound** (proposed by Astra 6.2, including the constants 4/729, 0.14 = 7/50 and 0.58 = 29/50; our additions are
the Lean proofs of the pointwise bounds and exact enclosures of the normal constants). Split at |Z| = 1.

- *Centre.* For y² ≤ 1, m(y)² = y²(1 − y²)² · 4y⁴/(2y⁴ + 1)² ≤ (4/27)(1/2) = 2/27, because
  4/27 − u(1 − u)² = (1 − 3u)²(4 − 3u)/27 and (2u² + 1)² − 8u² = (2u² − 1)². So m(y)⁴ ≤ 4/729 there (Lean
  `m_pow_four_le_central`).
- *Tails.* For y ≠ 0, m(y) = (y − 1/y) · 2y⁴/(2y⁴ + 1), so m(y)⁴ ≤ (y − 1/y)⁴ (Lean `m_pow_four_le`). Moreover
  (y − 1/y)⁴ − m(y)⁴ ≥ 7/50 for y² ≥ 9/4 and ≥ 29/50 for y² ≥ 4 (Lean `tail_bound_three_halves`,
  `tail_bound_two`: after multiplying by y⁴(2y⁴ + 1)⁴, the difference is a polynomial in y² whose Taylor
  coefficients at 9/4, respectively 4, are all positive).
- *The Gaussian integral.* With p = φ(1) and q = 1 − Φ(1), integration by parts on [1, ∞) gives
  ∫ y⁴φ = 4p + 3q, ∫ y²φ = p + q, ∫ φ = q, ∫ y⁻²φ = p − q and ∫ y⁻⁴φ = q/3, so

      E[(Z − 1/Z)⁴ ; |Z| ≥ 1] = 56q/3 − 8p.

Together,

    E m(Z)⁴ ≤ (4/729) P(|Z| < 1) + (56q/3 − 8p) − (7/50) P(3/2 ≤ |Z| < 2) − (29/50) P(|Z| ≥ 2).

`code/gauss/f0_rational.py` evaluates the right side in exact rational arithmetic (Python standard library only). It
encloses π by Machin's formula, e^{−1/2} and ∫₀ᵗ e^{−y²/2} dy (t = 1, 3/2, 2) by alternating series with
decreasing terms, and 1/√(2π) by exact squaring. The enclosures are p ∈ [0.2419707245, 0.2419707246],
q ∈ [0.1586552539, 0.1586552540], P(|Z| < 1) ≤ 0.6826894922, P(3/2 ≤ |Z| < 2) ≥ 0.0881141386 and
P(|Z| ≥ 2) ≥ 0.0455002638 (rounded outward). With the script's exact enclosures, which are much tighter, the right
side is at most 0.990818707136 < 1, hence F(0) ≤ −0.0275. (The ten-digit enclosures above already give 0.99082.) ∎

**A second, independent certificate.** `code/gauss/f0_interval.py` bounds F(0) = ∫ Hφ from above by an upper
Darboux sum in interval arithmetic (mpmath.iv, outward rounding, 113-bit). The cells are the exact dyadic intervals
[i·2⁻¹¹, (i + 1)·2⁻¹¹] of [0, 4], built in interval arithmetic and multiplied by their exact width; the sum is
doubled by evenness. The tail |y| > 4 is dropped, which only raises the value, since H < 0 there (Lemma 1). Result:
F(0) ≤ −0.12927 < 0. For orientation (not a proof), mpmath quadrature splits F(0) into a positive part
∫_{|y|<r} Hφ = 2.145170 and a negative part −2.289238.

### Step 4: conclusion

By Lemmas 2 and 3, F(x) < 0 for every real x. By Step 3 and Fubini (the integrand of E D(X, m(Y)) is bounded by a
polynomial of degree 4 in |X| and |Z|), E D(X, m(Y)) = E R(X) = 6 E X² + 3 + E F(X). With (2) and Step 1,

    Δ_{x⁴} = −E F(X) + E[(m(Y) − μ(Y))² (2m(Y)² + (m(Y) + μ(Y))²)] ≥ −E F(X) > 0,

since F is bounded, F < 0 everywhere and the law of X is a probability measure. Undoing the scaling gives
Δ_{x⁴} > 0 for every σ > 0. ∎

**Remarks.** (i) *An alternative route gives only F ≤ 0.* The Gaussian kernel is totally positive, so F has at most
as many sign changes as H, namely 2 (variation diminishing: I. J. Schoenberg, J. Analyse Math. 1 (1951) 331–374,
[doi:10.1007/BF02790092](https://doi.org/10.1007/BF02790092); Karlin 1968, Ch. 5, Thm. 3.1). With
F(0) < 0, evenness and F(x) < 0 for large |x| (since x²F(x) → −8), this rules out F(x) > 0 but **not** a zero of F
touched from below, because sign counts ignore zeros. Lemma 2 avoids total positivity and gives strict negativity.
(ii) *The slack decays.* x²F(x) → −8, by dominated convergence (on |Z| ≤ x/2 use the bound
|x²H(x + Z)| ≤ 4 sup_y |y²H(y)|; the complement has probability ≤ 2e^{−x²/8} and |H| is bounded), so R(x) = 6x² + 3 − (8 + o(1))/x². Numerically
x²F(x) = −8.20264 at x = 20 and −8.03190 at x = 50, matching −8 − 79.5/x² − 609/x⁴ + … (`f0_interval.py`).

## 4. Proof of Corollary C

Δ_f is linear in f on functions for which all of E f(X), E f(Y), E f(μ(Y)) are finite. Translating X by a translates
Y by a and μ(Y) by a, so Δ_f(X + a) = Δ_{f(· + a)}(X); in particular Δ_{(x+a)⁴}(X) = Δ_{x⁴}(X + a) > 0 by
Theorem A (note that Δ_f itself is not translation invariant, but the class of laws with E X⁴ < ∞ is). For x²,
Δ_{x²} = σ² − E(X − μ)² = E(Y − μ)² ≥ 0 (orthogonality of X − μ to functions of Y), and affine f gives Δ_f = 0. So
(1) holds on the stated cone, under the moment hypotheses of all active terms. A quartic
f(x) = αx⁴ + βx³ + γx² + δx + ε with α > 0 is convex iff γ ≥ 3β²/(8α), and then
f(x) = α(x + β/(4α))⁴ + (γ − 3β²/(8α))x² + (affine). Cubics are never convex on ℝ. ∎

## 5. The contrasts

### 5.1 |x| under Gaussian noise

With X = ±1 equally likely and σ = 1, μ(y) = tanh y, whose sign is that of y. So
E|μ(Y)| = E[μ(Y) sgn Y] = E[X sgn Y] = 2Φ(1) − 1, while E|1 + Z| = 2φ(1) + 2Φ(1) − 1. Hence
Δ_{|x|} = 2φ(1) − 4(1 − Φ(1)). `code/gauss/f0_rational.py` encloses it in exact arithmetic:
−0.150679566688 ≤ Δ_{|x|} ≤ −0.150679566687, so it is negative.

### 5.2 x⁴ under Laplace noise

Let Z have density e^{−|z|/b}/(2b) with b = 1/√2, so E Z² = 1 and E Z⁴ = 6, and

    Δ_{x⁴} = 6 E X² + 6 + E μ(Y)⁴ − E X⁴.

**The example.** P(X = 0) = 0.86174, and P(X = a_k) = P(X = −a_k) = w_k/2, where

- a = (3.193, 4.496, 6.072, 7.648, 8.699, 10.386, 12.414, 14.876),
- w = (0.06504, 0.03435, 0.02047, 0.00801, 0.00507, 0.0035, 0.00142, 0.0004).

The weights sum to exactly 1. Here E X² = 3.64923501787 and E X⁴ = 199.09629141280012531, exactly.

**Certificate** (`code/gauss/laplace_cert.py`, the method suggested by Astra 6.2). Write D for the density of Y and
N(y) = Σ w_i x_i e^{−|y − x_i|/b}/(2b), so μ = N/D and E μ⁴ = ∫ g with g = N⁴/D³. Between consecutive atoms,
D'' = D/b² and N'' = N/b², which gives g'' = g/b² + 12 D μ² (μ')² ≥ 0. So g is convex there, and a composite
trapezoid sum over each inter-atom interval is an **upper** bound for its integral. Beyond the extreme atoms ±M, μ is
constant and D is a multiple of e^{−|y|/b}, so ∫_M^∞ g = b g(M) exactly, and likewise on the left; nothing is
truncated. The script evaluates g in interval arithmetic (mpmath.iv, outward rounding) at exact rational nodes
(1000 per unit length) and gets E μ(Y)⁴ ≤ 171.13300, hence

    Δ_{x⁴} ≤ −0.06788 < 0.

The same script certifies the 73-atom law of `code/gauss/laplace73.txt` (atoms on the grid ½ℤ in [−20, 20],
weights normalised exactly by their sum 1.0000000003): Δ_{x⁴} ≤ −1.00689. The 73-atom law came from an
exponentiated-gradient search for least favourable priors on a grid, and the 17-atom law from a Nelder–Mead search
over symmetric laws with eight atom pairs; both were then rounded, and the certificate applies to the rounded laws.

### 5.3 Open cases

Uniform and triangular noise (the same search on [−10, 10] found no counterexample); under Gaussian noise, x⁶ and
the asker's other examples with convex f'', such as x₊³ and |x|³ (no counterexample found by the search on grids up
to [−5, 40]). These are not settled here.

## 6. What is checked how

| Claim | Lean (`Gauss451543.lean`) | Paper only | Computer-assisted |
|---|---|---|---|
| Theorem A, Steps 1–2 | `bregman_factor`, `bregman_gap` (the factorization and its sign) | the reduction, conditional expectations, integrability | — |
| Theorem A, Step 3 | `hasDerivAt_m`, `hasDerivAt_m_cube`, `H_eq`, `abs_m_le` | Stein's identity, Fubini | `risk_check.py` (numerical cross-check only) |
| Lemma 1 | `Q_pos_of_le_half`, `Q_strict_anti`, `H_sign`, `exists_root` | — | `algebra.py` (sympy, exact) |
| Lemma 2 | `cosh_comparison`, `cosh_comparison_strict` (the pointwise inequality) | the integral representation of F | — |
| Lemma 3 | `H_decomp`, `m_pow_four_le_central`, `m_pow_four_le`, `tail_bound_three_halves`, `tail_bound_two` | Stein at x = 0, the Gaussian integration by parts | `f0_rational.py` (exact rational enclosures of the normal constants); independently `f0_interval.py` (interval Darboux sum) |
| Theorem B | `exp_tangent`, `exp_case` | conditional expectations, the Gaussian integrals | — |
| Corollary C | — | all | — |
| Contrast 1 (\|x\|) | — | the closed form | `f0_rational.py` (exact enclosure of the sign) |
| Contrast 2 (Laplace) | — | the convexity of g and the exact exterior integrals | `laplace_cert.py` (interval arithmetic) |

`Check.lean` pins `m`, `dm` and `H` by `rfl` and restates, with the formulas written out, every declaration in the
table except the helper lemmas of Lemmas 1 and 2 (`Q_pos_of_le_half`, `Q_sign`, `Q_strict_anti`, `H_sign`,
`exists_root`, `cosh_comparison`, `cosh_comparison_strict`). Those enter through `gauss_pointwise`, which it proves
from them (Lemma 1 together with the inequality of Lemma 2). It prints the axioms of every declaration above; each reports only `[propext, Classical.choice, Quot.sound]`. So Theorems A and B are proved on
paper, with the identities and pointwise inequalities listed in the table machine-checked, and with **one computer-assisted
step** in Theorem A, the sign of F(0) (Lemma 3), which rests on the numerical value of four normal-distribution
constants. It has two independent certificates: `f0_rational.py` encloses those constants exactly, and
`f0_interval.py` bounds ∫Hφ directly. The two contrasts are computer-assisted results of their own. `code/gauss/e2e_random.py` is a further numerical corroboration (3000 random discrete laws of X and
random σ, exact posterior on a fine grid); it is not part of any proof.

## 7. Heuristics (not part of any proof)

- *Minimax reading.* Theorem A says that the Bayes risk under the loss D is below ∫(6x² + 3) dπ for every prior π
  with a finite fourth moment, and Step 2 proves this from one estimator with pointwise risk below 6x² + 3. We
  found m by optimising over rational estimators y − yP(y²)/Q(y²) and rounding. Whether a converse holds (that (1)
  for all X forces such an estimator to exist) would need a minimax theorem that we have not checked applies here.
- *Asymptotics.* For m(y) = y − 1/y + β/y³ + …, the slack 6x² + 3 − R(x) behaves like (20 + 24β)/x². Ours has
  β = −1/2 and slack ~ 8/x². This suggests that admissible estimators need the leading behaviour y − 1/y.
- *The constants 6 and 3.* Exponentiated-gradient searches for least favourable priors give min Δ_{x⁴} = 2.59 on
  [−10, 10] and 2.37 on [−20, 20] (σ = 1), decreasing slowly; the near-least-favourable priors have heavy,
  roughly log-uniform tails. A formal small-noise expansion Δ ≈ 6σ⁴ J(log X) (J the Fisher information, X > 0)
  suggests inf_X Δ/σ⁴ = 0, that is, that the bound of Theorem A cannot be improved by a constant multiple of σ⁴.
  We have not proved this.

## 8. Literature and novelty

In decision-theoretic terms, Theorem A bounds the Bayes risk for estimating X from X + σZ under the Bregman loss of
x⁴ by the forward Jensen slack E Y⁴ − E X⁴ = 6σ² E X² + 3σ⁴, for every prior with a finite fourth moment. (The
naive estimator Y has the larger risk 6σ²x² + 9σ⁴ under the loss D(x, ·), so a better estimator is needed.) Theorem B is
a statement of the same kind (indeed stronger than the forward-slack bound, since 1 − e^{−s} < e^{s} − 1) for the
Bregman loss of e^{cx}, which is e^{ca}L(x − a) with the LINEX loss L(v) = e^{cv} − cv − 1.

**Searches** (27 November 2026: arXiv API, Zenodo, GitHub code and repository search, proofatlas.ai, web search;
the MathOverflow thread could not be rechecked that day because of rate limiting, and had no answer other than ours
when last checked). We found no statement of Theorems A or B, Corollary C or the two contrasts. **As far as we have
searched, they are new.** Theorem B has a short proof and may be folklore. The estimator Y − cσ² is a shift
estimator, like the Bayes and equivariant estimators under LINEX loss in A. Zellner, JASA 81 (1986) 446–451,
[doi:10.1080/01621459.1986.10478289](https://doi.org/10.1080/01621459.1986.10478289), which we have not read.

**Known ingredients.** The Bregman excess-risk identity is from A. Banerjee, X. Guo and H. Wang, IEEE Trans.
Inform. Theory 51(7) (2005) 2664–2669, [doi:10.1109/TIT.2005.850145](https://doi.org/10.1109/TIT.2005.850145) (see
also A. Dytso, M. Fauss and H. V. Poor, IEEE Trans. Inform. Theory 68(3) (2022) 1985–2000,
[doi:10.1109/TIT.2021.3130381](https://doi.org/10.1109/TIT.2021.3130381), Thm. 1). The risk of m is computed with
Stein's identity (C. Stein, Ann. Statist. 9(6) (1981) 1135–1151,
[doi:10.1214/aos/1176345632](https://doi.org/10.1214/aos/1176345632)). Signing a risk through the Gaussian kernel
is classical (S. Karlin, *Total Positivity*, 1968; L. D. Brown, I. M. Johnstone and K. B. MacGibbon, JASA 76 (1981)
824–832, [doi:10.1080/01621459.1981.10477730](https://doi.org/10.1080/01621459.1981.10477730)); Lemma 2 is a direct
version of it. We have not read the last three references in full.

**Closest recent work.** S. Li and I. Zadik, "Functional inequalities from the fundamental limits of Bayesian
estimation", [arXiv:2611.05831](https://arxiv.org/abs/2611.05831) (2026), also study Bayes risks under Bregman
loss in the Gaussian channel, building on B. Klartag and O. Ordentlich (IEEE Trans. Inform. Theory 71 (2025) 3317–3333,
[doi:10.1109/TIT.2025.3548961](https://doi.org/10.1109/TIT.2025.3548961)). They prove **lower** bounds for
log-concave priors and for generators Φ with 1/Φ'' concave, which excludes x⁴ and e^{cx} on ℝ. Theorem A is an
upper bound for every prior with a finite fourth moment, so, on our reading of their statements, their bounds do
not imply Theorems A or B. Identities for the conditional mean
in Gaussian noise (A. Dytso, H. V. Poor and S. Shamai, IEEE Trans. Inform. Theory 69(3) (2023) 1883–1898,
[doi:10.1109/TIT.2022.3216012](https://doi.org/10.1109/TIT.2022.3216012)) and bounds on the error moments
(D. Guo, Y. Wu, S. Shamai and S. Verdú, IEEE Trans. Inform. Theory 57(4) (2011) 2371–2385,
[doi:10.1109/TIT.2011.2111010](https://doi.org/10.1109/TIT.2011.2111010)) do not compare E φ(μ) with E φ(X).

## 9. Credits and reviews

The results, the estimator m, the Lean file and the numerics were produced by Claude Code agents directed by the
owner. Fable refereed the first draft and caught a wrong numerical value of x²F(x), and later re-checked the fixed proof
(`reviews/gauss-fable-recheck.md`; it did not receive `laplace73.txt`). Astra 6.2 and Gemini 4 Neon then
reviewed the draft separately. Both found Theorems A and B and Corollary C correct, and both found the same bug in
the first interval-arithmetic script (its cell endpoints were rounded points, so the cells and their stated width
did not match). Astra 6.2 also found that the sign-count argument gives F ≤ 0, not F < 0, and that the stated sizes
of the positive and negative parts of F(0) were wrong. It proposed the analytic proof of F(0) < 0 (Lemma 3, with its constants 4/729, 7/50 and 29/50), the
direct comparison of Lemma 2 and the convexity certificate for the Laplace example. Gemini 4 Neon supplied the
sharpness of Theorem B. Both proposed the closed-form exterior integrals for Laplace noise. The positive-coefficient
Lean certificates of the bounds and the exact enclosures are ours. The pre-publication reviews of this version
(`reviews/prepub-v1.1-*.md`) are answered in `REVIEW-RESPONSES.md`. We checked each suggestion before
adopting it; see `REVIEW-RESPONSES.md` (part v1.1) and `reviews/gauss-*.md`. The authorship and AI disclosure of
`NOTE.md` §8 apply.
