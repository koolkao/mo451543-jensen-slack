# gemini (339 s)

## Summary Verdicts

| Claim / Component | Verdict | Core Finding |
|---|---|---|
| Counterexample 1 (3-atom general coupling, $f(x)=x^4$) | **CORRECT** | Every number and condition checks out exactly. |
| Counterexample 2 (asymmetric independent noise, $f(x)=x^4$) | **FIXABLE GAP** | Prose drops the line defining $X$; with the uniquely implied $P(X=0)=9/10,\,P(X=1)=1/10$, all fractions are exact. |
| Counterexample 3 (symmetric independent noise, $f(x)=x^4$) | **CORRECT** | Exact arithmetic checks out to the last digit ($\text{LHS}=3893243/97556000 > \text{RHS}=4/125$). |
| Theorem 1 (finite martingale couplings $\iff$ convex quadratic) | **CORRECT** | Both directions and all four steps (including averaging and the alternative convex-only route) are valid. In fact, the regularity hypothesis (convex/continuous) is **redundant** (see below). |
| Theorem 2 (independent additive noise $\iff$ convex quadratic) | **FIXABLE GAP** | Proof math is completely sound, but `proof-clean.md` drops the line defining $X$ and the first atom of $Z$. |
| Remarks (midpoint convexity, editorial; one further remark omitted from this public copy, see REVIEW-RESPONSES.md) | **FIXABLE GAP** | midpoint-convexity bullet is truncated mid-sentence and misses full convexity; stray truncated line at end of file. |
| Lean statements (`Check451543.lean`) | **CORRECT** | Faithful to the finite-coupling claims, with two minor audit-gate tightenings (`mu` only pinned at `Fin n`, not `Fin n × Fin m`; missing `#print axioms pow_four_in_class`). |

---

## 1. Exact Check of the $f(x)=x^4$ Counterexamples

### 1.1 Three-atom general coupling — **CORRECT**
Atoms $(0,-1/2)$ w.p. $1/3$, $(0,1)$ w.p. $1/6$, $(1,1)$ w.p. $1/2$:
- Valid law: weights $\ge 0$, sum $1/3+1/6+1/2=1$.
- Martingale: on $X=0$, $\frac{1}{3}(-\frac12)+\frac{1}{6}(1)=0=0\cdot\frac12$; on $X=1$, $\frac12(1)=1\cdot\frac12$.
- $\mu$: $\mu(-1/2)=0$; on $Y=1$ (weight $1/6+1/2=2/3$), $\mu(1)=\frac{1/2}{2/3}=\frac34$.
- $\mathbb{E}[X^4]=\frac12$, $\mathbb{E}[\mu(Y)^4]=\frac23(\frac34)^4=\frac{27}{128}$, so $\text{LHS}=\frac12-\frac{27}{128}=\frac{37}{128}$.
- $\mathbb{E}[Y^4]=\frac13(\frac{1}{16})+\frac23=\frac{11}{16}$, so $\text{RHS}=\frac{11}{16}-\frac12=\frac{3}{16}=\frac{24}{128}$.
- $\Delta_f = -\frac{13}{128} < 0$. Also $\mathbb{E}[(Y-\mu(Y))^2]=\frac13(\frac14)+\frac23(\frac{1}{16})=\frac18$, matching Step 3.

### 1.2 Asymmetric independent additive noise — **FIXABLE GAP (dropped text)**
In `proof-clean.md` (`Explicit counterexamples`, immediately after `Lean: not_comparison_pow_four`), the sentence starts mid-clause:
> `independent of X with Z = -1/100 w.p. 99/100 and Z = 99/100 w.p. 1/100, so E Z = 0.`

