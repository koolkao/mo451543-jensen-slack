# Fable: re-check of the fixed proof (NOTE-gaussian.md v1.1 draft), 27 November 2026

Unedited report; see REVIEW-RESPONSES.md, part v1.1.

# Referee re-check: NOTE-gaussian.md v1.1 (MO 451543 Gaussian follow-up)

The mathematics of Theorems A and B, Corollary C and both contrasts is correct. I found no remaining gap in the proofs; what remains are two reproducibility defects and a few wording overclaims.

Everything below was recomputed by hand; nothing was run or compiled. `Check.lean`, `risk_check.py`, `e2e_random.py` and `laplace73.txt` were not attached, so claims about them are unverified. I cite declarations and statements by name because the paste carries no line numbers.

| # | Item | Verdict |
|---|---|---|
| 1 | Lemma 2 | CORRECT |
| 2 | Lemma 3 (identity, bounds, numbers) | CORRECT, one wording nit |
| 3 | `f0_rational.py` | CORRECT as a certificate, display nits |
| 4 | `f0_interval.py` | Sound; `.out` is stale (FIXABLE) |
| 5 | `laplace_cert.py` | Maths CORRECT; default node count does not reproduce the stated bound (FIXABLE) |
| 6 | Step 4 and strictness | CORRECT |
| 7 | Theorem B, Corollary C | CORRECT |
| 8 | Lean vs §6 | Statements match; two wording overclaims (FIXABLE); CI compile unverified |
| 9 | Remaining overclaims | Five small ones (FIXABLE) |

## 1. Lemma 2: CORRECT

- **Representation.** φ(x−y) = φ(y)e^{xy−x²/2}, and evenness of H turns e^{xy} into cosh(xy), so F(x) = 2e^{−x²/2}∫₀^∞ Hφ cosh(xy) dy. At x = 0 this gives F(0) = 2∫₀^∞ Hφ, which is what the last line uses.
- **Integrability.** H is bounded (H = Q(y²)/(2y⁴+1)⁴, degree 14 over 16) and φ(y)cosh(xy) is integrable.
- **Pointwise sign.** H > 0 and cosh(xy) ≤ cosh(xr) for |y| < r; H < 0 and the reverse for |y| > r; zero at |y| = r. This matches `cosh_comparison`.
- **Strictness.** A continuous integrable function that is ≤ 0 and < 0 on (0, r) has negative integral. This needs only x ≠ 0 and r > 0, and `exists_root` gives r > 0.
- **Derivation of H.** I rechecked it: E[y⁴ − 12y² + 6] at y = x+Z is x⁴ − 6x² − 3, the Stein term is 4·3m²m′, and m′ matches `dm`.
- **Lemma 1 numbers.** Q(1/2) = 15/8, Q(1) = −405, Q′(1/2) = −67/2; the Taylor coefficients 431/2, 868, 2026, 2536, 1336, 128 match the stated derivatives; the count of 28 terms is right.

## 2. Lemma 3: CORRECT

- **Identity.** The constants in `H_decomp` sum to −3 + 9 = 6, E[Z⁴ − 12Z² + 9] = 0, and 4E[g′] − 4E[Zg] = 0 for g = m³. So F(0) = 3(E m(Z)⁴ − 1).
- **Centre.** m² = u(1−u)²·4u²/(2u²+1)² with u = y². Expanding (1−3u)²(4−3u) gives 4 − 27u + 54u² − 27u³, which is 27(4/27 − u(1−u)²). And (2u²+1)² − 8u² = (2u²−1)². So m² ≤ 2/27 and m⁴ ≤ 4/729.
- **Tails.** m = (y − 1/y)·2y⁴/(2y⁴+1) is right, and so is the T_c numerator.
  - T_{7/50}(9/4) ≈ 11739.445 − 10856.583 = 882.862, which equals 2892961853/3276800. The actual difference at |y| = 3/2 is about 0.1514 > 0.14.
  - T_{29/50}(4) = 81·137345 − 9.28·1185921 = 119598.12 = 2989953/25.
  - Leading coefficients 32 − 16c are 744/25 and 568/25, as in the Lean lemmas.
