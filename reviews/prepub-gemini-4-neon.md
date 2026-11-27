# gemini (355 s)

## Overall verdict: **PUBLISH AFTER FIXES**

The mathematics, every checked numerical counterexample, and the Lean 4 / Mathlib formalization are sound and faithful to MathOverflow 451543. There are **no mathematical or Lean soundness blockers**. However, the package is not ready to mint as-is because `BUILD-LOG.txt` is still an interim cached replay, `NOTE.md` / `README.md` already refer to completed pre-publication reviews not yet in `REVIEW-RESPONSES.md`, and there are a handful of small technical-prose and metadata inaccuracies to tighten first.

---

## Verdicts by item

### 1. Mathematics — **FIX** (proofs and numbers are correct; two minor expository inaccuracies)

- **Counterexamples for $f(x) = x^4$ (`NOTE.md` §2.1, `code/examples.py`, `code/examples.out`) — all verified exact by hand:**
  - **(a) Three-atom coupling:** Probabilities $1/3 + 1/6 + 1/2 = 1$; $E[Y\mid X=0] = 2(-1/6+1/6)=0$, $E[Y\mid X=1]=1$; $\mu(-1/2)=0$, $\mu(1)=(1/2)/(2/3)=3/4$. $EX^4 = 1/2$, $EY^4 = 1/48 + 2/3 = 11/16$, $E\mu(Y)^4 = (2/3)(81/256) = 27/128$. $\text{LHS} = 37/128 > \text{RHS} = 3/16 = 24/128$. Matches family $C(0, 1, 1/3)$, and $E(Y-\mu(Y))^2 = (1/3)(1/4)+(2/3)(1/16) = 1/8$.
  - **(b) Independent noise, asymmetric:** $EZ = (-1/100)(99/100)+(99/100)(1/100)=0$. $Y$ takes $-1/100, 99/100, 199/100$ with probabilities $891/1000, 108/1000, 1/1000$; $\mu$ takes $0, 99/108 = 11/12, 1$. $E\mu(Y)^4 = (108/1000)(14641/20736) + 1/1000 = 14833/192000$, giving $\text{LHS} = 1/10 - 14833/192000 = 4367/192000 \approx 0.022745$. $EY^4 = (891 + 108\cdot 96059601 + 1568239201)/10^{11} = 11942677/10^8$, giving $\text{RHS} = 1942677/10^8 \approx 0.019427 < \text{LHS}$.
  - **(c) Independent noise, symmetric:** $P(Y=\pm 2)=1/2000$, $P(Y=\pm 1) = (1/20)(49/50) + (9/10)(1/100) = 58/1000$, $P(Y=0)=883/1000$; $\mu(\pm 1)=\pm 49/58$, $\mu(\pm 2)=\pm 1$, $\mu(0)=0$. $EY^4 = 2(16/2000) + 2(58/1000) = 132/1000$, so $\text{RHS} = 32/1000 = 4/125 = 0.032$. $E\mu(Y)^4 = 1/1000 + 49^4/(500\cdot 58^3) = (97556 + 5764801)/97556000 = 5862357/97556000$, giving $\text{LHS} = 3893243/97556000 \approx 0.039908 > \text{RHS}$.
