# First draft of the Gaussian follow-up (superseded by NOTE-gaussian.md)

This is the draft that the reviews `gauss-*.md` saw, kept so that their citations can be followed. It contains the errors they found (see REVIEW-RESPONSES.md, part v1.1). Do not cite it; cite NOTE-gaussian.md. Only two internal path names were replaced by `NOTE.md`; it is otherwise unedited, and the file names it mentions (`rigor.py`, `lap17.py`, ...) are those of the draft workspace.

---

# MO 451543 under Gaussian noise: x^4 and e^{cx} satisfy the slack comparison

27 Nov 2026. A follow-up to the main note (NOTE.md), which shows that (1) fails for
every non-quadratic convex f, even within independent additive noise (with two-point or three-point noise).
Here the noise is Gaussian.

## Setting

X is a real random variable, Z ~ N(0, 1) is independent of X, sigma > 0, Y = X + sigma Z, and
mu(Y) = E[X | Y]. Then E[Y | X] = X. The comparison asked in MO 451543 is

    (1)   E[f(X) - f(mu(Y))]  <=  E[f(Y) - f(X)].

Write Delta_f := E f(Y) + E f(mu(Y)) - 2 E f(X) = RHS - LHS.

## Results

**Theorem A (quartic).** If E X^4 < infinity, then for f(x) = x^4

    E X^4 - E mu(Y)^4  <  6 sigma^2 E X^2 + 3 sigma^4,

which is (1) with strict inequality (Delta_{x^4} > 0).

**Theorem B (exponential).** If E|X| < infinity and E e^{cX} < infinity, then

    E e^{c mu(Y)}  >=  e^{-c^2 sigma^2 / 2} E e^{cX},

so (1) holds for f(x) = e^{cx}, strictly when c != 0.

**Corollary C.** (1) is linear in f and invariant under X -> X + a. So under Gaussian noise of any variance,
(1) holds for every f in the convex cone spanned by the convex quadratics, (x - a)^4 and e^{cx} (a, c real).
This includes cosh(cx) and every convex quartic polynomial. Here "cone" means finite nonnegative combinations.
The moment hypotheses are EX^2 < infinity for the quadratics, EX^4 < infinity for the quartics, and
E e^{cX} < infinity with E|X| < infinity for the exponentials. For f = x^4 + b x^3 + c x^2 + ..., convexity means
c >= 3b^2/8, and f = (x + b/4)^4 + (c - 3b^2/8) x^2 + (affine).

**Contrast.** Gaussian noise does not save all convex f. For f = |x|, X = +-1 with probability 1/2 each and
sigma = 1:

    Delta_{|x|} = 2 phi(1) - 4 (1 - Phi(1)) = -0.150679...,

using E|1 + Z| = 2 phi(1) + 2 Phi(1) - 1 and E|tanh(Y)| = E[X sgn Y] = 2 Phi(1) - 1. (mpmath, 30 digits,
agrees.)

## Proof of Theorem B

Put s = c^2 sigma^2 / 2 and a = cY - c^2 sigma^2, which is Y-measurable. For real u and b,
e^u >= e^b (1 + u - b). Apply this with u = c mu and b = a, and condition on Y. The variable
W = 1 + cX - a = 1 + c^2 sigma^2 - c sigma Z is integrable, and e^a W = e^{cX} e^{c sigma Z - c^2 sigma^2}
(1 + c^2 sigma^2 - c sigma Z) is integrable. Hence

    E e^{c mu} >= E[e^a (1 + c mu - a)] = E[e^a W]
               = E e^{cX} * e^{-c^2 sigma^2} E[e^{c sigma Z}(1 + c^2 sigma^2 - c sigma Z)]
               = E e^{cX} * e^{-c^2 sigma^2} * e^{s} (1 + c^2 sigma^2 - c^2 sigma^2) = e^{-s} E e^{cX}.

This uses E[e^{tZ}] = e^{t^2/2} and E[Z e^{tZ}] = t e^{t^2/2}. Also E e^{cY} = e^{s} E e^{cX}. So

    Delta_{e^{cx}} = (e^{s} - 2) E e^{cX} + E e^{c mu} >= (e^{s} + e^{-s} - 2) E e^{cX} >= 0,

