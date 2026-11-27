# astra (153 s)

**Overall verdict: PUBLISH AFTER FIXES.** Both finite-coupling characterizations are correct, all three \(x^4\) counterexamples check out, and the Lean definitions faithfully express the finite problem. The release blocker is the build evidence. The supplied log records a **cached replay on Lean v4.36.0**, while the stated CI target is **Lean v4.33.1 / Mathlib `0df444a`**. There is also a nonuniform asymptotic estimate in the paper and an unsupported claim about the relation to Hu–Wang.

I reviewed the pasted sources by reasoning only. I did not run Lean or Python, consult the cited papers, or independently reproduce the novelty search.

| Item | Verdict | Finding |
|---|---|---|
| 1. Mathematics | **FIX** | The examples, both theorem proofs, and Remark 6.1 are correct. Qualify the independent-family estimate in §3.2 and narrow the conclusion of Remark 6.2. |
| 2. Statement faithfulness | **OK** | The finite sums, quantifiers, product law, and treatment of null fibres have the intended meanings. `Check.lean` pins the definitions in stages. |
| 3. Soundness hygiene | **BLOCKER** | The nine reported axiom sets are acceptable. The supplied evidence does not establish a clean build or compatibility with the required CI pin. |
| 4. Claims versus code | **FIX** | Correct the clean-build, exact-arithmetic, regularity, and atom-count wording. Distinguish the independent existence theorem from the two numerical witnesses in the release abstracts. |
| 5. Novelty and credits | **FIX** | The qualified novelty claim and AI disclosure are appropriate. Remove “neither theorem implies the other” and state the scope of the Hu–Wang comparison. |
| 6. Metadata | **FIX** | The release identity and main results agree. Carry the corrections about formalization, prior work, and build provenance into the metadata. |

### 1. Mathematics

**All numbers in the three \(x^4\) examples agree.** The following entries are in increasing order of \(Y\). They reproduce `NOTE.md:48–71` and `code/examples.out:1–12`.

| Example | Law of \(Y\) | Corresponding \(\mu\) | LHS | RHS |
|---|---|---|---:|---:|
| (a) | \(-1/2,1\) with masses \(1/3,2/3\) | \(0,3/4\) | \(37/128\) | \(3/16=24/128\) |
| (b) | \(-1/100,99/100,199/100\) with masses \(891/1000,108/1000,1/1000\) | \(0,11/12,1\) | \(4367/192000\) | \(1942677/10^8\) |
| (c) | \(-2,-1,0,1,2\) with masses \(1/2000,58/1000,883/1000,58/1000,1/2000\) | \(-1,-49/58,0,49/58,1\) | \(3893243/97556000\) | \(4/125\) |

In (a), the two contributions to the unnormalized conditional first moment of \(Y\) at \(X=0\) are \(-1/6\) and \(1/6\). The fourth moments of \(X,Y,\mu(Y)\) are \(1/2,11/16,27/128\). The identification with \(C(0,1,1/3)\) is exact.

In (b), the noise mean is zero and the middle fibre collects masses \(9/1000\) and \(99/1000\), giving \(99/108=11/12\). In particular,
\[
E\mu(Y)^4=\frac{108}{1000}\left(\frac{11}{12}\right)^4+\frac1{1000},
\qquad
EY^4=\frac{891+108\cdot99^4+199^4}{1000\cdot100^4}.
\]
Subtracting from or subtracting \(EX^4=1/10\), respectively, gives the stated slacks. In (c), the \(Y=1\) fibre collects \(9/1000\) from \(X=0\) and \(49/1000\) from \(X=1\). Symmetry gives the negative fibre and \(\mu(0)=0\). Here \(EY^4=33/250\) and \(E\mu(Y)^4=1/1000+(116/1000)(49/58)^4\). The displayed decimals for (b) and (c) round correctly.

**Theorem proofs.**

