# Only quadratics compare the two Jensen slacks: an answer to MathOverflow 451543

Ming-Chih Kao (Stanford University), 27 November 2026. Lean 4 / Mathlib files: `MO451543.lean` (proof) and
`Check.lean` (restatement and axiom report). Section 5 lists exactly what is machine-checked. Version 1.1 adds a
follow-up for Gaussian noise in `NOTE-gaussian.md`, with its own Lean file `Gauss451543.lean`.

## 1. The question

MathOverflow [451543](https://mathoverflow.net/questions/451543), "Comparing the slackness of Jensen's inequality
for some coupled random variables", was asked by Guy Blanc on 27 July 2023 (CC BY-SA 4.0). It had no answers or
comments as of 27 November 2026. In the asker's words:

> Let f : ℝ → ℝ be convex and X, Y be random variables with a coupling such that E[Y | X = x] = x. [...] We define
> the conditional expectation μ(y) := E[X | Y = y]. [...] My question is, what conditions on f suffice to guarantee
> that
>
>     E[f(X) − f(μ(Y))] ≤ E[f(Y) − f(X)]?        (1)
>
> My hunch is that when f is convex and the second derivative f'' is convex, (1).

The asker shows that (1) holds for f(x) = x². The asker also shows that it fails for f(x) = |x|, with X Rademacher
and Y = X + Z for an independent Rademacher Z. Throughout, LHS and RHS are the two sides of (1), and

    Δ_f := RHS − LHS = E f(Y) + E f(μ(Y)) − 2 E f(X).

By Jensen's inequality both sides of (1) are nonnegative. The question is whether the forward slack (RHS) always
dominates the backward slack (LHS).

## 2. Answer

**The hunch is false.** For convex f, (1) holds for every finitely supported coupling only if f is quadratic. This
is already true for couplings with independent additive noise, the class of the asker's own |x| example. Conversely,
every convex quadratic satisfies (1) for every square-integrable coupling with E[Y | X] = X, by the asker's own
argument. Without
square integrability, (1) can read ∞ − ∞ ≤ ∞ − ∞.

**Theorem 1.** Let f : ℝ → ℝ be convex. Then (1) holds for every finitely supported coupling (X, Y) with
E[Y | X] = X if and only if f(t) = α t² + β t + γ for some real α ≥ 0, β, γ.

**Theorem 2.** The same holds when the couplings are restricted to Y = X + Z, where X and Z are independent and
finitely supported and E Z = 0.

Remark 6.1 shows that the convexity hypothesis can be dropped from both theorems.

### 2.1 Explicit counterexamples for f(x) = x⁴

Here f is convex and f''(x) = 12x² is convex, so f is in the asker's class. Each example below is checked in exact
rational arithmetic by `code/examples.py`; the output is in `code/examples.out`.

**(a) General coupling, three atoms.** Let P(X = 0, Y = −1/2) = 1/3, P(X = 0, Y = 1) = 1/6 and
P(X = 1, Y = 1) = 1/2.

- E[Y | X = 0] = 2(−1/6 + 1/6) = 0 and E[Y | X = 1] = 1, so E[Y | X] = X.
- μ(−1/2) = 0, and μ(1) = (1/2)/(2/3) = 3/4.
- E X⁴ = 1/2, E Y⁴ = (1/3)(1/16) + 2/3 = 11/16 and E μ(Y)⁴ = (2/3)(3/4)⁴ = 27/128.
- So LHS = 1/2 − 27/128 = 37/128 and RHS = 11/16 − 1/2 = 24/128. Thus LHS > RHS.

This is the case a = 0, b = 1, ε = 1/3 of family C in Section 3. In Lean it is `not_comparison_pow_four`.

**(b) Independent noise, asymmetric.** Let P(X = 0) = 9/10 and P(X = 1) = 1/10. Let Z be independent of X, with
Z = −1/100 with probability 99/100 and Z = 99/100 with probability 1/100, so E Z = 0. Put Y = X + Z.

- Y takes the values −1/100, 99/100 and 199/100 with probabilities 891/1000, 108/1000 and 1/1000.
- The middle atom receives mass 9/1000 from X = 0 and 99/1000 from X = 1. So μ takes the values 0, 99/108 = 11/12
  and 1 on the three atoms.
- LHS = 4367/192000 ≈ 0.022745 and RHS = 1942677/10⁸ ≈ 0.019427. Thus LHS > RHS.

**(c) Independent noise, symmetric.** Let X and Z be independent, both on {−1, 0, 1}, with P(X = ±1) = 1/20 each
and P(Z = ±1) = 1/100 each. Then P(Y = ±1) = 58/1000 each, μ(±1) = ±49/58 and μ(±2) = ±1. LHS =
3893243/97556000 ≈ 0.039908 and RHS = 4/125 = 0.032. Thus LHS > RHS.

In Lean, `not_indepComparison_pow_four` (in `Check.lean`) states that x⁴ fails (1) for some independent-noise
coupling. It is derived from Theorem 2, so it does not exhibit (b) or (c) themselves.

## 3. Proofs

### 3.1 Sufficiency (the asker's argument)

Let f(t) = α t² + β t + γ and let X, Y be square integrable. Then E Y = E X = E μ(Y), so the affine part cancels.
From E[Y | X] = X we get E[XY] = E X². From μ(Y) = E[X | Y] we get E[Y μ(Y)] = E[XY] = E X². Hence

    Δ_f = α (E Y² + E μ(Y)² − 2 E X²) = α E (Y − μ(Y))² ≥ 0   when α ≥ 0.

### 3.2 Why only quadratics can work (motivation, not used in the proofs)

Let f be differentiable and write D_f(u, v) = f(u) − f(v) − f'(v)(u − v) for its Bregman divergence. Since
E[Y − X | X] = 0 and E[X − μ(Y) | Y] = 0, we have RHS = E D_f(Y, X) and LHS = E D_f(X, μ(Y)). The Pythagorean
identity for conditional expectation, E D_f(X, Y) = E D_f(X, μ(Y)) + E D_f(μ(Y), Y) (Banerjee, Guo and Wang 2005),
then gives

    Δ_f = E D_f(μ(Y), Y) + E[D_f(Y, X) − D_f(X, Y)].

The last integrand equals 2T(X, Y), where

    T(a, b) := f(b) − f(a) − ((b − a)/2)(f'(a) + f'(b))

is the trapezoid defect. The first term is nonnegative, so (1) can fail only if the asymmetry term is negative
and the first term does not offset it. The couplings below make the first term small to first order in ε. For
family C and f of class C¹ it is o(ε). For the independent family at fixed q ∈ (0, 1) and f of class C¹,
E D_f(μ(Y), Y) = qε D_f(b, 2b − a) + o(ε) as ε → 0, so its ε-derivative at 0 is q D_f(b, 2b − a), which vanishes
as q → 0 (taken after ε → 0, as in Section 3.3). What remains forces T ≡ 0, and in one dimension T ≡ 0 says
exactly that D_f is symmetric. The proofs below compute Δ directly and do not use this identity.

### 3.3 Step 1: the trapezoid identity for differentiable f

Fix a ≠ b, put h = b − a, and let 0 < ε < 1.

**Family C(a, b, ε), for Theorem 1.**

| (X, Y) | probability |
|---|---|
| (a, a − εh/(1 − ε)) | (1 − ε)/2 |
| (a, b) | ε/2 |
| (b, b) | 1/2 |

- On {X = a}: (1 − ε)(a − εh/(1 − ε)) + εb = a(1 − ε) − εh + εb = a, so E[Y | X] = X.
- The two Y-atoms are distinct, since their difference is −h/(1 − ε).
- μ = a on the first Y-atom. On Y = b, μ = (εa + b)/(1 + ε) = b − εh/(1 + ε).
- E f(X) = (f(a) + f(b))/2. Collecting terms,

      Δ(ε) = ((1 − ε)/2)[f(a − εh/(1 − ε)) − f(a)] − ε f(a) + ε f(b) + ((1 + ε)/2)[f(b − εh/(1 + ε)) − f(b)].

- Δ(0) = 0, and differentiating at ε = 0 (only differentiability of f at a and b is needed) gives
  Δ'(0) = T(a, b).

If (1) holds for every finite coupling, then Δ(ε) ≥ 0 on (0, 1), so T(a, b) = Δ'(0) ≥ 0. In Lean: `fam_phi`,
`phi_hasDerivAt`, `trap_nonneg`.

**Independent family, for Theorem 2.** Let 0 < q < 1. Let X = a with probability 1 − q and X = b with
probability q. Let Z be independent of X, with Z = −εh with probability 1 − ε and Z = (1 − ε)h with probability ε,
so E Z = 0. Put Y = X + Z.

- Y has three atoms: a − εh (mass (1 − q)(1 − ε)), b − εh (mass W := (1 − q)ε + q(1 − ε)) and 2b − a − εh
  (mass qε). They are distinct, because consecutive atoms differ by h.
- The middle atom collects (X, Z) = (a, (1 − ε)h) and (b, −εh). So μ takes the values a, b − (1 − q)εh/W and b
  on the three atoms.
- At ε = 0 the middle mass is W = q > 0, so μ on the middle atom is differentiable in ε there. Differentiating gives

      Δ'(0) = (1 − q) · 2T(a, b) + q [f(2b − a) − f(b) − h f'(b)].

