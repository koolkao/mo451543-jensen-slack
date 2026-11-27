# astra (100 s)

**The quartic counterexample and both characterization theorems are CORRECT.** The supplied manuscript has two missing setup sentences, one in a numerical example and one in the proof of Theorem 2. Both are recoverable from the displayed formulas. The Lean statements faithfully express the finite theorems. The supplied files do not establish the reported CI or axiom-check results.

Line numbers below refer to the pasted files.

### Counterexamples

| Claim | Verdict | Exact check |
|---|---|---|
| Three-atom quartic example, `proof-clean.md` lines 36–43 | **CORRECT** | The weighted sum of \(Y\) on \(X=0\) is \(-1/6+1/6=0\). On \(Y=1\), \(\mu=(1/2)/(2/3)=3/4\). Thus \(Ef(X)=1/2\), \(Ef(\mu)=27/128\), and \(Ef(Y)=11/16\). LHS \(=37/128\), RHS \(=24/128\), and \(\Delta=-13/128\). Since \(f''(t)=12t^2\) is convex, this refutes the hunch as stated. |
| Asymmetric independent quartic example, lines 45–49 | **FIXABLE GAP** | Line 45 starts mid-sentence. Restore \(P(X=0)=9/10,\ P(X=1)=1/10\), with \(X,Z\) independent. The three \(Y\)-masses in increasing order are \(891,108,1\) divided by \(1000\). The middle posterior mean is \(99/108=11/12\). The claimed LHS \(4367/192000\) and RHS \(1942677/10^8\) are exact. |
| Symmetric independent quartic example, lines 51–53 | **CORRECT** | \(P(Y=1)=58/1000\) and \(\mu(1)=49/58\), with the opposite mean at \(-1\). Thus LHS \(=1/10-1/1000-(116/1000)(49/58)^4=3893243/97556000\). Independence and symmetry give RHS \(=6(1/10)(1/50)+1/50=4/125\). |

### Theorem 1

**Necessity — CORRECT.** In `proof-clean.md` lines 69–97, the posterior at \(Y=b\) is \((b+\varepsilon a)/(1+\varepsilon)\). The two moving arguments in the displayed slack both have derivative \(-h\) at zero. Differentiating gives exactly
\[
\Delta'(0+)=f(b)-f(a)-\tfrac h2\bigl(f'(a)+f'(b)\bigr)=T(a,b).
\]
Since \(\Delta(0)=0\), nonnegativity gives \(T(a,b)\ge0\). Swapping the endpoints is legitimate even when \(h<0\), and reverses the sign of \(T\). This proves the trapezoid identity.

The three-point algebra in lines 99–103 is exact. In particular, taking \(c=0,\ e=1,\ d=t\) gives the affine formula for \(f'(t)\) **for every real \(t\)**. The averaging argument in lines 110–123 also works. Translation preserves each coupling class, the slack is a finite linear combination of function values, and the average of a continuous \(f\) over \([t,t+\delta]\) is differentiable in \(t\). The displayed interpolation formula recovers each averaged quadratic from its values at \(-1,0,1\), so pointwise convergence at those points and at \(t\) suffices. The alternative one-sided derivative argument in lines 125–127 should specify \(c<d\) for its displayed bounds.

**Sufficiency and the \(L^2\) extension — CORRECT.** The two conditional-mean identities give \(E[Y\mu(Y)]=E[YX]=E[X^2]\). The affine terms cancel, so \(\Delta_f=\alpha E[(Y-\mu(Y))^2]\). All products are integrable under the stated \(L^2\) hypothesis. The sign test in lines 107–108 is also exact. In the three-atom example the squared residual has expectation \(1/12+1/24=1/8\).

There is a strengthening at line 153, which ends mid-sentence. **Both finite characterizations hold for arbitrary \(f:\mathbb R\to\mathbb R\) without an initial regularity hypothesis.** Take \(Y\) on \(u,v\) with arbitrary probabilities \(1-\lambda,\lambda\), set \(X=EY\) constant, and put \(Z=Y-X\). This is already an independent centered-noise coupling. Its LHS is zero, so (1) gives the full convexity inequality for every real \(\lambda\in[0,1]\). The convex theorem then applies directly.

### Theorem 2

**Theorem CORRECT. Proof presentation has a FIXABLE GAP at `proof-clean.md` line 86.** Restore the independent laws
\[
P(X=a)=1-q,\quad P(X=b)=q,\qquad
P(Z=-\varepsilon h)=1-\varepsilon,\quad
P(Z=(1-\varepsilon)h)=\varepsilon .
\]
The middle \(Y\)-atom receives masses \((1-q)\varepsilon\) from \(X=a\) and \(q(1-\varepsilon)\) from \(X=b\). This gives precisely the posterior in line 89. At fixed \(q>0\), differentiating the slack gives
\[
2(1-q)T(a,b)+q\bigl[f(2b-a)-f(b)-h f'(b)\bigr].
\]
The order of operations in lines 90–95 is valid and matters. The middle mass at \(\varepsilon=0\) is \(q>0\), so its posterior can be differentiated there. Only **after** taking this derivative does one send \(q\downarrow0\). The bracket is independent of \(q\), leaving \(2T(a,b)\ge0\). Endpoint reversal and the rest of Theorem 1 now apply. The square identity supplies the converse.

### Lean faithfulness and scope

**Finite statements — CORRECT.** `Check451543.lean` lines 13–24 and 55–60 give the normalized nonnegative law, the martingale condition on every \(X\)-fibre, the conditional mean on each \(Y\)-fibre, and the expected differences in the correct order. Repeated atom labels are correctly aggregated. Lean's value for division by zero on a null fibre is harmless because all its weights vanish. Lines 32–40 encode independent marginal laws by product weights and impose centering on \(Z\). These quantifiers cover every finitely supported independent pair, including pairs for which several sums \(a_i+z_j\) coincide.

**Verification claims — unverified from the supplied text.** Lines 8–10 pin the quartic failure and the actual iterated derivative. They do not pin the particular three-atom witness or either numerical independent example. Lines 46–53 pin the differentiable and continuous variants with the stated hypotheses. The general \(L^2\) result is a paper result, as the manuscript acknowledges. The `#print axioms` commands at lines 26–29 and 42–43 come without output and omit `pow_four_in_class`. With the imported proof file and CI output absent, I cannot certify compilation on v4.33.1 / `0df444a`, the absence of `sorry`, or the claimed axiom lists.

### Bregman interpretation

**Bregman identity — CORRECT for differentiable \(f\) in the finite setting.** Conditioning on \(Y\) gives \(E D_f(X,Y)=E D_f(X,\mu)+E D_f(\mu,Y)\), which yields the sign and argument order in `proof-clean.md` lines 57–65. Banerjee, Guo and Wang (2005) is a relevant reference for conditional expectation as a Bregman predictor. Symmetry of the scalar Bregman divergence yields exactly the displayed trapezoid equation. I cannot confirm a prior source for the more specific implication from the universal slack inequality to that symmetry, especially under the independent-noise restriction. I would leave priority open.

[Omitted from this public copy: a passage about a remark in an earlier draft on a question outside this package; see REVIEW-RESPONSES.md.]

