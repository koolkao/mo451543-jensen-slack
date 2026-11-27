# Astra 6.2: review of the Gaussian follow-up (draft `proof-gauss.md`, `rigor.py`, `lap17.py`), 27 November 2026

Unedited report. It reviewed the first draft, whose file names and line numbers it cites; see REVIEW-RESPONSES.md, part v1.1.

**Theorems A and B are correct.** The Gaussian quartic proof has a fixable gap in `rigor.py`, but the needed sign \(F(0)<0\) can also be proved analytically. In fact, a direct Gaussian integral comparison then gives \(F(x)<0\) for every \(x\), which is stronger than the manuscript’s variation-diminishing argument. **The 17-atom Laplace example has the correct setup, but `lap17.py` does not certify the negative sign.**

I used only the pasted files and did not run the scripts or check any Lean declarations.

### Theorem A

**1. Scaling, moment expansion, and Bayes risk — CORRECT.** In `proof-gauss.md`, Steps 1–2, \(\sigma(Y/\sigma)=\sigma(Y)\) as sigma-algebras, so the scaled posterior mean is \(\mu/\sigma\). Every term in the quartic comparison scales by \(\sigma^{-4}\). Independence and the Gaussian moments give the stated expansion of \(E Y^4\).

The direction of the estimator argument is essential and correct. For any admissible \(m\),
\[
E D(X,m(Y))=(E X^4-E\mu^4)+E D(\mu,m(Y)).
\]
The last term is nonnegative by the displayed factorization. Thus **one estimator whose risk is at most \(6x^2+3\) for each fixed \(x\)** gives an upper bound on the Bayes risk after averaging over \(X\). A lower bound on the estimator’s risk would give no such conclusion. Linear growth of \(m\), conditional Jensen for \(\mu\), and Hölder justify the products.