If (1) holds for every independent-noise coupling, then Δ'(0) ≥ 0 for every q ∈ (0, 1). The bracket does not depend
on q, so letting q → 0+ gives T(a, b) ≥ 0. The order matters: differentiate in ε at fixed q > 0, then let q → 0.
In Lean: `ifam_psi`, `psi_hasDerivAt`, `itrap_nonneg`.

**Both cases.** Exchanging a and b gives T(b, a) = −T(a, b) ≥ 0. Hence

    (T)   f(d) − f(c) = ((d − c)/2)(f'(c) + f'(d))   for all real c, d.

`code/three_atom_family.py` and `code/indep_family.py` check both derivative formulas numerically for f = x⁴.

### 3.4 Step 2: (T) forces a quadratic

Take any c, d, e. Add (T) for (c, d) and for (d, e), and subtract (T) for (c, e). This gives
(e − c) f'(d) = (e − d) f'(c) + (d − c) f'(e). With c = 0 and e = 1 it says f'(t) = (1 − t) f'(0) + t f'(1) for
every t, so f' is affine. Then (T) with c = 0 gives

    f(t) = f(0) + t f'(0) + t² (f'(1) − f'(0))/2.

In Lean: `trap_eq` and `quadratic_of_comparison`, and the `hquad` step in `indepComparison_iff_of_continuous`.