- **Theorem 1 and Theorem 2 proofs (`NOTE.md` §§3.1–3.6) — sound:**
  - **§3.1:** Valid for $X, Y \in L^2$ (note $\mu(Y) \in L^2$ by conditional Jensen, so $E[Y\mu(Y)]$ is finite and equals $E[XY] = EX^2$).
  - **§3.3 (Family $C$):** Martingale check, distinctness of $Y$-atoms ($-h/(1-\varepsilon)\ne 0$), $\mu(b)=b-\varepsilon h/(1+\varepsilon)$, formula for $\Delta(\varepsilon)$, and $\Delta'(0) = T(a,b)$ using only differentiability at $a$ and $b$ are all exact.
  - **§3.3 (Independent $(q,\varepsilon)$ family):** $EZ=0$, three distinct $Y$-atoms spaced by $h$, middle mass $W = (1-q)\varepsilon + q(1-\varepsilon)$ with $W(0)=q>0$, $\mu(Y_2) = b - (1-q)\varepsilon h/W$, and $\Delta'(0) = (1-q)\cdot 2T(a,b) + q[f(2b-a)-f(b)-h f'(b)]$ are all exact. The order of limits ($\varepsilon \to 0^+$ at fixed $q\in(0,1)$, then $q \to 0^+$) is necessary and handled correctly.
  - **§3.4 (Step 2):** $(e-c)f'(d) = (e-d)f'(c) + (d-c)f'(e)$ follows cleanly from adding $(T)$ on $(c,d),(d,e)$ and subtracting $(c,e)$; taking $c=0, e=1$ makes $f'$ affine, and $(T)$ on $(0,t)$ yields the exact quadratic formula.
  - **§3.5 (Step 3):** $E(Y-\mu(Y))^2 = 1/8$ for coupling (a) and $1$ for $X\equiv 0, Z=\pm 1$ are exact.
  - **§3.6 (Step 4):** Shift invariance, linearity of $\Delta_f$ in $f$, FTC differentiability of $F_\delta$, Lagrange quadratic interpolation through $\{-1,0,1\}$, and the $\delta \to 0^+$ limit are all rigorous.
- **Remark 6.1 (no regularity needed) — sound:** For $X \equiv x_0 = (1-\lambda)u + \lambda v$ and $Z \in \{u-x_0, v-x_0\}$ with weights $(1-\lambda, \lambda)$, $EZ=0$, $\mu(Y)=x_0$ on every positive-mass $Y$-atom (including degenerate cases $u=v$ or $\lambda\in\{0,1\}$), so $\text{LHS}=0$ and (1) becomes $(1-\lambda)f(u)+\lambda f(v) \ge f((1-\lambda)u+\lambda v)$.
- **Remark 6.2 ($x\log x$ on $(0,\infty)$ and Hu–Wang) — arithmetic and locality argument are sound:**
  - For $C(2, 1, 1/10)$: atoms $(1,1)$ w.p. $1/2$, $(2,1)$ w.p. $1/20$, $(2,19/9)$ w.p. $9/20$, $\mu(1)=12/11$, $\mu(19/9)=2$, all in $[1, 19/9] \subset (0,\infty)$. Direct hand calculation gives $\text{LHS} = \frac{1}{10}\log 2 - \frac{3}{5}\log(12/11) \approx 0.01710789$ and $\text{RHS} = \frac{19}{20}\log(1+1/18) - \frac{1}{20}\log 2 \approx 0.01670650$, so $\Delta_f \approx -4.014 \times 10^{-4} < 0$, matching `code/examples.out` (the $\varepsilon$ term $\approx -3.97\times 10^{-3}$ and $\varepsilon^2$ term $+3.75\times 10^{-3}$ nearly cancel, leaving $-4.014\times 10^{-4}$).
  - The locality argument on any open interval $I$ for differentiable $f$ is valid: for $a\ne b \in I$, $a - \varepsilon h/(1-\varepsilon) \in I$ for small $\varepsilon>0$ and $\mu(b)$ lies between $a$ and $b$, hence in $I$.
- **Fixes needed in prose:**
  1. **`NOTE.md` §3.2 (and `REVIEW-RESPONSES.md` row 1):** The sentence *"The couplings below make the first term small: $o(\varepsilon)$ for family C when $f$ is $C^1$, and $O(q\varepsilon)$ for the independent family, which disappears in the limit $q \to 0$"* is inaccurate for the independent family. At fixed $\varepsilon > 0$ as $q \to 0$, the atom $Y_1 = a - \varepsilon h$ has weight $(1-q)(1-\varepsilon)$ and contributes $(1-q)(1-\varepsilon)D_f(a, a-\varepsilon h) = \Theta(\varepsilon^2)$, which is **not** $O(q\varepsilon)$ and does not vanish as $q \to 0$. What actually holds (for $f \in C^1$, at fixed $q > 0$ as $\varepsilon \to 0$) is $E D_f(\mu(Y), Y) = q\varepsilon D_f(b, 2b-a) + o_q(\varepsilon)$, so $\lim_{\varepsilon\to 0^+} \varepsilon^{-1} E D_f(\mu(Y), Y) = q D_f(b, 2b-a) = O(q)$, which disappears when $q \to 0$ *after* $\varepsilon \to 0$. Fix §3.2 to state this accurately and match the order-of-limits remark in §3.3.
  2. **`NOTE.md` Remark 6.2:** *"Convexity of $J_f$ is a property of one random variable at a time"* is misleading: convexity of $W \mapsto J_f(W)$ relates a convex combination of *two* random variables ($J_f(\lambda W_1 + (1-\lambda) W_2) \le \lambda J_f(W_1) + (1-\lambda) J_f(W_2)$), which is why the rest of the sentence notes *"because $X$ is not $(Y + \mu(Y))/2$ in general."* Reword to clarify that convexity of $J_f$ acts on linear combinations of random variables rather than on a martingale/reverse-martingale chain.