- **Gaussian moments on [1, ∞).** I rederived each: p + q, 4p + 3q, p − q (from d(−φ/y) = φ/y² + φ) and q/3 (from d(−φ/(3y³)) = φ/y⁴ + φ/(3y²)).
- **The formula.** (y − 1/y)⁴ = y⁴ − 4y² + 6 − 4y⁻² + y⁻⁴ integrates to −4p + 28q/3; doubled, 56q/3 − 8p ≈ 1.0257989439.
- **Final number.** 0.0037458957 + 1.0257989439 − 0.0123359794 − 0.0263901530 = 0.9908187072, so F(0) ≤ −0.02754. Without the two tail corrections the bound is 1.0295 > 1, so they are needed.
- **Nit.** "They give E m(Z)⁴ ≤ 0.99081870714" does not follow from the 10-digit enclosures printed in the note; those give 0.9908187087. The figure comes from the script's tighter internal enclosures. Fix: write "the script's enclosures (which contain those above) give …" or quote 0.99081871.

## 3. `f0_rational.py`: CORRECT as a certificate

- **Bracketing.** The atan terms decrease for 0 < x ≤ 1. The e^{−x} terms are non-increasing for x ≤ 1. For I(t) the term ratio t²(2k+1)/(2(k+1)(2k+3)) is largest at k = 0, where it is t²/6 ≤ 2/3 for t ≤ 2. The `fact` variable is k!.
- **Machin directions.** PI_LO = 16a_lo − 4b_hi and PI_HI = 16a_hi − 4b_lo are right.
- **Square roots.** s_lo² ≤ 2π_lo and s_hi² ≥ 2π_hi, so C_LO = 1/s_hi ≤ c ≤ 1/s_lo = C_HI. The enclosure is asserted in the code.
- **Directions in B.** Pc_hi, q_hi, p_lo, P152_lo and P2_lo each point the right way, and so do Dabs_hi and Dabs_lo.
- **Decisions.** Both are exact Fraction comparisons.

Nits:
- `fl()` rounds to nearest, so "CERTIFIED: E m(Z)^4 < 0.990818707135" may be off in the last printed digit. Print a ceiling instead, e.g. `Fr(math.ceil(B*10**12), 10**12)`.
- The bracketing preconditions (0 < x ≤ 1, 0 < t ≤ 2) sit in docstrings; add asserts.
- Machin's formula and the series are assumed, which is acceptable; say so.
- Contrast 1 prints "−0.1506795667…", but the value is −0.15067956668754, so the truncated digits are −0.1506795666….

## 4. `f0_interval.py`: sound now; output file stale (FIXABLE)

- **Soundness.** h = 2⁻¹¹ is exact and asserted. Each cell is `[i, i+1]*h`, and the interval product encloses the range of Hφ on the true cell, so `tot.b` ≥ the upper Darboux sum ≥ ∫₀⁴ Hφ. Dropping |y| > 4 is safe because H(1) = −5 and `H_sign` give H ≤ 0 there. The cell-width bug is gone.
- **Plausibility of the gap.** The bound −0.12927 sits 0.0148 above the true −0.14407. The pure Darboux error is about 0.002; the rest is Horner dependency in U at large coefficients. That is consistent.
- **Defect.** `f0_interval.out` was not produced by the attached script. It has two header lines ("upper Darboux bound on F(0) over [-4, 4] …" and "CERTIFIED (interval arithmetic): F(0) <= [−0.1292…, −0.1292…]"). The script prints one line, "CERTIFIED (interval arithmetic, cells 2^-11 on [-4, 4]): F(0) <= −0.129274448027 < 0". Regenerate the `.out`.
- **Other checks.** The split 2.145170 − 2.289238 = −0.144068 is consistent. I rederived the asymptotic: H = −8/y² − 55.5/y⁴ + 66/y⁶ + …, which gives −8 − 79.5/x² − 609/x⁴.
- **Remark (ii).** "By dominated convergence" needs its dominator stated: |H| ≤ C/(1+y²) and x² ≤ 2(x+Z)² + 2Z².

## 5. `laplace_cert.py`: maths CORRECT; reproducibility FIXABLE