### 3.5 Step 3: α ≥ 0

For quadratic f, Δ_f = α E(Y − μ(Y))² by Section 3.1. So α ≥ 0 follows from any coupling in the class with
Y ≠ μ(Y) with positive probability. Coupling (a) of Section 2.1 has E(Y − μ(Y))² = 1/8. In the independent class,
X ≡ 0 and Z = ±1 with probability 1/2 each give E(Y − μ(Y))² = 1. In Lean: `alpha_nonneg` and `alpha_nonneg_indep`.

### 3.6 Step 4: from differentiable to continuous f, by averaging

Each class of couplings is invariant under the shift (X, Y) ↦ (X + s, Y + s), and μ shifts with it. For a finite
coupling, a Y-fibre of total weight zero contributes nothing to (1), so it causes no difficulty. In Lean:
`mu_shift`, `mart_shift`.

Δ_f is linear in f, and the μ-values do not depend on f. So for continuous f satisfying (1), each average

    F_δ(t) := (1/δ) ∫₀^δ f(t + s) ds = (G(t + δ) − G(t))/δ,   G(u) := ∫₀^u f,   δ > 0,

also satisfies (1). Indeed, for any coupling (X, Y) in the class, Δ_{F_δ}(X, Y) = (1/δ) ∫₀^δ Δ_f(X + s, Y + s) ds,
and each integrand is ≥ 0 because the shifted coupling is again in the class. In Lean: `avg_le`,
`comparison_avg`.