---

### 2. Statement faithfulness — **OK**

- **`IsLaw`, `IsMart`, `mu`, `lhs`, `rhs`, `Comparison`, `IndepComparison` (`MO451543.lean` lines 25–47, 540–544):**
  - Quantifying over `(n : ℕ)` and `(x y w : Fin n → ℝ)` with `IsLaw w` and `IsMart x y w` captures every finitely supported coupling on $\mathbb{R}^2$ with $E[Y\mid X]=X$. Repeated atoms combine additively in `IsMart`, `mu`, `lhs`, and `rhs`, so allowing repeats does not distort the law.
  - `IndepComparison` on `Fin n × Fin m` with product weights `p k.1 * r k.2` and `∑ j, r j * z j = 0` faithfully expresses finitely supported independent additive noise $Y = X + Z$, $EZ = 0$. `mu` filters over all `(i, j)` with `a i + z j = y₀`, properly pooling distinct pairs that produce the same $Y$-value.
- **Junk values & edge cases:**
  - On a $Y$-fibre of total weight $0$, Lean's `0 / 0 = 0` gives `mu = 0`, which is harmless because `w i ≥ 0` forces every atom in that fibre to have `w i = 0`, multiplying the term in `lhs` by `0`. Zero-weight atoms in positive-weight fibres contribute `0` to both numerator and denominator of `mu` and to `lhs`/`rhs`.
  - `n = 0` (or `m = 0`) is excluded by `IsLaw` (`0 ≠ 1`).
  - Hypotheses are non-vacuous (witnessed by `not_comparison_pow_four`, `not_indepComparison_pow_four`, and the `→` directions of the `iff` theorems).
- **Regularity hypotheses:** `ConvexOn ℝ Set.univ f` matches the MO question verbatim.
- **`Check.lean` definition pinning:**
  - `Check.lean` restates Theorems 1 and 2 with `Comparison`, `IndepComparison`, `IsLaw`, `IsMart`, `lhs`, and `rhs` expanded into explicit finite sums, and pins `mu` by `rfl` on both `Fin n` (lines 85–87) and `Fin n × Fin m` (lines 89–91), plus `IsLaw`, `IsMart`, `Comparison`, and `IndepComparison` by `Iff.rfl` (lines 93–107). Together these completely pin all custom definitions without hiding anything behind opaque abstractions.

---

### 3. Soundness hygiene — **FIX**

