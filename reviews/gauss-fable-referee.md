# Fable: referee report on the first draft of the Gaussian follow-up (`proof-gauss.md`), 27 November 2026

Unedited report; see REVIEW-RESPONSES.md, part v1.1.

**Verdict: both theorems and the corollary are correct.** I found no mathematical error in the proof chain; the only wrong item is one reported numeric (x²F at x = 50), which the proof does not use. Everything below was checked by hand, no tools.

| # | Item | Verdict |
|---|---|---|
| 1 | Step 1 rewrite and scaling | CORRECT |
| 2 | Step 2 Bregman/Bayes identity, integrability | CORRECT |
| 3 | Step 3 Stein risk formula and closed form H = Q/(2y⁴+1)⁴ | CORRECT (all 8 coefficients of Q recomputed) |
| 4(i) | Sign pattern of Q and H | CORRECT (the odd "(1/2)⁷ + Σ" form is valid) |
| 4(ii) | Variation diminishing | CORRECT (hypotheses met) |
| 4(iii) | F(0) < 0 | CORRECT in sign, but computer-assisted; my coarse hand Simpson gives about −0.12 |
| 4(iv) | x²F(x) → −8 | Proof CORRECT; the reported value at x = 50 is WRONG |
| 4(v) | 5-point sign argument | CORRECT |
| 5 | Strictness | CORRECT (one line worth adding) |
| 6 | Theorem B, including integrability | CORRECT |
| 7 | \|x\| counterexample | CORRECT |
| 8 | Corollary C | CORRECT, but moment hypotheses are unstated |

## What I checked

- **Step 1.** E(X+Z)⁴ = EX⁴ + 6EX² + 3, and Δ scales as σ⁴ under the normalisation.
- **Step 2.** 3m⁴ − 4m³μ + μ⁴ = (m−μ)²(3m² + 2mμ + μ²) = (m−μ)²(2m² + (m+μ)²) expands correctly. E[μ³X] = Eμ⁴, and Hölder (L^{4/3} against L⁴) covers m³X and μ³X.
- **Step 3, risk formula.** −4x·m³ = −4Y·m³ + 4Z·m³, and Stein turns the last term into 12m²m′. Substituting x⁴ = EY⁴ − 6x² − 3 and 12x² = E[12Y² − 12] gives exactly the stated H. The bound |m(y)| ≤ |y| + 2 holds (the correction term peaks near 1.02).
- **Step 3, closed form.** With u = y², d = 2u²+1 and m = y·n, n = 2u(u−1)/d:
  - 3m⁴ − 4ym³ + y⁴ = u²(n−1)²(3n²+2n+1) = u²(2u+1)²(24u⁴ − 32u³ + 20u² − 4u + 1)/d⁴.
  - m′ = 2u(2u³+2u²+5u−3)/d², so 12m²m′ = 96u⁴(u−1)²(2u³+2u²+5u−3)/d⁴.
  - Adding (6−12u)d⁴, the u⁹ and u⁸ terms cancel and the rest is −128u⁷ − 888u⁶ + 800u⁵ − 136u⁴ − 96u³ + 49u² − 12u + 6, which is Q.
  - H(0) = 6 and y²H → −8. Independently, m = y − 1/y + β/y³ gives H ~ −(20+24β)/y², and here β = −1/2.
