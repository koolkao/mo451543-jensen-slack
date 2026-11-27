# Exact rational check of every explicit example in NOTE.md (Python 3 standard library only); the x log x
# example at the end uses floating point plus an exact integer sign certificate.
# A finite coupling is a dict {(x, y): probability}. We check E[Y | X] = X on every X-fibre,
# compute mu(y) = E[X | Y = y], and print LHS = E[f(X) - f(mu(Y))] and RHS = E[f(Y) - f(X)] of (1).
from fractions import Fraction as F
from collections import defaultdict

def indep(X, Z):
    """Joint law of (X, X + Z) for independent X, Z given as {value: probability}."""
    assert sum(X.values()) == 1 and sum(Z.values()) == 1
    assert sum(z * p for z, p in Z.items()) == 0, "E Z must be 0"
    J = defaultdict(F)
    for x, px in X.items():
        for z, pz in Z.items():
            J[(x, x + z)] += px * pz
    return dict(J)

def slacks(J, f):
    assert all(p >= 0 for p in J.values()) and sum(J.values()) == 1
    for x0 in {x for x, _ in J}:
        assert sum(p * y for (x, y), p in J.items() if x == x0) == x0 * sum(p for (x, _), p in J.items() if x == x0)
    py, sx = defaultdict(F), defaultdict(F)
    for (x, y), p in J.items():
        py[y] += p; sx[y] += p * x
    mu = {y: sx[y] / py[y] for y in py}
    L = sum(p * (f(x) - f(mu[y])) for (x, y), p in J.items())
    R = sum(p * (f(y) - f(x)) for (x, y), p in J.items())
    return mu, L, R

def report(name, J, f):
    mu, L, R = slacks(J, f)
    print(f'{name}\n  P(Y=y): ' + ', '.join(f'{y}: {sum(p for (_, yy), p in J.items() if yy == y)}' for y in sorted(mu)))
    print('  mu:     ' + ', '.join(f'{y}: {mu[y]}' for y in sorted(mu)))
    print(f'  LHS = {L} = {float(L):.6f}   RHS = {R} = {float(R):.6f}   ' + ('VIOLATES (1)' if L > R else '(1) holds'))

x4 = lambda t: t ** 4
report('three-atom coupling, f = x^4',
       {(F(0), F(-1, 2)): F(1, 3), (F(0), F(1)): F(1, 6), (F(1), F(1)): F(1, 2)}, x4)
report('asymmetric independent noise, f = x^4: P(X=0)=9/10, P(X=1)=1/10; Z = -1/100 w.p. 99/100, 99/100 w.p. 1/100',
       indep({F(0): F(9, 10), F(1): F(1, 10)}, {F(-1, 100): F(99, 100), F(99, 100): F(1, 100)}), x4)
report('symmetric independent noise, f = x^4: P(X=+-1)=1/20 each, P(Z=+-1)=1/100 each',
       indep({F(-1): F(1, 20), F(0): F(9, 10), F(1): F(1, 20)}, {F(-1): F(1, 100), F(0): F(49, 50), F(1): F(1, 100)}), x4)
report('Fable brainstorm instance, f = x^4: P(X=1)=1/20; Z = -1/80 w.p. 79/80, 79/80 w.p. 1/80',
       indep({F(0): F(19, 20), F(1): F(1, 20)}, {F(-1, 80): F(79, 80), F(79, 80): F(1, 80)}), x4)
rad = {F(-1): F(1, 2), F(1): F(1, 2)}
report("asker's example, f = |x|: X and Z independent Rademacher", indep(rad, rad), abs)
report("asker's example, f = x^2 (here RHS - LHS = E(Y - mu)^2 = 1/2)", indep(rad, rad), lambda t: t * t)
# Step 3 witnesses: E(Y - mu(Y))^2 for the three-atom coupling (1/8) and for X = 0, Z = +-1 (1)
for name, J in [('three-atom', {(F(0), F(-1, 2)): F(1, 3), (F(0), F(1)): F(1, 6), (F(1), F(1)): F(1, 2)}),
                ('X = 0, Z = +-1', indep({F(0): F(1)}, rad))]:
    mu, _, _ = slacks(J, x4)
    print(f'E(Y - mu)^2 for {name}: {sum(p * (y - mu[y]) ** 2 for (_, y), p in J.items())}')
# Half-line remark (NOTE.md section 6): f = x log x on (0, oo). Family C(a, b, eps) with a = 2, b = 1, eps = 1/10;
# all atoms and all mu-values lie in [1, 19/9], so the coupling lives on (0, oo). Floating point (log is
# irrational); the gap RHS - LHS is about -4.0e-4, far above rounding error.
import math
a, b, e = F(2), F(1), F(1, 10)
J = {(a, a - e * (b - a) / (1 - e)): (1 - e) / 2, (a, b): e / 2, (b, b): F(1, 2)}
mu, _, _ = slacks(J, x4)
xlogx = lambda t: float(t) * math.log(float(t))
L = sum(float(p) * (xlogx(x) - xlogx(mu[y])) for (x, y), p in J.items())
R = sum(float(p) * (xlogx(y) - xlogx(x)) for (x, y), p in J.items())
print('f = x log x, family C(2, 1, 1/10): atoms (x, y): ' + ', '.join(f'({x}, {y}) w.p. {p}' for (x, y), p in sorted(J.items()))
      + '; mu: ' + ', '.join(f'{y}: {mu[y]}' for y in sorted(mu)))
print(f'  LHS = {L:.10f}   RHS = {R:.10f}   RHS - LHS = {R - L:.3e}   ' + ('VIOLATES (1)' if L > R else '(1) holds'))
# Exact sign certificate for the same example: 20 (RHS - LHS) = 12 log(12/11) + 19 log(19/9) - 22 log 2
# = log(19^19 12^12 / (9^19 11^12 2^22)), which is negative iff the integer comparison below holds.
num, den = 19 ** 19 * 12 ** 12, 9 ** 19 * 11 ** 12 * 2 ** 22
print(f'  exact: 20 (RHS - LHS) = log({num}/{den}); numerator < denominator: {num < den}')