- **Lean source files (`MO451543.lean`, `Check.lean`):** Clean. No `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `partial`, `opaque`, `csimp`, or suspicious meta/option hacks appear anywhere in either file. (Only trivial dead bindings like unused `set m` in `rhs_sub_lhs_quadratic` and unused `d1, d5` in `ifam_psi`.)
- **Axiom coverage (`Check.lean` lines 110–118):** All 9 main theorems (`pow_four_in_class`, `not_comparison_pow_four`, `pow_four_not_quadratic`, `not_indepComparison_pow_four`, `comparison_iff`, `comparison_iff_of_continuous`, `comparison_iff_of_convex`, `indepComparison_iff_of_continuous`, `indepComparison_iff_of_convex`) are checked with `#print axioms` and depend only on `[propext, Classical.choice, Quot.sound]`. Helper theorems (`lhs_c`, `rhs_c`, `rhs_sub_lhs_quadratic`, `comparison_of_quadratic`, `indepComparison_of_quadratic`) are transitively covered.
- **Fix needed:**
  1. **`BUILD-LOG.txt`:** Currently contains an **interim cached replay** (`Build log (interim for review: lake build replaying the cached build of the current sources; the published file will be a from-scratch rebuild)` with `Replayed MO451543` and `Replayed Check`), contradicting `README.md` §§2, 5 and `REVIEW-RESPONSES.md` row 11 (*"`BUILD-LOG.txt` records a clean build"*). Replace `BUILD-LOG.txt` with a genuine from-scratch build log of `MO451543` and `Check` before release. Also verify that `lean-toolchain` and `lake-manifest.json` (not attached in this review bundle) match Lean `v4.36.0` and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` as stated in `lakefile.toml` and `README.md` §2.

---

### 4. Claims vs code — **FIX**

The major boundaries (finite couplings vs general $L^2$ sufficiency, Remark 6.1 paper-only, Theorem 1 differentiable/continuous/convex vs Theorem 2 continuous/convex, explicit independent examples in Python rather than Lean) are honestly separated, with four minor mismatches to fix:

1. **Pre-publication review claims out of sync (`NOTE.md` §7, `README.md` §§5–6, `REVIEW-RESPONSES.md`):** `NOTE.md` §7 already states in the past tense that Astra 6.2 and Gemini 4 Neon *"later reviewed this package before publication. All found the counterexamples and both theorems correct. Their reports and our responses are in `reviews/` and `REVIEW-RESPONSES.md`."* Currently `REVIEW-RESPONSES.md` only covers the earlier math reviews. Update `reviews/` and `REVIEW-RESPONSES.md` with the actual pre-publication reports and responses, and ensure `NOTE.md` §7 reflects the actual verdicts after fixes.
2. **Exact-arithmetic overstatement (`README.md` §2):** Claims *"`code/examples.py` checks every explicit example in exact rational arithmetic."* In fact, `code/examples.py` (lines 45–53) checks the Remark 6.2 $x \log x$ example in floating point (`math.log`). Reword to *"checks every rational example in exact rational arithmetic (and the `x log x` example in floating point)."* (`NOTE.md` §2.1 is already accurate since §2.1 only lists the $x^4$ examples.)
3. **"Unfolds every definition" phrasing (`README.md` §3, `NOTE.md` §5, `.zenodo.json`):** `Check.lean` unfolds `Comparison`, `IndepComparison`, `IsLaw`, `IsMart`, `lhs`, and `rhs` inline in the Theorem 1 and 2 `example`s, but keeps `mu` folded inside those two `example`s and pins `mu` separately by `rfl` on lines 85–91. Either reword to *"unfolds every definition except `mu`, which it pins by `rfl` on both `Fin n` and `Fin n × Fin m`"*, or inline `mu` in the two `example`s.
4. **Minor ambiguity on $x^4$ independent witness (`.zenodo.json`):** `.zenodo.json` states both the three-atom and the $(9/10, 99/100)$ independent-noise $x^4$ counterexamples and then says *"Machine-checked in Lean 4 ...: the x^4 counterexample"*, which could be read as formalizing the explicit $(9/10, 99/100)$ witness in Lean. Clarify that Lean explicitly verifies the three-atom witness and proves failure under independent noise via Theorem 2 (with explicit independent witnesses checked in Python).

*(Scope note: `code/run_all.sh`, `code/three_atom_family.py`, `code/indep_family.py`, `lean-toolchain`, `lake-manifest.json`, and `reviews/*` were not attached, so they could not be inspected.)*

---

### 5. Novelty wording and credits — **OK**

- **"New as far as we have searched" (`README.md` §4, `NOTE.md` §7, `.zenodo.json`):** Appropriately scoped and hedged, with explicit search venues and date (27 November 2026).
- **Literature attributions:**
  - Banerjee–Guo–Wang (2005) properly credited for the Bregman Pythagorean identity, with the distinction from the present result clearly stated.
  - "Symmetric Bregman $\Rightarrow$ quadratic" appropriately described as folklore and attributed to Nielsen–Nock (2009) only as stating it as known.
  - Haruki (1979), Aczél (1985), and Sahoo–Riedel (1998) transparently cited as unread background without claiming they solve $(T)$ directly.
  - Hu–Wang (`arXiv:2610.33786`) and Chafaï (2004) appropriately distinguished; Remark 6.2 clearly explains both the half-line separation and the exact sense in which neither characterization implies the other on $\mathbb{R}$.
  - Guy Blanc properly credited for MO 451543 (CC BY-SA 4.0), the $x^2$ proof, and the $|x|$ counterexample.
- **AI disclosure (`README.md` §6, `NOTE.md` §§7–8, `CITATION.cff`, `.zenodo.json`):** Clear, specific, and candid about Claude Code authorship, Gemini 4 Neon / Fable brainstorm contributions, automated reviews, and human direction/responsibility.
- **Non-blocking checks to run externally before release:**
  - Verify Guy Blanc's numeric MathOverflow user ID `509354` in `Check.lean` line 7 (not present in `MO451543-question.txt`).
  - Verify the external bibliographic metadata of `arXiv:2610.33786` (author first names `Lilian Hu, Ruodu Wang` in `CITATION.cff`, and Prop. 1 / Thm. 6 in `NOTE.md` §7) and DOIs, as these cannot be checked offline.

---

### 6. Metadata (`CITATION.cff`, `.zenodo.json`) — **FIX**

Metadata is closely aligned with `README.md` and `NOTE.md` across title, author/affiliation, version (`1.0.0`), date (`2026-11-27`), license (`Apache-2.0`), keywords, Lean version (`v4.36.0`), axioms, exact fractions, and the 4 primary references / `related_identifiers`. Minor fixes:

1. **`CITATION.cff` line 26:** `authors: [{name: Guy Blanc}]` uses the CFF 1.2.0 *entity* field (`name`) rather than the *person* fields `{family-names: Blanc, given-names: Guy}`. Switch to person fields (and optionally add `year: 2023`) to match the other three references.
2. **`.zenodo.json` `description`:** Apply the two wording clarifications from Item 4 (clarify that only the three-atom $x^4$ witness is explicit in Lean while independent-noise failure is derived from Theorem 2, and that `Check.lean` unfolds all definitions except `mu`, which it pins by `rfl`).
3. **`CITATION.cff` `abstract` (optional):** Briefly note the Gemini 4 Neon / Fable brainstorm contributions to match `.zenodo.json`, `README.md`, and `NOTE.md`.

---

## Concrete fix checklist before publication

1. **Replace `BUILD-LOG.txt`** with a genuine from-scratch clean `lake build` log (removing the "interim for review" header and `Replayed` lines).
2. **Update `reviews/` and `REVIEW-RESPONSES.md`** with the actual pre-publication reviews and responses, and align `NOTE.md` §7 with their actual outcomes.
3. **Fix `NOTE.md` §3.2** (and `REVIEW-RESPONSES.md` row 1): replace `"O(qε) for the independent family, which disappears in the limit q → 0"` with the accurate statement that for $f \in C^1$ at fixed $q > 0$, $E D_f(\mu(Y), Y) = q\varepsilon D_f(b, 2b-a) + o_q(\varepsilon)$ as $\varepsilon \to 0$, so its $\varepsilon$-derivative at $0$ is $O(q)$ and vanishes as $q \to 0$.
4. **Tighten `NOTE.md` Remark 6.2:** reword *"property of one random variable at a time"* to reflect convexity on linear combinations of two random variables.
5. **Tighten `README.md` §2:** qualify `code/examples.py` as checking every rational example in exact rational arithmetic and the `x log x` remark in floating point.
6. **Tighten `README.md` §3, `NOTE.md` §5, and `.zenodo.json`:** clarify that `Check.lean` unfolds every definition inline except `mu` (which it pins by `rfl` on `Fin n` and `Fin n × Fin m`), and in `.zenodo.json` clarify that the three-atom $x^4$ witness is explicit in Lean while independent-noise failure is derived from Theorem 2.
7. **Fix `CITATION.cff` line 26:** change `{name: Guy Blanc}` to `{family-names: Blanc, given-names: Guy}` (and optionally add `year: 2023` and the brainstorm credit).