- **4(i).** Positivity and monotonicity of Q:
  - The Bernstein coefficients of Q on [0, ½] are 6, 5.143, 4.869, 4.836, 4.457, 4.095, 4.268, 1.875, all positive (and all above 1/128, so the write-up's γ_k are positive too).
  - The derivatives Q^(k)(½) for k = 1..7 are −33.5, −431, −5208, −48624, −304320, −961920, −645120, all negative. So Q is strictly decreasing on [½, ∞) and has exactly one positive root.
  - A Taylor estimate puts the root at u₀ ≈ 0.5423, consistent with the claim.
- **4(ii).** H is bounded and continuous with S⁻(H) = 2, the integral converges absolutely, and the Gaussian kernel is strictly totally positive (TP₃ already suffices). So S⁻(F) ≤ 2.
- **4(v).** The five points carry strict signs −, +, −, +, −, which is 4 sign changes. F(0) < 0 is genuinely needed: without it the pattern −, +, +, − has only 2.
- **4(iv).** The split and dominated convergence are fine; the complement uses sup|H|, not sup|y²H|.
- **Step 5.** The cubic 2u³+2u²+5u−3 is increasing and equals −0.85 at u = 0.36, so m′ < 0 on 0 < |y| < 0.6. μ is nondecreasing, so m − μ is strictly decreasing there and has at most one zero.
- **Theorem B.** W = 1 + c²σ² − cσZ and e^a·W = e^{cX} × (function of Z) is a product of independent integrable variables, so the pull-out step is legitimate. With t = cσ, E[e^{tZ}(1 + t² − tZ)] = e^{t²/2}, giving e^{−s}Ee^{cX}. Then Δ ≥ (e^{s/2} − e^{−s/2})²·Ee^{cX}.
- **Counterexample.** μ = tanh Y, E|μ| = E[X sgn Y] = 2Φ(1) − 1, and Δ = 2φ(1) − 4(1 − Φ(1)) = 0.4839414 − 0.6346210 = −0.1506796.
- **Corollary C.** f″ ≥ 0 iff c ≥ 3b²/8, and (x + b/4)⁴ reproduces the x³ and x² coefficients. The quadratic case is E(X−μ)² ≤ σ².

## Issues and fixes

1. **Wrong numeric at x = 50 (does not affect the proof).** From H = −8/y² − 55.5/y⁴ + 66/y⁶ + … and the Gaussian moments, x²F(x) = −8 − 79.5/x² − 609/x⁴ + …. This gives −8.2026 at x = 20, matching the write-up, but −8.0319 at x = 50, not −8.0401. The reported value corresponds to x ≈ 44.5. Fix: re-run that entry; it is either a typo or a quadrature error.

2. **F(0) < 0 is the single computer-assisted link.** The whole theorem hinges on it, and the margin is moderate (positive lobe about +0.53, negative about −0.65). My 13-point hand Simpson estimate gives F(0) ≈ −0.12, the same sign and rough size as the claimed −0.1441. Fix: say explicitly that Theorem A is computer-assisted at this step, and state that the Darboux sum is over [0, 4] and doubled.

3. **4(i) presentation.** The "(1/2)⁷ + Σγ_k…" form looks like a typo, though it is valid. Fix: use the plain Bernstein form, or list the γ_k. Listing the seven negative Taylor coefficients of Q at ½ would make the monotonicity claim checkable by a reader.

4. **4(ii) wording.** Fix: state that sign changes are counted as S⁻ (zeros ignored) and that the integral converges absolutely.

5. **Strictness, one missing line.** Fix: add that 2m² + (m+μ)² = 0 forces m = μ = 0, so the integrand is positive wherever m ≠ μ. A remark that differentiating μ under the integral is justified by the Gaussian kernel would also help.

6. **Corollary C hypotheses.** Fix: state the moment conditions (EX² < ∞ for quadratics, EX⁴ < ∞ for quartics, Ee^{cX} < ∞ with E|X| < ∞ for exponentials). Say that "cone" means finite nonnegative combinations; infinite mixtures need an extra integrability argument.

7. **Remarks sections (not part of the proof).**
   - The prior dx/|x| is not locally integrable at 0, so its marginal is infinite and the "generalized Bayes estimator" is only formal. The value β = −2 is correct for the tail expansion; a truncated prior would make it rigorous.
   - For x^{2k}, I get the σ⁴ coefficient ≥ k(2k−1)(k−2)(2k−3)·EX^{2k−4}, which is k(2k−1)/2 times the stated bound. Positivity for k ≥ 3 is unaffected; check the normalisation.
   - The expansion Δ ~ 6σ⁴J(log X) checks out formally: the coefficient is 6(E[X²s²] − 1), which equals 6J(log X).
   - "Any valid estimator must have m ~ y − 1/y" and the minimax equivalence are heuristic as written and should be labelled so.