The specification of $X$ was dropped. From the $Y$-atoms $\{-1/100,\,99/100,\,199/100\}$ and $\mu(99/100)=11/12$, the law of $X$ is uniquely forced to be $P(X=0)=9/10$, $P(X=1)=1/10$ (checking: $\frac{99p}{99p+(1-p)}=11/12 \iff p=1/10$). Under this law:
- $P(Y=-1/100)=\frac{891}{1000}$, $P(Y=99/100)=\frac{108}{1000}$, $P(Y=199/100)=\frac{1}{1000}$; $\mu=0,\frac{11}{12},1$.
- $\mathbb{E}[\mu(Y)^4]=\frac{108}{1000}\frac{11^4}{12^4}+\frac{1}{1000}=\frac{14641+192}{192000}=\frac{14833}{192000}$, so $\text{LHS}=\frac{1}{10}-\frac{14833}{192000}=\frac{4367}{192000}\approx 0.022745$.
- Since $\mathbb{E}[Z]=0$, $\mathbb{E}[X]=\mathbb{E}[X^2]=\frac{1}{10}$, $\mathbb{E}[Z^2]=\frac{99}{10^4}$, $\mathbb{E}[Z^3]=\frac{970200}{10^8}$, $\mathbb{E}[Z^4]=\frac{99(1+99^3)}{10^{10}}=\frac{960597}{10^8}$:
  $$\text{RHS}=6\mathbb{E}[X^2]\mathbb{E}[Z^2]+4\mathbb{E}[X]\mathbb{E}[Z^3]+\mathbb{E}[Z^4]=\frac{594000+388080+960597}{10^8}=\frac{1942677}{10^8}\approx 0.019427.$$
All numbers are exact; only the missing sentence defining $X$ needs to be restored.

### 1.3 Symmetric independent additive noise — **CORRECT**
$X,Z\in\{-1,0,1\}$ independent, $P(X=\pm 1)=\frac{1}{20}$, $P(Z=\pm 1)=\frac{1}{100}$:
- By symmetry, odd moments vanish, $\mathbb{E}[X^2]=\mathbb{E}[X^4]=\frac{1}{10}$, $\mathbb{E}[Z^2]=\mathbb{E}[Z^4]=\frac{1}{50}$.
- $\text{RHS}=6(\frac{1}{10})(\frac{1}{50})+\frac{1}{50}=\frac{16}{500}=\frac{4}{125}=0.032$.
- $P(Y=\pm 2)=\frac{1}{2000}$ with $\mu(\pm 2)=\pm 1$; $P(Y=\pm 1)=\frac{98+18}{2000}=\frac{116}{2000}$ with $\mu(\pm 1)=\pm\frac{98}{116}=\pm\frac{49}{58}$; $\mu(0)=0$.
- $\mathbb{E}[\mu(Y)^4]=\frac{1}{1000}+\frac{116}{1000}\frac{49^4}{58^4}=\frac{1}{1000}+\frac{5764801}{500\cdot 58^3}=\frac{97556+5764801}{97556000}=\frac{5862357}{97556000}$.
- $\text{LHS}=\frac{1}{10}-\frac{5862357}{97556000}=\frac{3893243}{97556000}\approx 0.039908 > 0.032$. Exact.

---

## 2. Theorem 1 — **CORRECT** (and strengthenable)

- **Sufficiency ($\Leftarrow$)**: For $f(t)=\alpha t^2+\beta t+\gamma$, $\mathbb{E}[Y]=\mathbb{E}[X]=\mathbb{E}[\mu(Y)]$ kills $\beta t+\gamma$. For $X,Y\in L^2$, $\mathbb{E}[XY]=\mathbb{E}[X^2]$ (from $\mathbb{E}[Y\mid X]=X$) and $\mathbb{E}[Y\mu(Y)]=\mathbb{E}[XY]$ (from $\mu(Y)=\mathbb{E}[X\mid Y]$), giving $\Delta_f=\alpha\mathbb{E}[(Y-\mu(Y))^2]\ge 0$. Valid for all square-integrable couplings.
- **Step 1 (family $C(a,b,\varepsilon)$ for differentiable $f$)**:
  - For $a\ne b$, $h=b-a$, $\varepsilon\in(0,1)$, the weights $(1-\varepsilon)/2,\varepsilon/2,1/2$ sum to $1$, $\mathbb{E}[Y\mid X=a]=(1-\varepsilon)(a-\frac{\varepsilon h}{1-\varepsilon})+\varepsilon b=a$, and $y_1-y_2=-h/(1-\varepsilon)\ne 0$.
  - $\mu(y_1)=a$, $\mu(b)=\frac{\varepsilon a+b}{1+\varepsilon}=b-\frac{\varepsilon h}{1+\varepsilon}$.
  - The displayed formula for $\Delta(\varepsilon)$ is exact, $\Delta(0)=0$, and differentiability of $f$ alone (no $C^1$ needed) gives $\Delta'(0)=f(b)-f(a)-\frac{h}{2}(f'(a)+f'(b))=T(a,b)\ge 0$.
  - Swapping $a,b$ gives $T(b,a)=-T(a,b)\ge 0$, hence $(T)$ holds for all $c,d\in\mathbb{R}$.