- **Sufficiency, `NOTE.md:75–80`.** Square integrability justifies both conditional-expectation identities and gives \(\mu(Y)\in L^2\). Thus \(E[Y\mu(Y)]=E[XY]=EX^2\). The affine terms cancel and \(\Delta_f=\alpha E[(Y-\mu(Y))^2]\). This applies to square-integrable couplings **satisfying \(E[Y\mid X]=X\)**. Retain that qualification wherever the sufficiency claim stands alone.
- **Family C, `NOTE.md:102–123`.** The \(X=a\) row has conditional mean \(a\), the two \(Y\)-values differ by \(-h/(1-\varepsilon)\) in the stated order, and the merged fibre has mean \(b-\varepsilon h/(1+\varepsilon)\). In the displayed expression for \(\Delta\), the two shifted arguments each have derivative \(-h\) at zero. Their terms contribute \(-hf'(a)/2\) and \(-hf'(b)/2\), giving exactly \(T(a,b)\). Positivity on the right of zero gives the required derivative inequality.
- **Independent family, `NOTE.md:125–143`.** The product law gives the three stated \(Y\)-masses. The middle conditional mean has derivative \(-(1-q)h/q\) at \(\varepsilon=0\). Keeping \(q>0\) fixed gives
  \[
  \partial_\varepsilon\Delta(q,0)
  =2(1-q)T(a,b)+q\{f(2b-a)-f(b)-hf'(b)\}.
  \]
  The expression on the right has limit \(2T(a,b)\) as \(q\downarrow0\). `psi_hasDerivAt` and `itrap_nonneg` implement that order. Reversing \(a,b\) gives the opposite sign, including when \(h<0\). The diagonal identity is immediate.
- **Steps 2 and 3, `NOTE.md:147–161`.** Adding the two trapezoid equations and subtracting the third gives \((e-c)f'(d)=(e-d)f'(c)+(d-c)f'(e)\) for unordered triples as well. Thus \(c=0,e=1\) determines \(f'(d)\) even outside \([0,1]\). Substitution into the original identity gives the displayed quadratic. The sign witnesses give \((1/3)(1/2)^2+(2/3)(1/4)^2=1/8\) and \(1\), respectively. Both force \(\alpha\ge0\).
- **Averaging, `NOTE.md:163–185`.** For independent noise, translate \(X\) by \(s\) and keep \(Z\) fixed. The conditional mean translates on every positive-mass fibre. Finite summation commutes with the integral, and continuity gives the needed interval integrability. The primitive formula makes \(F_\delta\) differentiable and gives pointwise convergence. Interpolation uses only the four pointwise limits at \(t,-1,0,1\), so there is no unproved convergence of derivatives or uniformity assumption.
- **Remark 6.1, `NOTE.md:241–248`.** The constant-\(X\) test gives Jensen’s inequality for **every real** \(\lambda\in[0,1]\). This proves full convexity with no measurability or boundedness assumption. Endpoints and coincident support points cause no problem.

**Fix the heuristic in `NOTE.md:84–98` and `REVIEW-RESPONSES.md`, row 1.** The Bregman decomposition and the sign of \(2T\) are correct. The \(O(q\varepsilon)\) wording can be read as a joint bound, and that bound is false even for \(f(t)=t^2\). Take \(a=0,b=1,q=\varepsilon=t\). The middle fibre alone contributes
\[
2t(1-t)(1-t-1/2)^2\sim t/2
\]
to \(E D_f(\mu(Y),Y)\), while \(q\varepsilon=t^2\). A precise replacement, for \(C^1\) convex \(f\), is
\[
\lim_{\varepsilon\downarrow0}\frac{E D_f(\mu(Y),Y)}{\varepsilon}
=qD_f(b,2b-a)\qquad(0<q<1).
\]
The coefficient then vanishes as \(q\downarrow0\). The family-C \(o(\varepsilon)\) statement under \(C^1\) is fine. In the same paragraph, the nonnegative Bregman term can **offset a negative asymmetry term**. The current “make up for a nonnegative term” wording reverses their roles.

**Remark 6.2, `NOTE.md:250–263`.** The equal-mean rewrite in terms of \(J_f\), the convex-order chain, and the open-interval family-C argument are correct. The positive-half-line example also works. Its masses are \(9/20,1/20,1/2\), and the merged mean is \(12/11\). The floating-point sign can be replaced by the exact certificate
\[
20\Delta_f=\log\!\left(\frac{19^{19}12^{12}}{9^{19}11^{12}2^{22}}\right)<0,
\]
where the sign is an integer comparison. This agrees with `code/examples.out:27–28`. Convexity of the entropy functional here also follows from joint convexity of \(u\log(u/v)\), applied with \(u=W\) and \(v=EW\). The example therefore establishes a specific direction of failure on \((0,\infty)\): convexity of \(J_f\) does not imply (1).

### 2. Statement faithfulness

`MO451543.lean:28–48` defines the conditional mean by grouping equal **values** of \(Y\), and the martingale condition by grouping equal **values** of \(X\). Consequently, splitting one atom into several indices preserves both definitions. Every finite joint law can be enumerated on some `Fin n`. Nonnegativity implies that a fibre of total weight zero consists entirely of zero-weight indices. Its `mu = 0/0 = 0` contributes nothing, and its martingale equation is \(0=0\). An empty index type cannot satisfy normalization. A one-point law already witnesses satisfiability.

`MO451543.lean`, at `IndepComparison`, `prod_law`, and `prod_mart`, uses precisely the product weights \(p_i r_j\), the constraint \(\sum_j r_jz_j=0\), and the observed value \(a_i+z_j\). In particular, the conditional mean pools collisions \(a_i+z_j=a_{i'}+z_{j'}\). This is essential for Theorem 2. Enumerating the two marginal supports represents every finite independent pair.

`Check.lean:49–78,82–106` pins the advertised statements **in stages**. The convex restatements retain the name `mu`. Two separate `rfl` examples pin its quotient on both index types, and the `Iff.rfl` examples pin the law, martingale and comparison predicates, including the orientation of the slacks. This is a genuine definitional cross-check. Replace “with every definition unfolded” with “with explicit finite sums and separate definitional checks for `mu`.” The check imports the original proof, as expected for a statement check.

### 3. Soundness hygiene and the release blocker

`Check.lean:110–118` prints the axioms for all five characterization theorems, both quartic failure results, `pow_four_in_class`, and `pow_four_not_quadratic`. `BUILD-LOG.txt:8–16` reports exactly `propext`, `Classical.choice`, and `Quot.sound` for each. I see no `sorry`, `admit`, added axiom, `native_decide`, or suspicious implementation hook in the pasted proof. The use of ordinary `by decide` for even exponents is benign. The module-system warning is unrelated to soundness.

The decisive discrepancy is in **`BUILD-LOG.txt:1–7`**. Its first line calls the log interim, and the two proof modules are explicitly marked `Replayed`. `lakefile.toml:4–8` pins Mathlib `fc4f59e577…`. `README.md:34–45` identifies Lean v4.36.0 and calls this a clean build. `REVIEW-RESPONSES.md`, row 11, makes the same clean-build claim. None of these supplies a build on the required v4.33.1 / `0df444a` pair.

**Release fix:** build both package modules from source on the stated CI pair, capture the actual toolchain and full Mathlib revision with the nine axiom reports, and resolve any compatibility failures before tagging. If the standalone release also retains its v4.36 pin, identify the two builds separately. A fresh v4.36 log alone would still leave CI compatibility unverified. Also, `#print axioms` reports dependencies. If CI is described as *enforcing* the allowlist, its check must reject an extra axiom.

### 4. Claims versus code

The core division of credit between paper and Lean is accurate in `NOTE.md:196–237`. The three-atom witness has concrete Lean proofs `lhs_c` and `rhs_c`. The independent failure theorem in `Check.lean:33–45` follows by evaluating a purported quadratic at \(0,1,-1,2\) and applying Theorem 2. Neither independent numerical witness is instantiated in that proof. General square-integrable sufficiency and the arbitrary-\(f\) extension are correctly marked paper-only.

Four wording fixes remain beyond the build correction:

- `README.md:47–48` and `code/examples.py:1` say **every** explicit example is checked in exact rational arithmetic. The half-line computation explicitly converts to `float` and calls `math.log`. Say “all three quartic examples use exact rational arithmetic,” or add the integer sign check above.
- `README.md` §3 calls differentiability and continuity “weaker hypotheses” relative to convexity. Continuity is weaker for real-valued convex functions on \(\mathbb R\). Differentiability and convexity are incomparable. Say “versions assuming differentiability or continuity.”
- `README.md:28–30` and `.zenodo.json:10` describe “two- and three-atom couplings.” The independent test has **four positive joint atoms** for interior \(q,\varepsilon\), two atoms in each input law, and three observed \(Y\)-values. Say “a three-atom joint law and a product of two two-point laws.”
- `README.md:25–26` and the release abstracts should say “every square-integrable **martingale** coupling.” Also use “polynomial of degree at most two with nonnegative quadratic coefficient” at the first headline-level occurrence of “quadratic,” so affine and constant solutions are explicit.

### 5. Novelty, attribution, and disclosure

`NOTE.md` §7 appropriately limits novelty to what the authors found in specified searches. Guy Blanc’s quadratic argument and independent Rademacher counterexample match the supplied question. The note credits the conditional Bregman identity to Banerjee–Guo–Wang, describes symmetric Bregman rigidity as folklore recorded by Nielsen–Nock, and discloses the extent of its reading of Haruki, Aczél, and Sahoo–Riedel. None of that wording claims discovery of those ingredients. The AI disclosure in `README.md` §6 and `NOTE.md` §§7–8 adequately distinguishes proof and text generation, brainstorming, automated review, and human responsibility.

**Remove “neither theorem implies the other”** from `README.md` §4, `NOTE.md` §§6.2 and 7, and `.zenodo.json:10`. If the two quoted characterizations apply on a common real-line class, their predicates are equivalent there through the same quadratic class. Observing that \(X\) need not be \((Y+\mu(Y))/2\) rules out one proposed direct application of convexity. It does not prove logical non-implication. The half-line example establishes only the direction identified above.

A defensible replacement is: “Hu and Wang characterize convexity of the functional \(W\mapsto J_f(W)\). We characterize a comparison along a martingale coupling. On their common real-line domain both characterizations select convex quadratics. On the positive half-line \(x\log x\) has a convex Jensen-gap functional and fails our comparison.” Specify Hu–Wang’s actual domain and hypotheses when quoting their proposition. The supplied package does not include that paper, so I cannot independently certify its proposition number, scope, or priority from the attachment.

### 6. Metadata

`CITATION.cff:3–21` and `.zenodo.json:2–11` agree on the release title, author, affiliation, software status, version, and core theorem scope. The Zenodo description correctly gives the general witness and its slacks. Its proximity to the explicit independent witness makes “the \(x^4\) counterexample” ambiguous in the machine-checked inventory. Use the same sentence in both abstracts: **“Lean proves the explicit three-atom violation and the existence of an independent-noise violation. The two displayed independent quartic examples are verified by exact rational arithmetic in Python.”**

Update the Zenodo description’s atom count, `Check.lean` description, and Hu–Wang sentence, and make the version claims match the final build evidence. In `CITATION.cff`, the reference to Guy Blanc uses `name: Guy Blanc` while the other individual authors use personal-name fields. Use `family-names: Blanc` and `given-names: Guy` for consistent citation rendering.

The mathematical results are ready for publication. The outstanding release condition is an actual target-CI build of the reviewed sources, accompanied by the corrections above.