Each F_δ is differentiable, since G' = f by the fundamental theorem of calculus. By Steps 1–2, F_δ is quadratic.
A quadratic is determined by its values at −1, 0 and 1:

    F_δ(t) = F_δ(0) + t (F_δ(1) − F_δ(−1))/2 + t² (F_δ(1) − 2F_δ(0) + F_δ(−1))/2.

As δ → 0+, F_δ(t) → f(t) for every t, since F_δ(t) is a difference quotient of G at t. Passing to the limit, f
satisfies the same identity, so f is quadratic. Step 3 gives α ≥ 0. A convex f : ℝ → ℝ is continuous, which
completes the proofs of Theorems 1 and 2. In Lean: `comparison_iff_of_continuous`, `comparison_iff_of_convex`,
`indepComparison_iff_of_continuous` and `indepComparison_iff_of_convex`. ∎

## 4. Scope

- **Finite versus general couplings.** Theorems 1 and 2 are about finitely supported couplings, the setting of the
  asker's examples. The "only if" direction carries over to any larger class of couplings, because a finite
  counterexample is a counterexample. The "if" direction holds for every square-integrable coupling with E[Y | X] = X
  (Section 3.1).
  Without square integrability, (1) can read ∞ − ∞ ≤ ∞ − ∞.
- **What is not addressed here.** Smaller classes of couplings, for example independent noise with a prescribed
  noise law, are not studied in this note. Theorem 2 covers all finitely supported noise laws together. For
  Gaussian noise, see `NOTE-gaussian.md` (version 1.1): there (1) holds for x⁴ and for every e^{cx}, but not for
  |x|, and x⁴ fails again under Laplace noise.

## 5. What the Lean files prove

Lean v4.36.0 and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` (README §2). `MO451543.lean` has 838 lines.
Neither file contains `sorry`, `admit`, `axiom` or `native_decide`. For every main theorem, `#print axioms` reports
only `[propext, Classical.choice, Quot.sound]` (`BUILD-LOG.txt`).

**Objects** (namespace `MO451543`, for any finite index type `ι`):

- A finite coupling is a triple (x, y, w) of functions ι → ℝ. The atoms are (x i, y i) and the weights are w i.
  Atoms may repeat.
- `IsLaw w`: w i ≥ 0 for all i, and ∑ w = 1.
- `IsMart x y w`: for every real x₀, the sum of w i · y i over {i : x i = x₀} equals x₀ times the sum of w i over
  the same set. This is E[Y | X] = X on every X-fibre.
- `mu x y w y₀`: the sum of w i · x i over {i : y i = y₀}, divided by the sum of w i over the same set. This is
  E[X | Y = y₀].
- `lhs f x y w = ∑ w i (f(x i) − f(mu(y i)))` and `rhs f x y w = ∑ w i (f(y i) − f(x i))`.
- `Comparison f`: lhs ≤ rhs for every n and every coupling on `Fin n` with `IsLaw w` and `IsMart x y w`.
- `IndepComparison f`: lhs ≤ rhs for every product coupling on `Fin n × Fin m`. The atoms are (a i, a i + z j), the
  weights are p i · r j, p and r are probability vectors, and ∑ r j z j = 0. `IsMart` holds automatically here
  (`prod_mart`), so it is not assumed.

**Theorems.**

- `pow_four_in_class`: x⁴ is convex, its second derivative is 12x², and 12x² is convex.
- `not_comparison_pow_four`: ¬ Comparison (x ↦ x⁴), with coupling (a) of Section 2.1 as witness.
- `comparison_iff` (differentiable f), `comparison_iff_of_continuous` and `comparison_iff_of_convex`:
  Comparison f ↔ ∃ α β γ, 0 ≤ α ∧ ∀ t, f t = α t² + β t + γ. The last one is Theorem 1.
- `indepComparison_iff_of_continuous` and `indepComparison_iff_of_convex`: the same for IndepComparison f. The
  last one is Theorem 2.
- In `Check.lean`: `pow_four_not_quadratic`, and `not_indepComparison_pow_four`: ¬ IndepComparison (x ↦ x⁴).