- **Step 2 ($(T)\implies$ quadratic)**: Adding $(T)$ on $(c,d)$ and $(d,e)$ and subtracting $(c,e)$ yields $(e-c)f'(d)=(e-d)f'(c)+(d-c)f'(e)$ identically. Setting $c=0,e=1$ makes $f'$ affine, and plugging back into $(T)$ on $(0,t)$ yields $f(t)=f(0)+tf'(0)+\frac{t^2}{2}(f'(1)-f'(0))$. Completely elementary and airtight.
- **Step 3 ($\alpha\ge 0$)**: Immediate from any coupling with $\mathbb{E}[(Y-\mu(Y))^2]>0$ (e.g. the 3-atom coupling with value $1/8$, or $X=0, Z=\pm 1$ with value $1$).
- **Step 4 (differentiable $\to$ continuous $\to$ convex)**: Shift invariance $(X,Y)\mapsto(X+s,Y+s)$ preserves `IsMart` and shifts $\mu$ on every positive-weight $Y$-fibre (zero-weight fibres contribute $0$ to the sum, as noted). Linearity of $\Delta_f$ and continuity of $f$ make $F_\delta(t)=\frac{1}{\delta}\int_0^\delta f(t+s)\,ds=(G(t+\delta)-G(t))/\delta$ differentiable and satisfy $(1)$, hence quadratic, hence obeying the $\{-1,0,1\}$ Lagrange quadratic interpolation identity; letting $\delta\to 0^+$ transfers the identity to $f$ via $G'=f$. Convex $f:\mathbb{R}\to\mathbb{R}$ is continuous. Airtight.
- **Alternative Step 4 (one-sided derivatives, convex $f$)**: Verified — for $c<d$, taking $(a,b)=(c,d)$ approaches $c,d$ from the left, giving $\Delta'_{c,d}(0^+)=f(d)-f(c)-\frac{d-c}{2}(D^-f(c)+D^-f(d))\ge 0$; taking $(a,b)=(d,c)$ approaches from the right, giving $\Delta'_{d,c}(0^+)=\frac{d-c}{2}(D^+f(c)+D^+f(d))-(f(d)-f(c))\ge 0$. Minor detail to tighten in prose: the three-point step should fix $c_0<e_0$ in the co-countable differentiability set $S$ (rather than implicitly using $0,1\in S$), after which right-continuity of $D^+f$ extends affineness to all of $\mathbb{R}$.
- **Minor imprecision in the informal Bregman paragraph**: The identity $\Delta_f=\mathbb{E}[D_f(\mu(Y),Y)]+\mathbb{E}[D_f(Y,X)-D_f(X,Y)]$ is exact (and note $D_f(b,a)-D_f(a,b)=2T(a,b)$). However, the heuristic claim that $\mathbb{E}[D_f(\mu(Y),Y)]=o(\varepsilon)$ for family $C$ implicitly needs continuity of $f'$ at $a,b$ (true for convex differentiable $f$, not for an arbitrary differentiable $f$, since $D_f(a,a-t)=t(f'(a)-f'(a-t)+o(1))$). Since the formal proof does not use the Bregman identity, this does not affect correctness.

### Key Missed Strengthening (affects Theorems 1, 2, Remarks, and Lean)
The regularity hypothesis (`convex` / `continuous`) in **both** Theorem 1 and Theorem 2 is completely unnecessary. For **any** function $f:\mathbb{R}\to\mathbb{R}$ (not even assumed measurable), take $u,v\in\mathbb{R}$, $t\in[0,1]$, $x_0=(1-t)u+tv$, and the deterministic-$X$, two-atom-$Z$ coupling:
$$X \equiv x_0, \qquad Z = \begin{cases} u-x_0 & \text{w.p. } 1-t, \\ v-x_0 & \text{w.p. } t. \end{cases}$$
This is in Theorem 2's independent additive noise class ($\mathbb{E}[Z]=0$), has $\mu(Y)\equiv x_0$, so $\text{LHS}=0$ and
$$\text{RHS} = (1-t)f(u) + t f(v) - f((1-t)u+tv) \ge 0.$$
Thus $(1)$ directly implies **full convexity** on $\mathbb{R}$ (not merely midpoint convexity as claimed in the truncated remark!), which automatically implies continuity on $\mathbb{R}$. Hence both characterizations hold unconditionally for all $f:\mathbb{R}\to\mathbb{R}$.