with strict inequality for s > 0. QED. (Lean: `exp_case`. The estimator Y - c sigma^2 is the best shift.)

## Proof of Theorem A

By scaling (X, Y, mu, sigma) -> (X, Y, mu, sigma)/sigma, take sigma = 1.

**Step 1 (rewrite).** By independence, E Y^4 = E X^4 + 6 E X^2 + 3. So

    Delta = 6 E X^2 + 3 - (E X^4 - E mu^4).

**Step 2 (Bayes risk).** Let D(x, a) = x^4 + 3a^4 - 4a^3 x. This is the Bregman divergence of x^4:
D(x, a) = x^4 - a^4 - 4a^3(x - a). Let m be any Borel function with |m(y)| <= C(1 + |y|). Since
E[X | Y] = mu and all the products are integrable (Hölder, X and mu are in L^4),

    E[D(X, m(Y)) | Y] - E[D(X, mu) | Y] = 3m^4 - 4m^3 mu + mu^4 = (m - mu)^2 (2m^2 + (m + mu)^2)   (Lean: `bregman_gap`)

and E D(X, mu) = E X^4 + 3E mu^4 - 4 E[mu^3 X] = E X^4 - E mu^4. Therefore

    (2)   E X^4 - E mu^4 = E D(X, m(Y)) - E[(m - mu)^2 (2m^2 + (m + mu)^2)].

**Step 3 (the estimator and its risk).** Take

    m(y) = 2y^3 (y^2 - 1)/(2y^4 + 1) = y - y(2y^2 + 1)/(2y^4 + 1).