**The independent check.** `Check.lean` restates Theorems 1 and 2 with `Comparison`, `IndepComparison`, `IsLaw`,
`IsMart`, `lhs` and `rhs` written out as explicit finite sums. It keeps the name `mu` in those statements and pins
`mu` separately by `rfl` on both `Fin n` and `Fin n × Fin m`, and pins `IsLaw`, `IsMart`, `Comparison`
and `IndepComparison` by `Iff.rfl`. It also restates the differentiable and continuous versions.

**Junk values.** On a Y-fibre of total weight 0, `mu` evaluates to 0/0 = 0 in Lean. This is harmless: every atom
in such a fibre has weight 0, so its term in `lhs` vanishes. A weight-0 atom in a fibre of positive weight adds 0
to the numerator and to the denominator of `mu`. `IsLaw` rules out n = 0, since the empty sum is 0, not 1. The
hypotheses are satisfiable, so `Comparison` and `IndepComparison` are not vacuous.

**Not formalized:** the "if" direction for general square-integrable couplings (Section 3.1, a one-line argument
in the question itself), the motivation in Section 3.2, and the remarks in Section 6.

## 6. Remarks (paper only)

**6.1. No regularity hypothesis is needed.** Both theorems hold for every function f : ℝ → ℝ. Given u, v and
λ ∈ [0, 1], put x₀ = (1 − λ)u + λv, X ≡ x₀, and Z = u − x₀ with probability 1 − λ, Z = v − x₀ with probability λ.
Then E Z = 0, so this is an independent-noise coupling, hence also a coupling with E[Y | X] = X. Since X is
constant, μ(Y) = x₀ on every Y-atom of positive mass, so LHS = 0, and (1) reads
(1 − λ) f(u) + λ f(v) − f(x₀) ≥ 0. So (1), even within the independent class, forces f to be convex, and the
theorems apply. (The midpoint case λ = 1/2 was noted in the Gemini 4 Neon brainstorm; the reviews by Astra 6.2 and
Gemini 4 Neon pointed out the general case.) The Lean theorems keep a convexity, continuity or differentiability
hypothesis.

**6.2. Comparison with convexity of the Jensen gap.** Write J_f(W) := E f(W) − f(E W). Since E Y = E X = E μ(Y),
(1) is equivalent to

    2 J_f(X) ≤ J_f(Y) + J_f(μ(Y))   along the convex-order chain μ(Y) ≤cx X ≤cx Y.

Hu and Wang (2026, Prop. 1) prove, for measurable f, that the functional W ↦ J_f(W) is convex (or quasi-convex)
if and only if J_f is a nonnegative multiple of the variance. They characterise convexity of a functional, that is,
J_f(λW₁ + (1 − λ)W₂) ≤ λ J_f(W₁) + (1 − λ) J_f(W₂) for linear combinations of random variables. We characterise a
comparison along a martingale chain, in which X is not (Y + μ(Y))/2 in general. Neither theorem implies the other.
On ℝ both select the convex quadratics, so the two conditions on f coincide there, but only by way of the two
characterisations. On a half-line they differ. For f(x) = x log x on (0, ∞), J_f is the entropy functional, which
is convex there (Chafaï 2004). But family C(2, 1, 1/10), whose atoms and μ-values lie in [1, 19/9], gives
20 Δ_f = 12 log(12/11) + 19 log(19/9) − 22 log 2 = log(19¹⁹ 12¹² / (9¹⁹ 11¹² 2²²)) < 0, so Δ_f ≈ −4.0 × 10⁻⁴
(`code/examples.py` checks the sign by an integer comparison). So on (0, ∞) convexity of J_f does not imply (1).

More generally, family C is local: its atoms and μ-values lie within O(ε) of a and b. So Steps 1–2 (with any two points of I in place of 0 and 1) show that a differentiable f satisfying (1) for all
finite couplings supported in an open interval I is quadratic on I.

## 7. Credits, literature and novelty

**Searches** (27 November 2026). We looked for competing answers to the question: the MathOverflow thread (no
answers, comments or linked posts), Math.SE, Zenodo, GitHub code search and the arXiv API. We also searched OpenAlex
for the inequality itself. None of these turned up the counterexample or Theorems 1–2. So, **as far as we have
searched, the counterexample and Theorems 1 and 2 are new.** The argument is short and uses known ingredients:

- **Bregman identity.** The Pythagorean identity in Section 3.2 is from A. Banerjee, X. Guo and H. Wang, "On the
  optimality of conditional expectation as a Bregman predictor", IEEE Trans. Inform. Theory 51(7) (2005)
  2664–2669, [doi:10.1109/TIT.2005.850145](https://doi.org/10.1109/TIT.2005.850145). They characterise Bregman
  losses by an optimality property of conditional expectation. We characterise the generator f by (1). The two results
  concern different objects, and the proofs here do not use their identity.
- **Symmetric Bregman divergence ⇒ quadratic generator.** This is folklore. F. Nielsen and R. Nock state it as
  known in "Sided and symmetrized Bregman centroids", IEEE Trans. Inform. Theory 55(6) (2009) 2882–2904,
  [doi:10.1109/TIT.2009.2018176](https://doi.org/10.1109/TIT.2009.2018176). In one dimension it is the trapezoid
  identity (T).
- **The functional equation (T).** Mean-value functional equations whose solutions are quadratics are classical.
  As background, see S. Haruki, "A property of quadratic polynomials", Amer. Math. Monthly 86(7) (1979) 577–579,
  [doi:10.1080/00029890.1979.11994859](https://doi.org/10.1080/00029890.1979.11994859); J. Aczél, "A mean value
  property of the derivative of quadratic polynomials — without mean values and derivatives", Math. Mag. 58(1)
  (1985) 42–45, [doi:10.1080/0025570X.1985.11977147](https://doi.org/10.1080/0025570X.1985.11977147); and
  P. K. Sahoo and T. Riedel, *Mean Value Theorems and Functional Equations*, World Scientific (1998), ch. 2,
  [doi:10.1142/9789812816047_0002](https://doi.org/10.1142/9789812816047_0002). We have not read these three in
  full, and we do not claim that (T) itself is solved there. Step 2 proves what we need in three lines.
- **Closest result.** L. Hu and R. Wang, "Jensen gaps and the decomposition principle",
  [arXiv:2610.33786](https://arxiv.org/abs/2610.33786) (2026), Prop. 1 and Thm. 6, and the background in
  D. Chafaï, "Entropies, convexity, and functional inequalities", J. Math. Kyoto Univ. 44(2) (2004) 325–363,
  [doi:10.1215/kjm/1250283556](https://doi.org/10.1215/kjm/1250283556). See Remark 6.2. Hu and Wang characterise
  the variance among Jensen gaps by convexity of the functional W ↦ J_f(W), a different property from (1). Neither
  theorem implies the other; on ℝ both select the convex quadratics, and on (0, ∞) the two properties differ.
- **The question.** The quadratic case (Section 3.1) and the |x| counterexample are the asker's.

**How the results were found.** Claude Code agents directed by the owner found the three-atom counterexample, family
C and Theorem 1, and wrote the Lean proofs. In separate brainstorms, Gemini 4 Neon and Fable each found an
independent-noise family that violates (1) for x⁴ and gives Theorem 2. The (q, ε) family of Section 3.3 and
examples (b) and (c) are from the Gemini brainstorm. Fable gave a similar family, with exact instance
P(X = 1) = 1/20, Z ∈ {−1/80, 79/80}, also checked in `code/examples.py`.

**Reviews.** Fable wrote a referee report on the proof. Astra 6.2 and Gemini 4 Neon reviewed the proof and the Lean
statements separately, and later, again separately, reviewed this package before publication. All found the
counterexamples and both theorems correct. The pre-publication reviews returned PUBLISH AFTER FIXES, and the fixes
are listed in `REVIEW-RESPONSES.md`. Their reports and our responses are in `reviews/` and `REVIEW-RESPONSES.md`.

## 8. Authorship and AI disclosure

Ming-Chih Kao (Stanford University, GitHub @koolkao). The proofs, the Lean code and this text were written by
Claude Code agents (Anthropic) directed by the owner, with brainstorms and reviews by the models named in Section 7.
The owner directed the work and is responsible for it. The question quoted in Section 1 is by Guy Blanc on
MathOverflow and is licensed CC BY-SA 4.0.