---

## 3. Theorem 2 — **FIXABLE GAP (dropped text; math is CORRECT)**

In `proof-clean.md` (`Step 1`, second family), a line is missing before:
> `and Z = (1 - eps) h w.p. eps, so E Z = 0.`

Reconstructed from the following bullets: $X=a$ w.p. $1-q$, $X=b$ w.p. $q$ ($0<q<1$), independent of $Z=-\varepsilon h$ w.p. $1-\varepsilon$ and $Z=(1-\varepsilon)h$ w.p. $\varepsilon$ ($0<\varepsilon<1$). Checking every detail:
- $Y$-atoms: $a-\varepsilon h$, $b-\varepsilon h$, $2b-a-\varepsilon h$, pairwise separated by $h,h,2h\ne 0$.
- Weights: $(1-q)(1-\varepsilon)$, $W(\varepsilon):=(1-q)\varepsilon+q(1-\varepsilon)>0$, and $q\varepsilon$.
- Conditional means: $\mu=a$, $b-\frac{(1-q)\varepsilon h}{W(\varepsilon)}$, and $b$, matching the text.
- Derivative at $\varepsilon=0$ (using $W(0)=q$, $W'(0)=1-2q$, $m'(0)=-\frac{(1-q)h}{q}$, and only differentiability of $f$):
  - $\frac{d}{d\varepsilon}\big|_0 \mathbb{E}[f(Y)] = -(1-q)f(a)-(1-q)hf'(a)+(1-2q)f(b)-qhf'(b)+qf(2b-a)$.
  - $\frac{d}{d\varepsilon}\big|_0 \mathbb{E}[f(\mu(Y))] = -(1-q)f(a)+(1-2q)f(b)-(1-q)hf'(b)+qf(b)$.
  - Summing (since $\mathbb{E}[f(X)]$ is constant in $\varepsilon$):
    $$\Delta'(0) = (1-q)\big[2(f(b)-f(a))-h(f'(a)+f'(b))\big] + q\big[f(2b-a)-f(b)-hf'(b)\big]$$
    $$= (1-q)\,2T(a,b) + q\big[f(2b-a)-f(b)-hf'(b)\big] \ge 0.$$
- Letting $q\to 0^+$ yields $T(a,b)\ge 0$. Steps 2, 3 ($X=0, Z=\pm 1$), and 4 (shift $(a_i,z_j)\mapsto(a_i+s,z_j)$ preserves `IndepComparison`) all go through verbatim.
- Also verified: every independent-noise product coupling $(a_{k.1}, a_{k.1}+z_{k.2}, p_{k.1}r_{k.2})$ satisfies `IsMart` even when $a$ is non-injective, so convex quadratics satisfy `IndepComparison`.

---

## 4. Remarks & Editorial Defects — **FIXABLE GAP**

1. **Four text-corruption sites in `proof-clean.md`**:
   - Missing definition of $X$ before `independent of X with Z = -1/100...` (Counterexample 2).
   - Missing definition of $X$ and first atom of $Z$ before `and Z = (1 - eps) h w.p. eps...` (Theorem 2 family).
   - Truncated bullet in `Remarks`: `...RHS is a second difference. So for` (also understated: full convexity holds, not just midpoint convexity).
   - Orphan fragment at the very end of `proof-clean.md`: `and for all three counterexamples. Its issues 1-3, 7 and 8 have been fixed in this version.`
2. [Omitted from this public copy: a passage about a remark in an earlier draft on a question outside this package; see REVIEW-RESPONSES.md.]
3. **Unverifiable external claim**: "The asker's $|x|$ counterexample is in this class" cannot be verified from the attached files alone (MO 451543 text is not attached), though standard $|x|$ counterexamples do lie in this class.

---

## 5. Faithfulness of `Check451543.lean` — **CORRECT (with minor audit-gate gaps)**

- **Counterexample (`Check451543.lean:8-10`)**: `¬ Comparison (fun t => t ^ 4)` and `pow_four_in_class` accurately capture convexity of $x^4$, convexity of $12x^2$, and `deriv (deriv (t ↦ t^4)) = (t ↦ 12*t^2)`.
- **Core definitions (`Check451543.lean:22-24, 55-60`)**:
  - `IsLaw`, `IsMart`, `Comparison` are pinned by `Iff.rfl`.
  - Repeated atoms are aggregated properly by `Finset.univ.filter`.
  - Zero-weight fibres cause `mu` to evaluate to `0 / 0 = 0`, which is harmless because every index $i$ in a zero-weight fibre satisfies $w_i=0$ (by `∀ i, 0 ≤ w i`), so its term in the sum is `0`.
  - `IsLaw` forces $n\ge 1$ automatically (since $\sum_{i:\text{Fin }0} w_i = 0 \ne 1$).
- **Theorem 1 & 2 statements (`Check451543.lean:13-19, 32-40, 46-53`)**: Quantifiers, order of quantifiers, `0 ≤ α`, and regularity hypotheses faithfully match the stated theorems. `IndepComparison` is definitionally pinned by the expanded statement of `indepComparison_iff_of_convex` (`lines 32-40`).
- **No overclaim on $L^2$**: `proof-clean.md` explicitly notes that the positive direction for general $L^2$ couplings is not formalized in Lean.
- **Minor audit-gate gaps in `Check451543.lean`** (since `MO451543.lean` is not inspected here):
  1. `mu` is pinned by `rfl` only at `Fin n` (`lines 22-24`), whereas `IndepComparison` (`line 36`) applies `mu` at `Fin n × Fin m`. Pinning `mu` polymorphically for `{ι : Type*} [Fintype ι]` (or also at `Fin n × Fin m`) guarantees the exact same formula is used in Theorem 2.
  2. `#print axioms pow_four_in_class` is omitted (`lines 26-29`), even though `proof-clean.md` says `#print axioms` checks every main theorem.
  3. Pinning `IndepComparison` directly via `Iff.rfl` (matching `Comparison` on `lines 55-56`) and optionally adding `¬ IndepComparison (fun t => t ^ 4)` would make the check symmetric.
  4. As noted in Section 2, the `ConvexOn` / `Continuous` / `Differentiable` hypotheses can be removed altogether in both `MO451543.lean` and `Check451543.lean` via a ~15-line proof that `IndepComparison f → ConvexOn ℝ Set.univ f`.

---

## 6. Is the Result Known?

- **The specific characterization (comparing the two Jensen slacks $\mathbb{E}[f(X)-f(\mathbb{E}[X\mid Y])]\le \mathbb{E}[f(Y)-f(X)]$ across martingale or independent-noise couplings)**: I am not aware of this exact theorem appearing in the published literature prior to MO 451543. Importantly, it does **not** follow trivially from symmetry of Bregman divergences alone, because the inequality contains the extra nonnegative cushion $\mathbb{E}[D_f(\mu(Y),Y)]\ge 0$; the genuine content of Theorems 1 and 2 is constructing martingale / independent-noise couplings where that cushion is asymptotically suppressed ($o(\varepsilon)$ or $O(q\varepsilon)$) relative to the Bregman asymmetry term $\mathbb{E}[D_f(Y,X)-D_f(X,Y)]$.
- **The underlying building blocks are classical** (only citing references I am sure of):
  - **Banerjee, Guo, and Wang (2005)**, *"On the Optimality of Conditional Expectation as a Bregman Predictor"*, *IEEE Trans. Inform. Theory* 51(7), 2664–2669 — establishes the conditional-expectation Bregman Pythagorean identity $\mathbb{E}[D_f(X,Y)]=\mathbb{E}[D_f(X,\mu(Y))]+\mathbb{E}[D_f(\mu(Y),Y)]$ used in the motivation.
  - **Symmetry of Bregman divergences**: in 1D, $D_f(b,a)-D_f(a,b)=2T(a,b)$, so $(T)$ is literally $D_f(a,b)=D_f(b,a)$. That symmetric Bregman divergences arise solely from quadratic generators is standard in the Bregman geometry literature (e.g., **Boissonnat, Nielsen, and Nock (2010)**, *"Bregman Voronoi Diagrams"*, *Discrete Comput. Geom.* 44, 281–307).
  - **The trapezoid functional equation $(T)$**: classically characterizes quadratics — **Aczél (1963)**, *"A mean value property of the derivative of quadratic polynomials—without mean values and derivatives"*, *Math. Mag.* 36, 42–43; and **Sahoo and Riedel (1998)**, *Mean Value Theorems and Functional Equations*, World Scientific, Ch. 2.

