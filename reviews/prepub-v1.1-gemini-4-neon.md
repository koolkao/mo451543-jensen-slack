# Gemini 4 Neon: pre-publication review of the v1.1 delta, 27 November 2026

Unedited report on the v1.1 package before the fixes listed in REVIEW-RESPONSES.md (part v1.1, pre-publication). It ran separately from the other review.

# Pre-Publication Referee Report — `koolkao/mo451543-jensen-slack` v1.1.0 Delta

Reviewed purely by hand from the embedded files (no tools or commands run). Note that `code/gauss/laplace73.txt` and `lean-toolchain` were not included in the review packet, so statements about the raw contents of those two files could not be directly verified.

---

## 1. Mathematical Correctness of `NOTE-gaussian.md`

**All main mathematical claims (Theorem A, Theorem B, Corollary C, and both contrasts) are sound.** Every derivation was re-checked from scratch; one factual misstatement about rounded vs. exact moments was found in Contrast 2.

- **Theorem A, Steps 1–3 (`NOTE-gaussian.md` §3):**
  - Scaling $(X, Y, \sigma) \mapsto (X/\sigma, Y/\sigma, 1)$ preserves $\sigma(Y)$, scales $\mu \mapsto \mu/\sigma$, and scales $\Delta_{x^4}$ by $\sigma^{-4}$. Under $E X^4 < \infty$, $Y, \mu \in L^4$ (conditional Jensen) and $E Y^4 = E X^4 + 6 E X^2 + 3$, giving $\Delta_{x^4} = 6 E X^2 + 3 - (E X^4 - E\mu^4)$.
  - Bregman divergence $D(x,a) = x^4 + 3a^4 - 4a^3 x$: for $|m(y)| \le C(1+|y|)$, $m(Y) \in L^4$ and Hölder justifies all cross-terms; $3m^4 - 4m^3\mu + \mu^4 = (m-\mu)^2(2m^2 + (m+\mu)^2) \ge 0$ expands identically, giving $E X^4 - E\mu^4 \le E D(X, m(Y))$.
  - For $m(y) = 2y^3(y^2-1)/(2y^4+1) = y - y(2y^2+1)/(2y^4+1)$, direct calculation gives $y^2 - m(y)^2 = y^2(2y^2+1)(4y^4-2y^2+1)/(2y^4+1)^2 \ge 0$ (so $|m(y)| \le |y|$) and $m'(y) = (4y^8+4y^6+10y^4-6y^2)/(2y^4+1)^2$, which is continuous and $\to 1$ as $|y|\to\infty$, hence bounded. Thus $g = m^3$ and $g' = 3m^2 m'$ have polynomial growth, justifying Stein's identity $E[Z m(x+Z)^3] = E[3m(x+Z)^2 m'(x+Z)]$.
  - Expanding $H(y)(2y^4+1)^4$ in $u = y^2$ term by term confirms cancellation of $u^{10}, u^9, u^8$ and reproduces every coefficient of $Q(u) = -128u^7 - 888u^6 + 800u^5 - 136u^4 - 96u^3 + 49u^2 - 12u + 6$, with $y^2 H(y) \to -128/16 = -8$.

- **Lemma 1 (sign pattern of $H$):**
  - Re-deriving $Q(1/2) = 15/8 > 0$, $Q(1) = -405 < 0$, and $Q'(1/2) = -67/2$ confirms every displayed number. Adding $(u+s)^7$ to the homogeneous form on $u+s = 1/2$ yields coefficients $(768, 4608, 13088, 21664, 19968, 11008, 3824, 240)$, which divide by $128\binom{7}{k}$ to match the listed positive Bernstein coefficients $(6, 36/7, 409/84, 677/140, 156/35, 86/21, 239/56, 15/8)$ and check against $Q(0)=6, Q'(0)=-12, Q''(0)=98, Q'''(0)=-576$.
  - Because $Q^{(k)}(1/2) < 0$ for $k=1,\dots,7$, every monomial $s^{k-j}d^j$ ($1 \le j \le k \le 7$; $\sum_{k=1}^7 k = 28$ terms) in $Q(1/2+s) - Q(1/2+s+d)$ has a strictly positive coefficient, with $d$-coefficient $67/2$. Thus $Q$ has a unique positive root $u_0 \in (1/2, 1)$ and $H$ has sign pattern $+, 0, -$ on $[0,\infty)$ with root $r = \sqrt{u_0} \in (0,1)$.

- **Lemma 2 ($\cosh$ comparison):**
  - Since $\phi(x-y) = \phi(y)e^{xy - x^2/2}$ and $H$ is even and bounded while $\phi(y)\cosh(xy) \in L^1([0,\infty))$, $F(x) = 2e^{-x^2/2}\int_0^\infty H(y)\phi(y)\cosh(xy)\,dy$ converges absolutely.
  - For $x \ne 0$, $y \mapsto \cosh(xy)$ is strictly increasing on $[0,\infty)$, so $H(y)(\cosh(xy) - \cosh(xr)) \le 0$ everywhere and strictly $< 0$ on $(0,r)$ (indeed also on $(r,\infty)$). Continuity and $r > 0$ force $\int_0^\infty H\phi\cosh(xy)\,dy < \cosh(xr) F(0)/2$, hence $F(x) < e^{-x^2/2}\cosh(xr) F(0)$ for all $x \ne 0$. Thus $F(0) < 0 \implies F(x) < 0$ for all $x \in \mathbb{R}$.

- **Lemma 3 ($F(0) < 0$):**
  - *Identity:* $H = (3m^4 - 3) + (12 m^2 m' - 4y m^3) + (y^4 - 12y^2 + 9)$ holds pointwise; Stein at $x=0$ kills the middle group and $E[Z^4 - 12Z^2 + 9] = 3 - 12 + 9 = 0$ kills the last, giving $F(0) = 3(E m(Z)^4 - 1)$.
  - *Centre ($u = y^2 \le 1$):* $m(y)^2 = u(1-u)^2 \cdot \frac{4u^2}{(2u^2+1)^2}$. Both factorizations $4/27 - u(1-u)^2 = (1-3u)^2(4-3u)/27 \ge 0$ and $(2u^2+1)^2 - 8u^2 = (2u^2-1)^2 \ge 0$ are exact, giving $m(y)^4 \le (2/27)^2 = 4/729$.
  - *Tails:* $m(y) = (y - 1/y) \cdot 2y^4/(2y^4+1)$ for $y \ne 0$, so $m(y)^4 \le (y - 1/y)^4$. The numerator $T_c(u) = (u-1)^4((2u^2+1)^4 - 16u^8) - c u^2(2u^2+1)^4$ is exact; spot-checking leading coefficients ($32 - 16c = 744/25, 568/25$) and $T_{29/50}(4) = 2989953/25$ matches the Lean expansions.
  - *Gaussian moments on $[1,\infty)$:* Integration by parts with $\phi'(y) = -y\phi(y)$ confirms $\int_1^\infty y^4\phi = 4p+3q$, $\int_1^\infty y^2\phi = p+q$, $\int_1^\infty \phi = q$, $\int_1^\infty y^{-2}\phi = p-q$, and $\int_1^\infty y^{-4}\phi = \frac{1}{3}p - \frac{1}{3}(p-q) = q/3$. Expanding $(y-1/y)^4 = y^4 - 4y^2 + 6 - 4y^{-2} + y^{-4}$ gives $(4-4-4)p + (3-4+6+4+1/3)q = -4p + 28q/3$, doubled to $56q/3 - 8p$.
  - *Numerical inequality:* Substituting the stated 10-digit outward enclosures yields $0.0037458957 + 2.9615647413 - 1.9357657960 - 0.0123359794 - 0.0263901530 = 0.9908187086 < 0.99082$, matching the note's parenthetical remark, while the script's tighter enclosures give $\le 0.990818707136$, hence $F(0) \le -0.027543878593 < -0.0275$.

- **Step 4 (Fubini, strictness, Remark (ii)):**
  - $|D(x, m(x+z))| \le x^4 + 3(|x|+|z|)^4 + 4|x|(|x|+|z|)^3 \in L^1(\mathbb{P}_X \otimes \mathbb{P}_Z)$, justifying Fubini. Since $-F(x) > 0$ everywhere and $F$ is bounded and continuous, $\Delta_{x^4} \ge -E F(X) > 0$ for every $X \in L^4$.
  - Remark (ii)'s dominating bound $|x^2 H(x+Z)| \le 4\sup_y |y^2 H(y)|$ on $|Z| \le x/2$ and tail bound $2x^2\|H\|_\infty e^{-x^2/8}$ are valid; re-expanding $H(y) = -8y^{-2} - 55.5y^{-4} + 66y^{-6} + O(y^{-8})$ confirms $x^2 F(x) = -8 - 79.5/x^2 - 609/x^4 + O(x^{-6})$.

- **Theorem B (`NOTE-gaussian.md` §2):**
  - Under $E|X| < \infty$ and $E e^{cX} < \infty$: $W = 1 + cX - a = 1 + c^2\sigma^2 - c\sigma Z \in L^1$, $E[W\mid Y] = 1 + c\mu - a$ a.s., and $e^a W = e^{cX} \cdot e^{tZ - t^2}(1 + t^2 - tZ) \in L^1$ by independence ($t = c\sigma$). The pull-out property $E[e^a W \mid Y] = e^a E[W \mid Y]$ holds under $W \in L^1, e^a W \in L^1$ without boundedness of $e^a$. Conditional Jensen gives $E e^{c\mu} \le E e^{cX} < \infty$.
  - $E[e^{tZ}(1 + t^2 - tZ)] = e^{t^2/2}$ gives $E e^{c\mu} \ge e^{-s} E e^{cX}$ and $\Delta_{e^{cx}} \ge (e^s + e^{-s} - 2) E e^{cX} = 4\sinh^2(c^2\sigma^2/4) E e^{cX} > 0$ for $c \ne 0$.
  - Best shift: $u \mapsto e^{-u}(1 + u - t^2)$ has derivative $e^{-u}(t^2 - u)$, uniquely maximized at $u = c\tau = t^2$, i.e. $\tau = c\sigma^2$ (note writing "$a/c$" implicitly assumes $c \ne 0$).
  - Sharpness: for $X \sim N(0, v)$, $\mu(Y) = \frac{v}{v+\sigma^2}Y \sim N(0, \frac{v^2}{v+\sigma^2})$, yielding ratio $\exp(-c^2\sigma^2 v / (2(v+\sigma^2))) \to e^{-c^2\sigma^2/2}$ as $v \to \infty$.

- **Corollary C (`NOTE-gaussian.md` §§1, 4):**
  - Translation identity $\Delta_f(X+a) = \Delta_{f(\cdot+a)}(X)$ is exact.
  - Quadratic identity $\Delta_{x^2} = \sigma^2 - E(X-\mu)^2 = E(Y-\mu)^2 \ge 0$ holds because $Y - X = (Y - \mu) - (X - \mu)$ with $Y - \mu \perp X - \mu$.
  - Convex quartic decomposition $f(x) = \alpha(x + \beta/(4\alpha))^4 + (\gamma - 3\beta^2/(8\alpha))x^2 + \text{affine}$ ($\alpha > 0$, $\gamma \ge 3\beta^2/(8\alpha)$) is exact; cubics are never convex on $\mathbb{R}$. Moment hypotheses for every positive-coefficient term are stated properly.

- **Contrast 1 (`NOTE-gaussian.md` §5.1):**
  - $\mu(y) = \tanh y$, $E|\mu(Y)| = E[X\operatorname{sgn}Y] = 2\Phi(1)-1$, $E|1+Z| = 2\phi(1)+2\Phi(1)-1$, giving $\Delta_{|x|} = 2\phi(1) - 4(1-\Phi(1)) \approx -0.15067956668754$, accurately rounded to $-0.15067956669$ and enclosed in $[-0.150679566688, -0.150679566687]$.

- **Contrast 2 (`NOTE-gaussian.md` §§1, 5.2) — two accuracy/reproducibility issues:**
  - The Laplace moments ($E Z^2 = 1$, $E Z^4 = 6$), weight sum ($1.00000$ exactly), convexity identity $g'' = g/b^2 + 12 D\mu^2(\mu')^2 \ge 0$ between atoms (since $N'' = D''\mu \implies D\mu'' = -2D'\mu'$, cancelling $8D'\mu^3\mu' + 4D\mu^3\mu'' = 0$), and exact exterior integrals $\int_M^\infty g = b g(M)$ are all mathematically exact.
  - **Defect 1 (false "exact rationals" claim):** `NOTE-gaussian.md` §5.2 says *"Here $E X^2 = 3.649235018$ and $E X^4 = 199.096291413$ (exact rationals)."* By hand arithmetic, the exact rational value of $E X^2$ is **$3.64923501787$** (11 decimal places, not 9), and $E X^4$ has 17 decimal places ($\approx 199.09629141286\dots$). Those 9-digit strings are rounded floats printed by `laplace_cert.py` line 44 (`f'{float(EX2):.9f}'`), not exact rationals! (The script *does* use the exact `Fraction`s internally, so the certificate itself is unaffected, but the text in `NOTE-gaussian.md` §5.2, `laplace_cert.py` line 44, `laplace_cert.out`, and `REVIEW-RESPONSES-v1.1.md` G16 is factually inaccurate.)
  - **Defect 2 (orphan unverified figure):** `NOTE-gaussian.md` §1 Contrast 2 quotes *"the computed value is $-0.0679129$"*. That figure came from the draft script `lap17.py`, which is not in `code/gauss/`; no committed script reproduces it.

---

## 2. Soundness of the Computer-Assisted Certificates

All three certificate scripts are **mathematically sound in their internal assertions**, with minor display-rounding defects in the printed `.out` files.

### `code/gauss/f0_rational.py` and `f0_rational.out`
- **Alternating-series bracketing:**
  - `atan_bounds` ($0 < x \le 1$): term ratio $x^2(2k+1)/(2k+3) < 1$; asserted. Sound.
  - `exp_neg_bounds` ($0 < x \le 1$): term ratio $x/(k+1) \le 1$ (strictly $< 1$ for $x = 1/2$); asserted. Sound.
  - `I_bounds` ($0 < t \le 2$): term ratio $\frac{t^2(2k+1)}{2(k+1)(2k+3)} \le \frac{2(2k+1)}{2k^2+5k+3} \le \frac{2}{3}$ for all integers $k \ge 0$ (since $3(2k+1) \le 2k^2+5k+3 \iff k(2k-1) \ge 0$); asserted. Sound.
- **Machin & square roots:** `PI_LO = 16*a_lo - 4*b_hi`, `PI_HI = 16*a_hi - 4*b_lo` point outward; `isqrt_bounds` asserts `lo*lo <= x <= hi*hi` in exact `Fraction` arithmetic; `C_LO = 1/s_hi`, `C_HI = 1/s_lo` reverse inequalities properly.
- **Inequality directions:** Every sign in `p_lo`, `p_hi`, `q_lo`, `q_hi`, `Pc_hi`, `P152_lo`, `P2_lo`, `B`, `Dabs_hi`, and `Dabs_lo` points in the safe direction, and both `assert B < 1` and `assert Dabs_hi < 0` are exact `Fraction` comparisons. `up12` computes an exact ceiling toward $+\infty$ (including for negative rationals).
- **Defect in `f0_rational.py` lines 67–69, 78 / `f0_rational.out`:** Those display lines still use `fl()` (round-to-nearest via `float`), causing `f0_rational.out` to print **four literally false inequalities**:
  - `pi in 3.141592653590 3.141592653590` (true $\pi = 3.14159265358979\ldots < 3.141592653590$),
  - `phi(1) in 0.241970724519 0.241970724519` (true $\phi(1) = 0.24197072451914\ldots > 0.241970724519$),
  - `q = 1 - Phi(1) in 0.158655253931 0.158655253931` (true $q = 0.15865525393145\ldots > 0.158655253931$),
  - `P(|Z|<1) <= 0.682689492137` (true $P(|Z|<1) = 0.682689492137086\ldots > 0.682689492137$).
  Line 78 (`lower bound`) also uses `fl(Dabs_lo)` and is only outward by luck of the 13th digit. The numbers quoted in `NOTE-gaussian.md` are all safely rounded outward, so the paper is unaffected, but a certificate script should use exact outward formatting (`dn12`/`up12`) on every inequality it prints.

### `code/gauss/f0_interval.py` and `f0_interval.out`
- **Soundness:** `iv.prec = 113`; `h = iv.mpf(4) / 8192 = 2^-11` is exact (`assert h.a == h.b`); each cell `I = iv.mpf([i, i+1]) * h` is an exact dyadic partition of $[0, 4]$; `Hiv(I)` matches $Q$ in Horner form with denominator $\ge 1$; `phiiv(I)` uses outward-rounded `iv.pi`, `iv.exp`, `iv.sqrt`. Doubling uses evenness; dropping $|y| > 4$ strictly raises the value since $r < 1 < 4$ and $H < 0$ on $|y| > r$ (Lemma 1). `assert ub < 0` is sound.
- **Minor display nit (`f0_interval.py` line 28):** `mp.nstr(mp.mpf(ub.a), 12)` converts the 113-bit endpoint to default 53-bit `mp.mpf` (`mp.mp.dps = 30` is only set on line 31) and rounds to nearest, and accesses `ub.a` rather than `ub.b` (harmless because `2 * tot.b` is exact/degenerate, and `NOTE-gaussian.md` rounds safely outward to `-0.12927` with $4.4 \times 10^{-6}$ margin).
- `f0_interval.out` matches `f0_interval.py` and all figures quoted in `NOTE-gaussian.md` (`-0.12927`, `2.145170`, `-2.289238`, `-0.144067489851786`, `0.951977503`, `-8.20264`, `-8.03190`).

### `code/gauss/laplace_cert.py` and `laplace_cert.out`
- **Soundness:** Asserts exact weight sum `1`, strict positivity, strict sorting, and distinctness of `xs`. Nodes `a + j * hstep` and distances `abs(y - x)` are exact `Fraction`s; `to_iv` encloses rationals outward in 113-bit `mpmath.iv`; `g_iv` encloses $N^4/D^3$ (even-power `N**4` in `mpmath.iv` handles intervals straddling $0$, and $D > 0$). By $g'' \ge 0$ between atoms, the composite trapezoid sum is a certified upper bound on $[x_0, x_{m-1}]$, and `B * (g_iv(xs[0]) + g_iv(xs[-1]))` encloses the exact exterior integrals. `EX2` and `EX4` are exact `Fraction`s. The 73-atom weights are normalized exactly by `S = sum(raw)` in `Fraction` arithmetic before certification. `assert Dup.b < 0` is sound.
- **Minor nits:**
  - Line 44 prints `float(EX2):.9f` and `float(EX4):.9f` labelled `(exact rationals)` (see Defect 1 above).
  - Line 45 prints `mp.nstr(mp.mpf(up.b), 12)` and `mp.nstr(mp.mpf(Dup.b), 12)` via 53-bit nearest rounding; `NOTE-gaussian.md`'s quoted bounds (`171.13300`, `-0.06788`, `-1.00689`) and `README.md`'s `-0.0678` are all safely outward relative to `laplace_cert.out`.
  - Because `laplace73.txt` was not embedded, the claims that its atoms lie on $\frac{1}{2}\mathbb{Z} \cap [-20,20]$ and its raw weights sum to `1.0000000003` could not be checked directly.

---

## 3. Lean Verification (`Gauss451543.lean`, `Check.lean`, `lakefile.toml`, `BUILD-LOG.txt`)

- **Statement fidelity:** Every declaration listed in `NOTE-gaussian.md` §6 and `README.md` §3 exists in `Gauss451543.lean` with the claimed mathematical meaning. `m`, `dm`, `Q`, and `H` match the formulas in `NOTE-gaussian.md` §3 verbatim. (Small precision note: `NOTE-gaussian.md` §3 writes `$|m(y)| \le |y|$ (Lean abs_m_le)`, whereas `abs_m_le` states `m y ^ 2 ≤ y ^ 2`, which is trivially equivalent on $\mathbb{R}$.)
- **`Check.lean` fidelity:**
  - Pins `MO451543Gauss.m`, `dm`, and `H` by `rfl`.
  - Proves `gauss_pointwise`, cleanly combining `exists_root`, `cosh_comparison`, and `cosh_comparison_strict` with no uninstantiated hypotheses.
  - Prints axioms for `gauss_pointwise` and all 20 main declarations in `MO451543Gauss`.
  - **Minor omission:** `NOTE-gaussian.md` §6 says "`Check.lean` restates the Lean facts with the formulas written out", and `README.md` §3 repeats this. `Check.lean` does restate `hasDerivAt_m`, `H_eq`, `gauss_pointwise`, `abs_m_le`, `m_pow_four_le_central`, `m_pow_four_le`, `tail_bound_three_halves`, `tail_bound_two`, `bregman_factor`, `bregman_gap`, `exp_tangent`, and `exp_case`, **but does not include `example` restatements for `hasDerivAt_m_cube` or `H_decomp`** (both of which are listed in §6 and used in Step 3 / Lemma 3, though their axioms are printed).
- **Vacuity / junk values:** None. `2 * y ^ 4 + 1 > 0` everywhere (`den_pos`), so `m`, `dm`, `H`, and `H_eq` never divide by zero. Every lemma containing `1 / y` explicitly excludes $y = 0$ (`m_pow_four_le` takes `y ≠ 0`; `tail_bound_three_halves` and `tail_bound_two` take `9 / 4 ≤ y ^ 2` and `4 ≤ y ^ 2`). Everything is over `ℝ` (no `ℕ` subtraction or integer division).
- **Soundness hygiene & `BUILD-LOG.txt`:**
  - Neither `Gauss451543.lean` nor `Check.lean` contains `sorry`, `admit`, `axiom`, `native_decide`, `set_option`, or any unsafe/extern/partial/opaque/csimp attribute.
  - `BUILD-LOG.txt` shows a clean from-scratch build of `MO451543`, `Gauss451543`, and `Check` (matching `lakefile.toml`'s `defaultTargets`) on the repository's pinned toolchain (Lean v4.36.0 / Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`), with all 30 `#print axioms` lines (at matching line numbers `111–119` and `171–191`, and matching `wc -l` of 391 / 191 lines) reporting solely `[propext, Classical.choice, Quot.sound]`.
  - **Toolchain note (for Left to Solve CI):** `Gauss451543.lean` uses recent v4.36 syntax/API (`push Not` instead of `push_neg`, `HasDerivAt.fun_pow`, `pow_le_one₀`, `div_le_iff₀`). That matches this repository's own pinned `lakefile.toml` (v4.36.0), as noted in `REVIEW-RESPONSES-v1.1.md` R10, but it will **not** compile unmodified on Left to Solve's older v4.33.1 / `0df444a` CI pin if ever tested there.

---

## 4. Labelling (Lean-Checked vs. Paper-Only vs. Computer-Assisted)

- **`NOTE-gaussian.md` §6 and `README.md` §1.1:** Accurate and properly scoped. Neither claims Theorem A or Theorem B is Lean-checked; both explicitly state Theorems A and B are proved on paper, with the specific algebraic identities and pointwise inequalities listed in §6 Lean-checked, and with one computer-assisted step in Theorem A (the four normal-distribution constants $\phi(1), \Phi(1), \Phi(3/2), \Phi(2)$ in Lemma 3), plus computer-assisted sign certification of Contrast 1 and Contrast 2.
- **Overclaim leak in `CITATION.cff` and `.zenodo.json`:** Fable's re-check finding R7 flagged that claiming *"every algebraic identity and pointwise inequality"* is machine-checked was too strong (unformalized items include $56q/3 - 8p$, boundedness of $m'$ and $H$, $g'' \ge 0$, Corollary C's quartic algebra, and strictness of $e^s + e^{-s} > 2$). While `NOTE-gaussian.md` §6 and `README.md` §1.1 were tightened to *"listed in the table"*, the metadata files were **not** updated:
  - `CITATION.cff` (line 25): *"the algebraic and pointwise steps are Lean-checked (`Gauss451543.lean`)"* — unqualified "the" overclaims.
  - `.zenodo.json` (description): *"The algebraic identities and pointwise inequalities in their proofs are machine-checked in Lean (`Gauss451543.lean`...); Stein's identity, the Gaussian integrals and conditional expectations are not formalized."* — also unqualified, and omits Fubini and the unformalized algebraic steps.

---

## 5. Novelty, Credit Wording, and References

- **Novelty hedging (`NOTE-gaussian.md` §8, `README.md` §4):** Well calibrated. "As far as we have searched, they are new", explicitly noting the search date, databases, rate-limiting on MathOverflow, and that Theorem B "has a short proof and may be folklore."
- **Li–Zadik comparison:** Mathematically accurate. For $\Phi(x) = x^4$, $1/\Phi''(x) = 1/(12x^2)$ is convex (not concave) and blows up at $0$; for $\Phi(x) = e^{cx}$ ($c\ne 0$), $1/\Phi''(x) = c^{-2}e^{-cx}$ is strictly convex (not concave). The Bregman divergence of $e^{cx}$ is indeed $e^{ca}(e^{c(x-a)} - c(x-a) - 1)$ (LINEX times $e^{ca}$), and the naive estimator $Y$ indeed has risk $E D(x, Y) = 6\sigma^2 x^2 + 9\sigma^4$.
- **Credit defects:**
  1. **Exterior Laplace integrals (`NOTE-gaussian.md` §9, `REVIEW-RESPONSES-v1.1.md` G7):** Both `NOTE-gaussian.md` §9 (*"Gemini 4 Neon supplied the sharpness of Theorem B and the closed-form exterior integrals for Laplace noise"*) and G7 (*"Gemini's closed form"*) credit the closed-form exterior integrals solely to Gemini 4 Neon. In fact, `reviews/gauss-astra-6.2.md` ("Laplace counterexample") independently wrote *"Beyond either extreme atom the posterior mean is constant, so the two exterior integrals sum to exactly $b[g(-M)+g(M)]$,"* which is literally the formula implemented in `laplace_cert.py`. Both reviewers should be credited.
  2. **`CITATION.cff` omits Gemini 4 Neon's v1.1 credit:** `NOTE-gaussian.md` §9, `README.md` §4, and `.zenodo.json` all credit Gemini 4 Neon for the sharpness of Theorem B, whereas `CITATION.cff` (lines 26–27) mentions only Astra 6.2 for v1.1.
  3. **Minor completeness:** `NOTE-gaussian.md` §9 mentions Fable's first review but not Fable's re-check (`reviews/gauss-fable-recheck.md`).
- **References:** All checked DOIs/venues for Banerjee–Guo–Wang (2005), Dytso–Fauß–Poor (2022), Stein (1981), Brown–Johnstone–MacGibbon (1981), Dytso–Poor–Shamai (2023), and Guo–Wu–Shamai–Verdú (2011) are accurate (2025–2026 arXiv/IEEE entries could not be externally looked up without tools). Minor bibliographic nit: `Zellner (1986)` (`NOTE-gaussian.md` §8) and `Schoenberg (1951)` (§3 Remark (i)) are mentioned by author-year with no full citation.

---

## 6. Audit of `REVIEW-RESPONSES.md` Part v1.1

All 17 first-draft findings (G1–G17) and 10 re-check findings (R1–R10) are accurately summarized and substantively addressed, **except for four incomplete or inaccurate entries**:

1. **G16:** States *"E X² = 3.649235018 (exact)"* while correcting Gemini's rough hand value `3.651`. As shown in §1 above, `3.649235018` is rounded; the exact value is `3.64923501787`.
2. **G7:** Credits the exterior integral `b·g(±M)` exclusively as *"Gemini's closed form"*, overlooking Astra 6.2's independent derivation of that exact expression.
3. **R3:** Claims `f0_rational.py` prints certified upper values, which is true for the two `CERTIFIED:` lines (`up12`), **but** lines 67–69 and 78 still use nearest-rounding `fl()`, leaving four literally false printed inequalities in `f0_rational.out`.
4. **R7:** Fixed in `NOTE-gaussian.md` §6 and `README.md` §1.1, **but not** propagated to `CITATION.cff` or `.zenodo.json`.

---

## 7. Metadata Consistency (`CITATION.cff` and `.zenodo.json` vs. `README.md` and `NOTE-gaussian.md`)

- Version (`1.1.0` / `1.1`), release date (`2026-11-27`), title, author, affiliation, license (`Apache-2.0`), repository URL, and the 8 reference entries in `CITATION.cff` and `.zenodo.json` are mutually consistent.
- Discrepancies to reconcile:
  1. The R7 Lean-scope overclaim in both `CITATION.cff` and `.zenodo.json` (see §4).
  2. Missing Gemini 4 Neon v1.1 credit in `CITATION.cff` (see §5).
  3. Minor cosmetic mismatch: `NOTE-gaussian.md` uses `(x + a)^4` everywhere (per R9), whereas `README.md` §1.1, `CITATION.cff`, and `.zenodo.json` still write `(x - a)^4` (mathematically identical since $a \in \mathbb{R}$).
  4. Reminder before tagging: `README.md` §6 references `reviews/prepub-v1.1-*.md`; ensure those files are committed before cutting v1.1.0.

---

## Verdict: **PUBLISH AFTER FIXES**

The mathematics, Lean proofs, and core numerical certificates are sound. Before tagging v1.1.0, apply the following targeted fixes:

1. **Fix the false "(exact)" / "(exact rationals)" wording for rounded moments:** In `NOTE-gaussian.md` §5.2, `code/gauss/laplace_cert.py` line 44 (and regenerate `laplace_cert.out`), and `REVIEW-RESPONSES.md` G16, state that $E X^2$ and $E X^4$ are computed as exact rationals and displayed rounded to 9 decimal places (and give the exact $3.64923501787$ in G16).
2. **Tighten Lean-scope wording in `CITATION.cff` and `.zenodo.json` (propagate R7):** Replace *"the algebraic and pointwise steps are Lean-checked"* (`CITATION.cff`) and *"The algebraic identities and pointwise inequalities in their proofs are machine-checked in Lean"* (`.zenodo.json`) with *"the algebraic identities and pointwise inequalities listed in NOTE-gaussian.md §6 are Lean-checked"* (and add Fubini to `.zenodo.json`'s unformalized list).
3. **Fix outward rounding on all printed inequalities in `code/gauss/f0_rational.py` (lines 67–69, 78) and regenerate `f0_rational.out`:** Add an exact floor helper `dn12` alongside `up12` so that every printed `in`, `<=`, `>=`, and `lower bound` line in `f0_rational.out` is literally true.
4. **Correct reviewer credits:** Credit both Astra 6.2 and Gemini 4 Neon for the closed-form exterior Laplace integrals in `NOTE-gaussian.md` §9 and `REVIEW-RESPONSES.md` G7, and add Gemini 4 Neon's Theorem B sharpness credit to `CITATION.cff`.
5. **Resolve the orphan `-0.0679129` figure (`NOTE-gaussian.md` §1 Contrast 2):** Either remove `"the computed value is -0.0679129"` (since the certified upper bound `<= -0.06788` is already in §5.2) or reproduce it in a committed script.
6. **Complete `Check.lean` restatements (and rebuild `BUILD-LOG.txt`):** Add two `example` lines in `Check.lean` restating `hasDerivAt_m_cube` and `H_decomp` with explicit formulas so that every theorem in `NOTE-gaussian.md` §6 (other than Lemma 1 helpers subsumed by `gauss_pointwise`) is restated in `Check.lean`.
7. **Small polish (optional but clean):** In `f0_interval.py` line 28 and `laplace_cert.py` line 45, print `ub.b`/`up.b`/`Dup.b` with `mp.mp.dps` set (or exact outward rounding) rather than 53-bit `mp.mpf`; align `(x + a)^4` vs `(x - a)^4` across `README.md`, `CITATION.cff`, and `.zenodo.json`; add full citations for Zellner (1986) and Schoenberg (1951); and commit `reviews/prepub-v1.1-*.md` referenced in `README.md` §6 before tagging.