**2. Estimator and Stein computation — CORRECT.** In Step 3, with \(Y=x+Z\) for fixed \(x\),
\[
R(x)=x^4+E[3m^4-4Ym^3+12m^2m'].
\]
The derivative term has the positive sign because \(-4xm^3=-4Ym^3+4Zm^3\). Also \(E[Y^4-12Y^2+6]=x^4-6x^2-3\), which gives exactly \(R(x)=6x^2+3+EH(x+Z)\). The rational estimator and its derivative have the growth needed for Gaussian integration by parts. The substitution in `rigor.py` lines 9–12 checks the relevant rational identity exactly.

**3. Sign changes of \(H\) — CORRECT.** Step 4(i) gives a positivity certificate for \(Q\) on \([0,1/2]\). The negative Taylor coefficients of positive degree at \(1/2\) give \(Q'(u)<0\) on \([1/2,\infty)\). Since \(Q(1/2)=15/8\) and its leading coefficient is negative, there is exactly one positive root. The denominator of \(H\) is positive, so its signs on the real line are \(-,+,-\). `rigor.py` line 5 actually counts roots only through \(10^6\), despite the print label. The Cauchy bound on line 6 is \(1+888/128<8\), so the finite endpoint is harmless.

**4. Variation diminishing and the tail — CORRECT for \(F\leq0\).** The kernel is the translation kernel \(\phi(x-y)\). Up to positive row and column factors it is \(e^{xy}\), a strictly totally positive kernel. The order-three variation bound applies to this input with two sign changes. The convolution exists absolutely. Step 4(iv) also works: on \(|Z|\le x/2\), the rescaled integrand is bounded by \(4\sup_y|y^2H(y)|\) and converges pointwise to \(-8\). The complementary contribution is bounded in absolute value by \(2x^2\|H\|_\infty e^{-x^2/8}\).

**Claim that those sign counts alone force \(F<0\) everywhere — WRONG.** \(S^-\) ignores zeros. Evenness, a negative center, and negative tails exclude a *positive* value, since it would give four sign changes. They allow a zero at which \(F\) touches zero from below. Step 4(v) of the actual file states the correct conclusion \(F\le0\).

There is a short way to get the stronger conclusion. Let \(r\) be the positive sign-change point of \(H\). For \(x\ne0\), \(\cosh(xy)\) increases strictly with \(y>0\). On \(0<y<r\) it is smaller than \(\cosh(xr)\), where \(H\) is positive. On \(y>r\) it is larger, where \(H\) is negative. Hence
\[
F(x)=2e^{-x^2/2}\int_0^\infty H(y)\phi(y)\cosh(xy)\,dy
<e^{-x^2/2}\cosh(xr)F(0).
\]
Once \(F(0)<0\) is established, this proves strict negativity everywhere and dispenses with both total positivity and the tail calculation.

**5. Interval certificate — FIXABLE GAP.** `rigor.py` lines 15–19 and 24 use genuine interval arithmetic. The defect is at lines 20 and 23. `h=mp.mpf(T)/n` is an ordinary rounded point value, and `i*h` and `(i+1)*h` are rounded point products. Converting those endpoints to `iv` does not enclose the intended exact rational endpoints. Adjacent rounded cells share an endpoint, but their actual widths can differ from the exact width \(4/8000\) used on line 24. Consequently the claimed cell-integral enclosure does not follow. The tail treatment **is correct**: dropping \(|y|>4\) gives an upper bound because \(H\phi<0\) there.

The local repair is to construct both the cells and the width in interval arithmetic and test the sign directly:

```python
h = iv.mpf(T) / n
tot = iv.mpf(0)
for i in range(n):
    I = iv.mpf([i, i + 1]) * h
    tot += Hiv(I) * phiiv(I) * h
assert (2 * tot).b < 0
```

**The positive-lobe figure in Step 4(iii) is WRONG.** Already on \(|y|\le1/4\), the displayed polynomial gives \(H(y)>5\) and \(\phi(y)>0.38\). That subinterval alone contributes more than \(0.95\), exceeding the claimed \(+0.53\). The reported lobe contributions should be removed or recomputed.

**Independent sign check for \(F(0)\).** There is enough margin to settle the theorem without relying on the reported interval output. At \(x=0\), \(F(0)=3(E m(Z)^4-1)\). For \(|y|\le1\),
\[
|m(y)|=|y|(1-y^2)\frac{2y^2}{1+2y^4}
\le \frac{2}{3\sqrt3}\frac1{\sqrt2},
\]
so the central contribution to \(E m^4\) is at most \(4/729\).

For \(y\ge1\), write \(a=y-1/y\) and \(k=(2y^4+1)^{-1}\). Then \(m=a(1-k)\), and
\[
a^4-m^4\ \ge\ (4-6k)\frac{(1-y^{-2})^4}{2+y^{-4}}.
\]
The right side is increasing for \(y\ge1\). Substitution gives a lower bound of \(0.14\) for \(y\ge3/2\) and \(0.58\) for \(y\ge2\). Gaussian integration by parts gives, with \(q=1-\Phi(1)\),
\[
E[(Z-1/Z)^4\,;\ |Z|\ge1]=\frac{56}{3}q-8\phi(1).
\]
For example, the two inverse-power integrals on \([1,\infty)\) are \(\int y^{-2}\phi=\phi(1)-q\) and \(\int y^{-4}\phi=q/3\).

Using \(q<0.1587\), \(\phi(1)>0.2419\), \(P(1.5\le|Z|<2)>0.08\), and \(P(|Z|\ge2)>0.045\) therefore gives
\[
E m(Z)^4
<\frac4{729}+\frac{56}{3}(0.1587)-8(0.2419)
       -0.14(0.08)-0.58(0.045)<0.996.
\]
These loose normal bounds can be checked with rational arithmetic: on \([0,2]\), integrate the degree-13 and degree-12 Taylor polynomials for \(e^{-u}\) at \(u=y^2/2\) for lower and upper bounds, using \(0.39894<\phi(0)<0.39895\). This proves the required sign independently of the value \(-0.144067\ldots\).

**6. Manuscript’s strictness argument — CORRECT.** Step 5 works even with just \(F\le0\). Differentiation of the Gaussian posterior ratio gives \(\mu'(y)=\operatorname{Var}(X\mid Y=y)\) at unit noise variance. The displayed derivative of \(m\) is negative on \((0,0.6)\). Thus equality \(m=\mu\) occurs at most once there, while \(Y\) has strictly positive density throughout the interval. The Bregman excess is strictly positive with positive probability. This also covers a degenerate prior.

### Theorem B and corollaries

**Theorem B — CORRECT.** In `proof-gauss.md` lines 47–58, \(E[W\mid Y]=1+c\mu-a\). Pulling the unbounded multiplier \(e^a\) through conditional expectation is justified by \(E[e^a|W|]<\infty\), which follows from independence and the one-sided exponential moment actually assumed. Conditional Jensen gives integrability of \(e^{c\mu}\). The Gaussian tilt calculation yields \(e^{-s}Ee^{cX}\), and \(e^s+e^{-s}-2>0\) for \(c\ne0\). No exponential moment in the opposite direction is needed.

**Corollary C — CORRECT, with a wording correction.** The translation identity is \(\Delta_f(X+a)=\Delta_{f(\,\cdot+a)}(X)\), with the observation translated along with \(X\). The numerical slack for a fixed \(f\) need not be invariant. For \(f(x)=x^2\), the slack is \(E[(Y-\mu)^2]\), by conditional-mean orthogonality. The quartic decomposition and the condition \(c\ge3b^2/8\) are correct for the monic polynomial displayed. Affine terms have zero slack, and the cosh conclusion follows by averaging the two exponentials under their respective moment assumptions.

**Gaussian \(|x|\) counterexample — CORRECT.** With the equiprobable \(\pm1\) prior, the posterior mean is \(\tanh y\), whose sign agrees with \(y\). This gives \(E|\mu|=E[X\operatorname{sgn}Y]=2\Phi(1)-1\). The stated negative slack follows.

### Laplace counterexample

**Distribution, weights, and posterior formula — CORRECT.** The listed integer weights in units of \(10^{-5}\) sum to \(100000\), so normalization on `lap17.py` line 7 is redundant in exact arithmetic. The variance-one Laplace law has fourth moment \(6\). On lines 10–12, \(D\) is the observation density, \(N/D\) is the posterior mean, and \(N^4/D^3\) is the correct integrand.

**Certified counterexample — FIXABLE GAP.** Both computations are ordinary floating-point quadratures. Lines 13–14 omit positive tails, so that truncation makes the computed slack **smaller**, the unfavorable direction for certifying a counterexample. The tails are too small to account for the reported margin: with \(M=14.876\) and \(b=1/\sqrt2\), their combined contribution is at most \(M^4e^{-40/b}<1.4\times10^{-20}\). What remains uncertified is the interior quadrature. Agreement with the grid on lines 17–20 is numerical corroboration. The 73-atom example, as described, has the same evidentiary status.

There is a convenient one-sided certificate specific to this example. Put \(g=N^4/D^3=D\mu^4\). Between consecutive atoms \(N''=N/b^2\) and \(D''=D/b^2\), giving
\[
g''=g/b^2+12D\mu^2(\mu')^2\ge0.
\]
Thus a composite trapezoidal sum **split at every atom** is an upper bound on the interior integral. Beyond either extreme atom the posterior mean is constant, so the two exterior integrals sum to exactly \(b[g(-M)+g(M)]\). Outward-rounded upper evaluations in this formula would certify the sign directly. The “Remarks and open ends” sentence saying the Laplace case is unsettled also conflicts with the final section’s claim.

### Literature and scope

The posterior-mean minimization of Bregman risk is classical. A precise reference is Banerjee, Guo and Wang, *On the Optimality of Conditional Expectation as a Bregman Predictor* (2005). Gaussian integration by parts, Gaussian total positivity, and the posterior-mean derivative identity are also classical ingredients. I do not know a reference establishing either of these exact Gaussian Jensen-gap inequalities for arbitrary priors, and cannot certify novelty from memory.

The heuristic section’s converse minimax assertion and its identification of least-favourable priors do not follow from convexity and homogeneity alone. Neither is needed for Theorem A.