It is smooth and odd, and |m(y)| <= |y| + 2. For fixed x, put R(x) := E D(x, m(x + Z)). Write x = Y - Z with
Y = x + Z. Stein's identity E[Z g(Y)] = E[g'(Y)], applied to g = m^3 (C^1 with polynomially bounded g and g'),
together with E Y^4 = x^4 + 6x^2 + 3 and E Y^2 = x^2 + 1, gives

    R(x) = 6x^2 + 3 + F(x),    F(x) := E H(x + Z),

    H(y) := 3m^4 - 4y m^3 + y^4 + 12 m^2 m' - 12 y^2 + 6 = Q(y^2)/(2y^4 + 1)^4,

    Q(u) = -128u^7 - 888u^6 + 800u^5 - 136u^4 - 96u^3 + 49u^2 - 12u + 6.

The closed form of H is checked in Lean (`hasDerivAt_m`, `H_eq`) and by sympy.

**Step 4 (F <= 0).**

(i) *Sign pattern of H.* Q > 0 on [0, 1/2]. With v = 2u in [0, 1], the Bernstein coefficients of Q on [0, 1/2]
are 6, 36/7, 409/84, 677/140, 156/35, 86/21, 239/56, 15/8, all positive. Equivalently (the form used in Lean),
for u + s = 1/2:
Q(u) = (1/2)^7 + 239u^7 + 3817u^6 s + 10987u^5 s^2 + 19933u^4 s^3 + 21629u^3 s^4 + 13067u^2 s^5 + 4601u s^6 + 767 s^7.
Q is strictly decreasing on [1/2, infinity). Its derivatives Q^(k)(1/2), k = 1..7, are -33.5, -431, -5208,
-48624, -304320, -961920 and -645120, all negative. Equivalently, every coefficient of
Q(1/2 + s) - Q(1/2 + s + d) as a polynomial in (s, d) is positive. So Q has exactly one positive root u_0 = 0.542297..., and H > 0 for
|y| < r := sqrt(u_0) = 0.73641 while H < 0 for |y| > r. (Lean: `Q_pos_of_le_half`, `Q_sign`, `H_sign`. An exact
Sturm count agrees: one root in (0, infinity).) So H has exactly two sign changes.

(ii) *Variation diminishing.* The Gaussian kernel phi(x - y) is totally positive of every order (a Pólya
frequency function). H is bounded and continuous, so F(x) = int H(y) phi(x - y) dy (absolutely convergent)
has at most as many sign changes as H, which is 2. Sign changes are counted as S^-, i.e. zeros are ignored. TP_3
already suffices. References: Schoenberg (1951); Karlin, *Total Positivity* (1968), Ch. 5, Thm 3.1;
Brown, Johnstone and MacGibbon, JASA 76 (1981) 824-832.

(iii) *F(0) < 0. This is the one computer-assisted step.* A rigorous interval-arithmetic upper Darboux sum (mpmath.iv, 8000 cells on [0, 4], doubled by
evenness) gives F(0) <= -0.1109. The positive lobe contributes about +0.53 and the negative part about -0.67. The tails |y| > 4 only lower the value, since H < 0 there. The 30-digit value is
F(0) = -0.144067489851786.

(iv) *F < 0 near infinity.* H is even, so F is even. y^2 H(y) -> -128/16 = -8, and sup |y^2 H(y)| < infinity.
Split on {|Z| <= x/2}, where x^2/(x+Z)^2 <= 4, and its complement, which has probability <= 2e^{-x^2/8}.
Dominated convergence then gives x^2 F(x) -> -8. So F(x) < 0 for all large |x|. Numerically (mpmath, 40 digits, unit breakpoints), x^2 F(x) at
x = 20 and x = 50 is -8.2026 and -8.0319, matching x^2 F(x) = -8 - 79.5/x^2 - 609/x^4 + ...
(An earlier quadrature gave -8.0401 at x = 50. That value was a quadrature error, caught by the Fable referee.)

(v) *Conclusion.* Suppose F(x*) > 0 for some x*. Then x* != 0, and we may take x* > 0 since F is even. Pick
x_1 > x* with F(x_1) < 0. The points -x_1 < -x* < 0 < x* < x_1 carry the signs -, +, -, +, -. That is 4 sign
changes, contradicting (ii). Hence F <= 0 on R.

**Step 5 (conclusion and strictness).** By Fubini and independence, E D(X, m(Y)) = E R(X) = 6 E X^2 + 3 + E F(X).
With (2) and Step 1,

    Delta = -E F(X) + E[(m(Y) - mu(Y))^2 (2m(Y)^2 + (m(Y) + mu(Y))^2)] >= 0.

For strictness, take the continuous version
mu(y) = int x phi(y - x) dP_X / int phi(y - x) dP_X. It is nondecreasing, since mu'(y) = Var(X | Y = y) >= 0.
On the other hand m'(y) = (4y^8 + 4y^6 + 10y^4 - 6y^2)/(2y^4 + 1)^2 < 0 for 0 < |y| < 0.6, so m is strictly
decreasing on (0, 0.6). There m = mu at most once. Y has a positive density, so m(Y) != mu(Y) with positive
probability, and the last expectation is > 0. Its integrand is positive wherever m != mu, because
2m^2 + (m + mu)^2 = 0 forces m = mu = 0. Differentiating mu under the integral is justified by the Gaussian kernel.
Hence Delta > 0. QED.

## How m was found, and why the result is tight (heuristic section, not part of the proof)

- **Minimax form.** (1) for all X is the statement that the Bayes risk under the loss D satisfies
  r(pi) <= int (6x^2 + 3) d pi for every prior pi. Delta is convex and 1-homogeneous in the prior: it equals
  int N^4/D^3 plus a linear part, with N and D the unnormalized posterior moments. So by minimax duality,
  (1) for all X is equivalent to the existence of a single estimator with risk <= 6x^2 + 3 pointwise. Our
  m(y) was found by optimizing over rational m = y - y P(y^2)/Q(y^2) and then rounding.
- **Asymptotics force m(y) ~ y - 1/y.** For m = y - 1/y + beta/y^3 + ..., the slack is
  6x^2 + 3 - R(x) ~ (20 + 24 beta)/x^2. So any valid estimator must have this leading behaviour, and beta >= -5/6
  is needed. Ours has beta = -1/2 and slack ~ 8/x^2. The formal generalized Bayes estimator of the log-uniform tail
  (dx/|x| away from 0) has beta = -2 and fails at infinity. The least favourable priors are log-uniform at infinity.
- **Numerics on the prior side.** The convex least-favourable-prior programme (exponentiated gradient on grids)
  gives min Delta (sigma = 1) = 2.59 on [-10, 10] and 2.37 on [-20, 20]. These are positive and decreasing
  slowly. The formal small-noise expansion Delta ~ 6 sigma^4 J(log X) (J = Fisher information, X > 0) suggests
  inf_X Delta/sigma^4 = 0, so the constants 6 and 3 cannot be lowered. This is heuristic and not proved.

## Numerics (two independent ways)

1. `gauss/minimax.py` and `nice_ab.py` use numpy Gauss-Hermite (160-200 nodes) for the risk of m on
   x in [0, 200]. `verify_mp.py` uses mpmath 30-digit adaptive quadrature, both from the definition of the risk
   and through H. The two agree to about 1e-15 for x <= 12.
2. `gauss/e2e.py`: 3000 random discrete X and random sigma. The true posterior mean is computed by log-sum-exp
   on a 20001-point grid. Every case satisfies Delta >= -E F(X) >= 0 (min Delta/sigma^4 = 3.0002 in that sample).
   The exponential bound E e^{c mu} >= e^{-c^2 sigma^2/2} E e^{cX} held in every case (min ratio 1.039).
3. `gauss/rigor.py`: exact Sturm count, the sympy identity for H, and the interval bound on F(0).

## Remarks and open ends

- Other f under Gaussian noise. f = |x| fails (above). For x^{2k} with k >= 3, the leading small-noise
  coefficient is a positive multiple of a quantity >= (2k - 3)(2k - 4) E X^{2k-4} > 0, by Cauchy-Schwarz with E[X^{2k-3} s] = -(2k - 3) E X^{2k-4}.
  The convex LFP programme on [-6, 6] for x^6 gives min Delta > 0. For x_+^3 and |x|^3 (convex f'', the
  asker's class), no counterexample was found by the convex programme on grids up to [-5, 40]. These cases are
  open.
- Symmetric non-Gaussian noise. The symmetric three-point noise example in NOTE.md already
  breaks x^4. Whether symmetric log-concave noise (uniform, Laplace) suffices for x^4 is not settled here.

## Non-Gaussian symmetric log-concave noise: x^4 can fail (Laplace)

Take Z Laplace with variance 1 (density e^{-sqrt2 |z|}/sqrt2, E Z^4 = 6), so
Delta_{x^4} = 6 E X^2 + 6 - (E X^4 - E mu^4). The convex least-favourable-prior programme (`lfp_noise.py lap`)
finds priors with Delta < 0: -0.97 on [-20, 20] with step 0.1, -1.00 with step 0.5, -1.87 on [-40, 40].

**Explicit example** (`laplace_prior.txt`). It has 73 atoms on the grid 0.5 Z, symmetric about 0 up to 4e-6 in the weights, with mass
0.80 at 0 and a tail on 2.5 <= |x| <= 20 that decays roughly like |x|^{-2.4}. It gives
Delta_{x^4} = -1.006988, by two independent methods:

- mpmath, 25 digits, piecewise adaptive quadrature between atoms;
- numpy, a 2,000,001-point grid.

They agree to 1e-8 (`lap_verify.py`).

**A 17-atom example** (`lap17.py`). Take X = 0 with probability 0.86174, and X = +-a_k with probability w_k/2
each, where

- a = (3.193, 4.496, 6.072, 7.648, 8.699, 10.386, 12.414, 14.876);
- w = (0.06504, 0.03435, 0.02047, 0.00801, 0.00507, 0.0035, 0.00142, 0.0004).

The weights sum to exactly 1. Then Delta_{x^4} = -0.0679129 (mpmath -0.067912950, numpy -0.067912862).

So (1) fails for f = x^4 with symmetric log-concave noise, and the
Gaussian hypothesis in Theorem A cannot be weakened to "symmetric log-concave". For uniform and triangular noise,
the programme on [-10, 10] found no counterexample (min Delta ~ E Z^4, the point-mass value). Those cases are open.
