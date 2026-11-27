# Gemini 4 Neon: review of the Gaussian follow-up (draft `proof-gauss.md`, `rigor.py`, `lap17.py`), 27 November 2026

Unedited report. It reviewed the first draft, whose file names and line numbers it cites; see REVIEW-RESPONSES.md, part v1.1.

### Summary of Verdicts

| Item | Verdict | Key Finding |
| :--- | :--- | :--- |
| **Theorem A — Scaling & Step 1 (rewrite)** | **CORRECT** | Scaling by $\sigma > 0$ and $\mathbb{E}Y^4 = \mathbb{E}X^4 + 6\sigma^2\mathbb{E}X^2 + 3\sigma^4$ are exact under $\mathbb{E}X^4 < \infty$. |
| **Theorem A — Step 2 (Bregman / Bayes-risk reduction)** | **CORRECT** | Inequality direction, $L^4$/Hölder integrability, factorization, and sufficiency of a single estimator $m$ are all exact. |
| **Theorem A — Step 3 (estimator $m$ & Stein's identity)** | **CORRECT** | Derivative $m'(y)$, Stein integration by parts on $m^3$, and every coefficient of $Q(u)$ check out identically. |
| **Theorem A — Step 4(i) (sign changes of $H$)** | **CORRECT** | All 8 Bernstein/homogeneous coefficients on $[0, 1/2]$ and all 7 derivatives $Q^{(k)}(1/2)$ are exact; $S^-(H) = 2$. |
| **Theorem A — Step 4(ii), (iv), (v) (variation diminishing & tail)** | **CORRECT** | Valid as written to prove $F \le 0$ (not $F < 0$, see nuance below); $TP_3$ suffices and $STP_3$ yields a 5-line elementary proof. |
| **Theorem A — Step 4(iii) & `rigor.py` ($F(0) < 0$)** | **FIXABLE GAP** | Real interval-arithmetic soundness bug in `rigor.py` (non-dyadic 53-bit float grid `i*h` mismatched to 30-digit width `iv.mpf(T)/n`); also not yet formalized in Lean. |
| **Theorem A — Step 5 (Fubini & strictness)** | **CORRECT** | Fubini, differentiating $\mu(y)$ under the Gaussian kernel ($\mu' = \mathrm{Var}(X\mid Y) \ge 0$), and strictness on $(0, 0.6)$ are sound. |
| **Theorem B (exponential)** | **CORRECT** | Grouping $W = 1 + cX - a$ cleanly avoids requiring $\mathbb{E}[|X|e^{cX}] < \infty$; pull-out property holds under $\mathbb{E}|X| < \infty, \mathbb{E}e^{cX} < \infty$. |
| **Corollary C (convex cone: quartics, $\cosh$)** | **CORRECT** | Algebraic decomposition of convex quartics is exact; minor caveat on combining moment hypotheses for linear combinations. |
| **Contrast ($|x|$ with Gaussian noise)** | **CORRECT** | Exact formula $\Delta_{|x|} = 2\phi(1) - 4(1 - \Phi(1)) \approx -0.1506796 < 0$. |
| **Laplace counterexample (`lap17.py`)** | **FIXABLE GAP** | Weights and variance-1 Laplace algebra are exact, and the example is sound, but `lap17.py` is uncertified floating-point quadrature with an *unsafe-direction* tail truncation; also an editorial contradiction on line 147 of `proof-gauss.md`. |

---

### Detailed Item-by-Item Review

#### 1. Theorem A — Scaling to $\sigma = 1$ and Step 1 (`proof-gauss.md`, "Proof of Theorem A") — **CORRECT**
- Setting $\tilde{X} = X/\sigma$, $\tilde{Y} = Y/\sigma = \tilde{X} + Z$, we have $\sigma(\tilde{Y}) = \sigma(Y)$ and $\tilde{\mu}(\tilde{Y}) = \mathbb{E}[\tilde{X}\mid \tilde{Y}] = \mu(Y)/\sigma$. Multiplying the $\sigma = 1$ inequality by $\sigma^4 > 0$ recovers the general case.
- Under $\mathbb{E}X^4 < \infty$ and independence of $X, Z \sim N(0,1)$, $Y \in L^4$, $\mu(Y) \in L^4$ (conditional Jensen: $\mu^4 \le \mathbb{E}[X^4 \mid Y]$), and $\mathbb{E}Y^4 = \mathbb{E}X^4 + 6\mathbb{E}X^2 + 3$, giving $\Delta = 6\mathbb{E}X^2 + 3 - (\mathbb{E}X^4 - \mathbb{E}\mu^4)$.

#### 2. Theorem A — Step 2: Bregman / Bayes-Risk Reduction (`proof-gauss.md`, Step 2) — **CORRECT**
- **Bregman divergence**: For $f(x) = x^4$, $D(x, a) = x^4 - a^4 - 4a^3(x - a) = x^4 + 3a^4 - 4a^3 x$.
- **Integrability**: $|m(y)| \le C(1 + |y|)$ and $Y \in L^4$ imply $m(Y) \in L^4$; with $X, \mu \in L^4$, Hölder's inequality gives $m(Y)^3 X, \mu^3 X, m(Y)^3 \mu \in L^1$.
- **Algebraic gap**: Conditioning on $Y$ gives
  $$\mathbb{E}[D(X, m(Y)) \mid Y] - \mathbb{E}[D(X, \mu) \mid Y] = 3m^4 - 4m^3\mu + \mu^4 = (m - \mu)^2\bigl(2m^2 + (m + \mu)^2\bigr) \ge 0,$$
  which expands back to $(m^2 - 2m\mu + \mu^2)(3m^2 + 2m\mu + \mu^2) = 3m^4 - 4m^3\mu + \mu^4$ identically.
- **Direction & why one estimator suffices**: Since $\mathbb{E}[D(X, \mu)] = \mathbb{E}X^4 - \mathbb{E}\mu^4$, taking expectations yields
  $$\mathbb{E}X^4 - \mathbb{E}\mu^4 = \mathbb{E}[D(X, m(Y))] - \mathbb{E}[D(\mu, m(Y))] \le \mathbb{E}[D(X, m(Y))].$$
  Because this is an *upper* bound on $\mathbb{E}X^4 - \mathbb{E}\mu^4$ valid for every $L^4$ estimator $m$, exhibiting a *single* estimator $m$ with frequentist risk $R(x) = \mathbb{E}[D(x, m(x+Z))] \le 6x^2 + 3$ for all $x \in \mathbb{R}$ implies $\mathbb{E}X^4 - \mathbb{E}\mu^4 \le \mathbb{E}[R(X)] \le 6\mathbb{E}X^2 + 3$. (Note that the naive estimator $m(Y) = Y$ fails: $\mathbb{E}[D(x, x+Z)] = 6x^2 + 9$, missing by $+6$ everywhere, which explains why nonlinear shrinkage is needed.)

#### 3. Theorem A — Step 3: Estimator $m(y)$ and Stein's Identity (`proof-gauss.md`, Step 3) — **CORRECT**
- $m(y) = \frac{2y^3(y^2 - 1)}{2y^4 + 1} = y - \frac{y(2y^2 + 1)}{2y^4 + 1}$ is $C^\infty$ and odd, and in fact $|m(y)| \le |y|$ for all $y \in \mathbb{R}$ (so $|m(y)| \le |y| + 2$ holds comfortably).
- Direct differentiation gives
  $$m'(y) = \frac{(10y^4 - 6y^2)(2y^4 + 1) - (2y^5 - 2y^3)(8y^3)}{(2y^4 + 1)^2} = \frac{4y^8 + 4y^6 + 10y^4 - 6y^2}{(2y^4 + 1)^2},$$
  matching Step 5. Since $m'$ is bounded and $|m(y)| \le |y|$, $g(y) = m(y)^3$ is $C^\infty$ with $|g(y)| \le |y|^3$ and $|g'(y)| = 3m(y)^2|m'(y)| \le C y^2$, so Stein's identity $\mathbb{E}[Z g(x+Z)] = \mathbb{E}[g'(x+Z)]$ holds by integration by parts with vanishing boundary terms.
- Using $x^4 - 6x^2 - 3 = \mathbb{E}[Y^4 - 12Y^2 + 6]$ and $-4x m(Y)^3 = -4Y m(Y)^3 + 4Z m(Y)^3$, we get $R(x) - (6x^2 + 3) = \mathbb{E}[H(x+Z)]$ with
  $$H(y) = 3m^4 - 4ym^3 + y^4 + 12m^2 m' - 12y^2 + 6.$$
- Putting $u = y^2$ and $D = 2u^2 + 1$ and expanding $H(y) D^4$ term by term:
  - $3m^4 D^4 = 48u^{10} - 192u^9 + 288u^8 - 192u^7 + 48u^6$,
  - $-4ym^3 D^4 = -64u^{10} + 192u^9 - 224u^8 + 160u^7 - 96u^6 + 32u^5$,
  - $y^4 D^4 = 16u^{10} + 32u^8 + 24u^6 + 8u^4 + u^2$,
  - $12m^2 m' D^4 = 192u^9 - 192u^8 + 288u^7 - 1056u^6 + 1056u^5 - 288u^4$,
  - $(-12y^2 + 6) D^4 = -192u^9 + 96u^8 - 384u^7 + 192u^6 - 288u^5 + 144u^4 - 96u^3 + 48u^2 - 12u + 6$.
  The $u^{10}, u^9, u^8$ terms cancel identically, yielding
  $$Q(u) = -128u^7 - 888u^6 + 800u^5 - 136u^4 - 96u^3 + 49u^2 - 12u + 6,$$
  matching `proof-gauss.md` and `rigor.py` in every coefficient.

#### 4. Theorem A — Step 4(i): Sign Pattern of $H$ (`proof-gauss.md`, Step 4(i)) — **CORRECT**
- **Positivity on $[0, 1/2]$**: Writing $u + s = 1/2$ and adding $(1/2)^7 = (u + s)^7$ to the Lean homogeneous expression gives coefficients $(768, 4608, 13088, 21664, 19968, 11008, 3824, 240)$ of $u^k s^{7-k}$ ($k = 0..7$), which match the exact basis conversion of $Q(u)$ and divide by $128\binom{7}{k}$ to give the stated Bernstein coefficients $(6, 36/7, 409/84, 677/140, 156/35, 86/21, 239/56, 15/8)$. Hence $Q(u) \ge (1/2)^7 > 0$ on $[0, 1/2]$.
- **Strict monotonicity on $[1/2, \infty)$**: Direct evaluation gives $Q^{(k)}(1/2) = (-33.5, -431, -5208, -48624, -304320, -961920, -645120)$ for $k = 1..7$, all strictly negative, so every non-constant Taylor coefficient of $Q(1/2 + t)$ is strictly negative.
- Since $Q(1/2) = 15/8 > 0$ and $Q(1) = -305 < 0$, $Q$ has a unique positive root $u_0 \in (1/2, 1)$ ($u_0 \approx 0.542297$, $r = \sqrt{u_0} \approx 0.73641$). Thus $H > 0$ on $(-r, r)$, $H < 0$ on $(-\infty, -r) \cup (r, \infty)$, and $S^-(H) = 2$.

#### 5. Theorem A — Step 4(ii), (iv), (v): Variation Diminishing, Tail Limit, and Conclusion — **CORRECT**
- **Important distinction on $F \le 0$ vs. $F < 0$**: Your prompt asks how $F(0) < 0$ and the tail limit force "$F < 0$ everywhere", whereas `proof-gauss.md` Step 4(v) actually proves only **$F \le 0$ everywhere** (and gets strictness $\Delta > 0$ in Step 5 from the Bregman gap). That distinction matters: $S^-(F) \le 2$ (which ignores zeros) does *not* by itself rule out $F$ touching $0$ tangentially from below at $\pm x^*$ ($x^* > 0$). (Strict $F < 0$ everywhere *is* also true by Karlin's stronger zero-counting theorem for strictly totally positive kernels, $Z(F) \le S^-(H) = 2$, because an even pair of tangential zeros at $\pm x^*$ has multiplicity $\ge 4 > 2$; however, `proof-gauss.md` does not claim or need $F < 0$ everywhere.)
- **Applicability of variation diminishing & $TP_3$**:
  - The Gaussian kernel $\phi(x - y) = (2\pi)^{-1/2} e^{-x^2/2} e^{-y^2/2} e^{xy}$ is strictly totally positive of every order ($STP_\infty$). Since $H$ is continuous and bounded, $F(x) = \int_{\mathbb{R}} H(y)\phi(x-y)\,dy$ converges absolutely, and Karlin's theorem (*Total Positivity*, 1968, Ch. 5, Thm. 3.1) gives $S^-(F) \le S^-(H) = 2$.
  - $TP_3$ indeed suffices for $S^-(F) \le 2$ (in general $TP_n$ gives $S^-(Tf) \le S^-(f)$ whenever $S^-(f) \le n - 1$).
  - **Shortcut for Lean 4 (bypassing Karlin's monograph entirely)**: Because $\phi(x-y)$ is $STP_3$, you do not even need to formalize general variation-diminishing theory. Partition $\mathbb{R}$ into $I_1 = (-\infty, -r)$, $I_2 = (-r, r)$, $I_3 = (r, \infty)$ and set $A_{ij} = \int_{I_j} \phi(x_i - y)|H(y)|\,dy$ for four points $x_1 < x_2 < x_3 < x_4$. Since $F(x_i) = -A_{i1} + A_{i2} - A_{i3}$, the $4 \times 4$ determinant $\det[F(x_i), A_{i1}, A_{i2}, A_{i3}] = 0$ expands to
    $$F(x_1) M_1 - F(x_2) M_2 + F(x_3) M_3 - F(x_4) M_4 = 0,$$
    where each $3 \times 3$ minor $M_k = \iiint_{I_1 \times I_2 \times I_3} \det(\phi(x_{i_a} - y_b)) |H(y_1)H(y_2)H(y_3)|\,dy > 0$ strictly (using the elementary fact that $\det(e^{a_i b_j})_{1 \le i,j \le 3} > 0$ for $a_1 < a_2 < a_3$ and $b_1 < b_2 < b_3$). If $F(x^*) > 0$ for some $x^* > 0$, choosing $x_1 > x^*$ with $F(x_1) < 0$ already gives four points $-x_1 < -x^* < 0 < x^*$ with signs $(-, +, -, +)$, making all four terms in the expansion strictly negative — an immediate contradiction. (Using the 5 symmetric points in Step 4(v) to exhibit $4 > 2$ sign changes is equally valid.)
- **Tail limit (Step 4(iv))**:
  - $y^2 H(y) = \frac{-128 y^{16} + \dots}{16 y^{16} + \dots} \to -8$, so $M := \sup_{y \in \mathbb{R}} |y^2 H(y)| < \infty$. On $\{|Z| \le x/2\}$ ($x > 0$), $|x^2 H(x+Z)| \le 4M$ gives $\to -8$ by DCT.
  - On $\{|Z| > x/2\}$, $x+Z$ can approach $0$, so one bounds $|x^2 H(x+Z) \mathbf{1}_{|Z|>x/2}| \le x^2 \|H\|_\infty P(|Z| > x/2) \le 2 x^2 \|H\|_\infty e^{-x^2/8} \to 0$. Minor wording note: Step 4(iv) omits explicitly citing $\|H\|_\infty < \infty$ on the complement, though Step 4(ii) already noted $H$ is bounded.
  - The quoted asymptotic $x^2 F(x) = -8 - 79.5/x^2 - 609/x^4 + \cdots$ also checks out exactly by hand ($H(y) = -8 y^{-2} - 55.5 y^{-4} + 66 y^{-6} + \cdots$, giving $-8(3) - 55.5 = -79.5$ and $-8(15) - 55.5(10) + 66 = -609$).

#### 6. Theorem A — Step 4(iii) and `rigor.py` ($F(0) < 0$) — **FIXABLE GAP**
- **What is sound in `rigor.py`**:
  - **Sturm root check** (`rigor.py:5-7`): Cauchy's bound is $1 + 888/128 = 7.9375 < 10^6$, so exact rational Sturm counting on $[0, 10^6]$ with $Q(0) = 6 \ne 0$ accurately counts positive roots (and Step 4(i) already proves this without Sturm).
  - **Tail truncation** (`rigor.py:13-14`): Since $H(y) < 0$ for all $|y| > r \approx 0.73641$ (in fact $r < 1 < 4$ since $Q(1) = -305 < 0$), dropping $|y| > T = 4$ strictly increases the integral, which is the *safe* direction for an upper bound on $F(0)$.
  - **Interval arithmetic & dependency**: `mpmath.iv` uses software directed rounding (`round_floor`/`round_ceiling`) for `+`, `-`, `*`, `/`, integer powers, `sqrt`, `exp`, and `pi`. Dependency overestimation in `Hiv(Y)` widens the interval conservatively (explaining why `ub` is `-0.1109` vs. true `-0.1441`) and does not break upper-bound soundness.
- **The actual rigor bug (`rigor.py:15, 20, 23-24`)**:
  ```python
  iv=mp.iv; iv.dps=30
  ...
  T=4; n=8000; h=mp.mpf(T)/n
  tot=iv.mpf(0)
  for i in range(n):
      I=iv.mpf([i*h,(i+1)*h])
      tot+= Hiv(I)*phiiv(I)*(iv.mpf(T)/n)
  ```
  1. Setting `iv.dps = 30` does **not** change `mp.mp.dps` (which stays at the default 15 decimal digits / 53 bits).
  2. `T/n = 4/8000 = 1/2000` is **not** dyadic (denominator has factor $5^3$), so `h = mp.mpf(T)/n` and `i*h`, `(i+1)*h` incur 53-bit nearest-rounding errors ($\sim 10^{-16}$).
  3. Consequently, `I = iv.mpf([x_i, x_{i+1}])` with $x_i = \mathrm{fl}_{53}(i \cdot h)$ is **not** guaranteed to enclose the exact cell $[iT/n, (i+1)T/n]$ (since $x_i$ can round up or $x_{i+1}$ round down), **nor** does the 30-digit interval `iv.mpf(T)/n` (width $\sim 10^{-30}$) enclose the actual float cell width $x_{i+1} - x_i$ (which differs from $1/2000$ by $\sim 10^{-15}$). Thus `Hiv(I)*phiiv(I)*(iv.mpf(T)/n)` is **not** a mathematically sound enclosure of either $\int_{iT/n}^{(i+1)T/n} H\phi$ or $\int_{x_i}^{x_{i+1}} H\phi$.
  4. Even though the numerical discrepancy is $\sim 10^{-15}$ against a margin of $0.11$, a computer-assisted proof claim must not violate interval enclosure.
- **How to fix**:
  - In Python: either take a power-of-two $n$ (e.g. `n = 8192`, so $h = 4/8192 = 2^{-11}$ and every `i*h` is exact in binary floating-point), **or** construct exact outward enclosures of the rational grid points: `a = iv.mpf(i*T)/n; b = iv.mpf((i+1)*T)/n; I = iv.mpf([a.a, b.b])` with width `iv.mpf(T)/n` (since $[iT/n, (i+1)T/n] \subseteq I$ and exact width $T/n \in \text{iv.mpf}(T)/n$).
  - For Lean 4 CI: `F(0) < 0` is currently unformalized ("This is the one computer-assisted step"). Given the generous margin ($F(0) \approx -0.144$), it can be formally proved inside Lean 4 (no axioms, no Python) using a modest dyadic rational upper Riemann sum on $[0, 3]$ or $[0, 4]$ with elementary rational Taylor bounds for $e^{-y^2/2}$ (since $e^{-t}$ has alternating Taylor series on $t \ge 0$, upper and lower bounds are trivial polynomials).

#### 7. Theorem A — Step 5: Conclusion and Strictness (`proof-gauss.md`, Step 5) — **CORRECT**
- **Fubini**: $|D(x, m(x+z))| \le x^4 + 3(|x|+|z|+2)^4 + 4(|x|+|z|+2)^3|x| \in L^1(\mathbb{P}_X \otimes \mathbb{P}_Z)$ since $X, Z \in L^4$, so $\mathbb{E}[D(X, m(Y))] = \mathbb{E}[R(X)] = 6\mathbb{E}X^2 + 3 + \mathbb{E}F(X)$ (with $F$ bounded, hence $F(X) \in L^1$).
- **Differentiating $\mu$**: With $D(y) = \int \phi(y-x)\,dP_X(x) > 0$ and $N(y) = \int x\phi(y-x)\,dP_X(x)$, for $y$ in any compact $[a, b]$ the functions $x \mapsto |x|^k |x-y|\phi(y-x)$ are uniformly bounded on $\mathbb{R}$ for every $k \ge 0$, justifying differentiation under the integral sign without extra moment assumptions. This gives $\mu'(y) = \mathrm{Var}(X \mid Y = y) \ge 0$, so $\mu$ is nondecreasing. (Alternatively, monotonicity of $\mu$ follows directly from $TP_2$ of $\phi(y-x)$ without differentiating at all, which may be slightly shorter in Lean.)
- **Strictness**: On $(0, 0.6)$, $u = y^2 \in (0, 0.36)$ gives $2u^3 + 2u^2 + 5u - 3 < -0.847 < 0$, so $m'(y) < 0$ and $m$ is strictly decreasing. Thus $\mu - m$ is strictly increasing on $(0, 0.6)$ and has at most one zero there. Because $D(y) > 0$ everywhere and $2m^2 + (m+\mu)^2 = 0 \iff m = \mu = 0$, the nonnegative integrand $(m-\mu)^2(2m^2 + (m+\mu)^2)$ is strictly positive a.e. on $(0, 0.6)$, giving $\Delta \ge \mathbb{E}[(m-\mu)^2(2m^2+(m+\mu)^2)] > 0$.

#### 8. Theorem B (Exponential) (`proof-gauss.md`, "Proof of Theorem B") — **CORRECT**
- Setting $s = c^2\sigma^2/2$ and $a = cY - c^2\sigma^2$ ($Y$-measurable), convexity gives $e^{c\mu} \ge e^a(1 + c\mu - a)$.
- Keeping $W = 1 + cX - a = 1 + c^2\sigma^2 - c\sigma Z$ grouped as one variable is essential and mathematically clean: under $\mathbb{E}|X| < \infty$ and $\mathbb{E}e^{cX} < \infty$, the individual terms $e^a X$ and $e^a a$ need *not* be integrable (e.g., if $\mathbb{E}[|X|e^{cX}] = \infty$). Instead:
  - $\mathbb{E}|X| < \infty \implies X, Y, a, W \in L^1$, so $\mathbb{E}[W \mid Y] = 1 + c\mu - a$ a.s.;
  - $e^a W = e^{cX} e^{c\sigma Z - c^2\sigma^2}(1 + c^2\sigma^2 - c\sigma Z) \in L^1$ by independence and $\mathbb{E}e^{cX} < \infty$;
  - since $e^a > 0$ is $Y$-measurable with $W \in L^1$ and $e^a W \in L^1$, the pull-out property of conditional expectation gives $\mathbb{E}[e^a W \mid Y] = e^a \mathbb{E}[W \mid Y] = e^a(1 + c\mu - a)$ a.s., hence $e^a(1 + c\mu - a) \in L^1$ with expectation $\mathbb{E}[e^a W] = e^{-s}\mathbb{E}e^{cX}$.
  (Note for Lean/Mathlib: verify that `condExp_mul_of_stronglyMeasurable_left` in your Mathlib version only assumes `Integrable W` and `Integrable (g * W)`, not boundedness of `g`, or truncate $e^a \mathbf{1}_{e^a \le n}$ and pass to the limit by DCT since $|e^a \mathbf{1}_{e^a \le n} W| \le |e^a W| \in L^1$.)
- Then $\Delta_{e^{cx}} \ge (e^s + e^{-s} - 2)\mathbb{E}e^{cX} > 0$ for $c \ne 0$ (since $e^{cX} > 0$ implies $\mathbb{E}e^{cX} > 0$). (Note also that Theorem B is structurally the same Bregman-Bayes-risk proof applied to $f(x) = e^{cx}$ with estimator $m(Y) = Y - c\sigma^2$, and the factor $e^{-c^2\sigma^2/2}$ is sharp as $X \sim N(0, v)$ with $v \to \infty$.)

#### 9. Corollary C and Contrast (`proof-gauss.md`, "Results") — **CORRECT**
- **Corollary C**: For $f(x) = x^4 + bx^3 + cx^2 + dx + e$, $f''(x) = 12(x + b/4)^2 + 2c - \frac{3}{4}b^2 \ge 0 \iff c \ge 3b^2/8$, and $f(x) = (x + b/4)^4 + (c - 3b^2/8)x^2 + (\text{affine})$. Affine terms have $\Delta = 0$ (when $\mathbb{E}|X| < \infty$), quadratic $x^2$ has $\Delta_{x^2} = \sigma^2 - \mathbb{E}[(X-\mu)^2] \ge 0$, and translation $X \mapsto X + a$ shifts $Y \mapsto Y + a$ and $\mu \mapsto \mu + a$. Minor precision note: for a finite nonnegative combination, the moment hypothesis must hold for *all* active terms (e.g., $\cosh(cx)$ requires $\mathbb{E}e^{cX} < \infty$ and $\mathbb{E}e^{-cX} < \infty$).
- **Contrast ($f(x) = |x|$)**: For $X = \pm 1$ w.p. $1/2$ and $\sigma = 1$, $\mathbb{E}|1 + Z| = 2\phi(1) + 2\Phi(1) - 1$, $\mu(Y) = \tanh(Y)$, and $\mathbb{E}|\tanh(Y)| = \mathbb{E}[\mu(Y)\,\mathrm{sgn}(Y)] = \mathbb{E}[X\,\mathrm{sgn}(Y)] = \mathbb{E}[\mathrm{sgn}(1+Z)] = 2\Phi(1) - 1$. Thus $\Delta_{|x|} = 2\phi(1) - 4(1 - \Phi(1)) \approx 0.4839414 - 0.6346210 = -0.1506796 < 0$.

#### 10. Laplace Counterexample and `lap17.py` (`proof-gauss.md`, lines 147–175; `lap17.py`) — **FIXABLE GAP**
- **What is right**:
  - For $Z \sim \mathrm{Laplace}(0, b)$ with $b = 1/\sqrt{2}$, $\mathbb{E}Z^2 = 2b^2 = 1$, $\mathbb{E}Z^4 = 24b^4 = 6$, so $\Delta_{x^4} = 6\mathbb{E}X^2 + 6 + \mathbb{E}\mu^4 - \mathbb{E}X^4$.
  - The 17-atom weights in `lap17.py:4` sum to `1.00000` exactly, matching the description in `proof-gauss.md`. Hand-checking the moments gives $\mathbb{E}X^2 \approx 3.651$, $6\mathbb{E}X^2 + 6 \approx 27.91$, $\mathbb{E}X^4 \approx 199.10$, so $\Delta \approx -0.068$ is consistent with $\mathbb{E}\mu^4 \approx 171.12$.
  - The formula $\mathbb{E}\mu(Y)^4 = \int_{\mathbb{R}} \frac{N(y)^4}{D(y)^3}\,dy$ in `lap17.py:9-11` is exact.
- **Gaps to fix for a proof**:
  1. **Not certified / unsafe truncation direction**: `lap17.py` uses uncertified adaptive quadrature (`mp.quad`) and a Riemann grid (`np.linspace`), not interval arithmetic. Moreover, truncating the integral of the *nonnegative* integrand $N^4/D^3$ to $[-a_8 - 40, a_8 + 40]$ *underestimates* $\Delta_{x^4}$, which is the **wrong direction** for proving $\Delta_{x^4} < 0$.
  2. **Clean exact/certified fix (also ideal for Lean 4)**: For Laplace noise $e^{-|y-x_i|/b}$, the exponent is affine in $y$ on every interval not containing an atom!
     - On $y \ge a_8 = 14.876$, $e^{-|y-x_i|/b} = e^{-y/b} e^{x_i/b}$, so $\mu(y) \equiv \mu_+$ is **constant**! Thus the entire tail integral is exact in closed form:
       $$2 \int_{a_8}^\infty \frac{N(y)^4}{D(y)^3}\,dy = \mu_+^4 e^{-a_8/b} \sum_i W_i e^{x_i/b},$$
       and the omitted tail beyond $a_8 + 40$ is rigorously $\le a_8^4 e^{-40\sqrt{2}} < 1.4 \times 10^{-20}$ (completely negligible).
     - Even better, on each of the 16 bounded inter-atom intervals $[x_k, x_{k+1}]$, $D(y) = A_k e^{-y/b} + B_k e^{y/b}$ and $N(y) = C_k e^{-y/b} + E_k e^{y/b}$. Substituting $t = e^{y/b}$ gives
       $$\int_{x_k}^{x_{k+1}} \frac{N(y)^4}{D(y)^3}\,dy = b \int_{e^{x_k/b}}^{e^{x_{k+1}/b}} \frac{(C_k + E_k t^2)^4}{t^2 (A_k + B_k t^2)^3}\,dt,$$
       which has an **elementary closed-form antiderivative** (rational function plus $\arctan$), or can be rigorously upper-bounded with dyadic interval arithmetic on $[-a_8, a_8]$ plus the exact closed-form tails!
  3. **Editorial contradiction**: `proof-gauss.md` line 147 (*"Whether symmetric log-concave noise (uniform, Laplace) suffices for $x^4$ is not settled here."*) directly contradicts the Laplace counterexample section starting immediately on line 149. Remove or revise line 147.

---

### Literature Check (Known Ingredients vs. Novelty)

- **Known building blocks**:
  - **Bregman Bayes risk / optimality of $\mathbb{E}[X\mid Y]$**: The Pythagorean identity $\mathbb{E}[D_f(X, m(Y))] = \mathbb{E}[D_f(X, \mu(Y))] + \mathbb{E}[D_f(\mu(Y), m(Y))]$ (Step 2) is the theorem of Banerjee, Guo, and Wang (2005), *"On the optimality of conditional expectation as a Bregman predictor"*, *IEEE Trans. Inform. Theory* 51(7), 2664–2669.
  - **SURE + total positivity / variation diminishing**: Combining Stein's lemma (Stein 1981, *Ann. Statist.* 9(6), 1135–1151) with Karlin's variation-diminishing property of the Gaussian kernel (Schoenberg 1951; Karlin 1968, *Total Positivity*, Ch. 5; Brown, Johnstone, and MacGibbon 1981, *JASA* 76, 824–832) to sign-certify a Gaussian risk difference is a classical decision-theoretic method.
  - **$\mu'(y) = \mathrm{Var}(X\mid Y = y)$**: Standard consequence of Tweedie's formula for the Gaussian location family (Robbins 1956; Efron 2011).
- **Specific results**:
  - I am not aware of a prior published proof of **Theorem A** ($\mathbb{E}X^4 - \mathbb{E}\mu(Y)^4 < 6\sigma^2\mathbb{E}X^2 + 3\sigma^4$ for all $X \in L^4$ under Gaussian noise, or the quartic-Bregman minimax shrinkage estimator $m(y) = 2y^3(y^2-1)/(2y^4+1)$ dominating $Y$ by $> 6$), nor of the **Laplace counterexample** showing symmetric log-concave noise fails for $x^4$.
  - **Theorem B** ($\mathbb{E}e^{c\mu(Y)} \ge e^{-c^2\sigma^2/2}\mathbb{E}e^{cX}$) is short enough that it could conceivably exist in MGF/Gaussian-channel notes, though I know no specific published reference for it.