- **Convexity.** With g = Dμ⁴, g″ = D″μ⁴ + 8D′μ³μ′ + 12Dμ²μ′² + 4Dμ³μ″. From N″ = N/b² and N = μD, μ″D + 2μ′D′ = 0, so 4Dμ³μ″ = −8D′μ³μ′ and the cross terms cancel. Hence g″ = g/b² + 12Dμ²μ′² ≥ 0 on each inter-atom interval, and the trapezoid sum is an upper bound.
- **Exterior.** Beyond ±M, g is proportional to e^{−|y|/b}, so the integral is b·g(M); the code line matches.
- **Δ formula.** E Z² = 2b² = 1, E Z⁴ = 24b⁴ = 6, and odd moments vanish.
- **Hand arithmetic.** The weights sum to 1.00000. E X² ≈ 3.64923 and E X⁴ ≈ 199.0963. 21.895410 + 6 + 171.132999 − 199.096291 = −0.067882.
- **Directions.** Only `up.b` and `Dup.b` are used, and both are upper endpoints.
- **Defect.** The note says 1000 nodes per unit, but the script default is `npu = 200`. The `.out` figures (gap of 3·10⁻⁵ to the computed value) are consistent with 1000. By h² scaling, the default would give about −0.0671. That is still negative, but it does not certify the "Δ < −0.0678" stated in Contrast 2. Fix: make the default 1000, or give the exact command in the note and the `.out`.
- **Nits.** `open('laplace73.txt')` depends on the working directory. The printed bounds are rounded to nearest; the note's 171.13300 and −0.06788 are safely outward.

## 6. Step 4 and strictness: CORRECT

- **Algebra.** 3m⁴ − 4m³μ + μ⁴ = (m−μ)²(3m² + 2mμ + μ²) expands correctly, and E D(X, μ) = E X⁴ − E μ⁴.
- **Integrability.** Fubini holds under E X⁴ < ∞ with |m| ≤ |y|. Stein applies because m′ is bounded (`dm` → 1).
- **Strictness.** Δ = −E F(X) + E[gap], and F is continuous, bounded and < 0 everywhere, so E F(X) < 0 for every law of X.
- **Scaling.** The σ-reduction is right. Degenerate X checks out: Δ = 6σ²x₀² + 3σ⁴.

## 7. Theorem B and Corollary C: CORRECT

**Theorem B.**
- W = 1 + c²σ² − cσZ, and the pull-out property is justified by integrability of W and e^aW.
- E[e^{tZ}(1 + t² − tZ)] = e^{t²/2}, so the constant is e^{−s}.
- Δ ≥ (e^s + e^{−s} − 2)E e^{cX} = 4sinh²(c²σ²/4)E e^{cX}.
- The optimal shift (d/dv of e^{−v}(1 + v − t²) vanishes at v = t²) and the sharpness ratio are right. "Sharp" holds as an infimum that is not attained.

**Corollary C.**
- The translation identity Δ_f(X + a) = Δ_{f(·+a)}(X) is right.
- Δ_{x²} = σ² − E(X−μ)² = E(Y−μ)² checks, using E[σZ(X−μ)] = −E(X−μ)².
- The quartic decomposition and the condition γ ≥ 3β²/(8α) are right.
- The strictness clause and the all-terms moment hypotheses are stated correctly.
- Cosmetic: the statement uses (x − a)⁴ and the proof (x + a)⁴.

## 8. Lean vs §6: statements match; two wording fixes

Every declaration in the table exists and states what the note says. `m`, `dm`, `Q` and `H` agree with the note. `exists_root` is exactly Lemma 1. The hypotheses of the tail and central lemmas (9/4 ≤ y², 4 ≤ y², y² ≤ 1) match the split used.

Fixes:
- `bregman_gap` exports only nonnegativity; the factorization is internal. Either export it as a lemma or change the table and Step 2 to say "nonnegativity".
- The cosh lemmas are conditional on an abstract r. They join `exists_root` only in `Check.lean`, which I could not see.
- "Every algebraic identity and pointwise inequality machine-checked" is too strong; say "those listed in the table". Not in Lean:
  - the 56q/3 − 8p expansion;
  - m = y − y(2y²+1)/(2y⁴+1);
  - boundedness of m′ and H;
  - strictness of e^s + e^{−s} > 2;
  - the Corollary C algebra;
  - the g″ formula.

**CI risk (not verified).** The file uses `push Not`, `HasDerivAt.fun_pow`, `pow_le_one₀` and `div_le_iff₀`. These are recent names. Confirm the file compiles on the pinned v4.33.1 / mathlib 0df444a, not only on the local v4.36.

## 9. Remaining overclaims (all FIXABLE)

1. Contrast 2's "< −0.0678 (certified)" holds only with the 1000-node run (item 5).
2. `f0_interval.out` does not match its script (item 4).
3. The "every identity machine-checked" sentence and the `bregman_gap` wording (item 8).
4. §8 calls E D(Y, X) "the risk of the observation itself", but the next parenthesis correctly gives the risk of the estimator Y as 6σ²x² + 9σ⁴. E D(Y, X) is the reversed divergence E f(Y) − E f(X); reword it.
5. Lemma 3 and Contrast 1 digit nits (items 2 and 3).

