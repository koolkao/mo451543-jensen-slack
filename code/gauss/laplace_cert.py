# Certified Laplace-noise counterexamples for f(x) = x^4 (NOTE-gaussian.md, Section 5).
# Z is Laplace with variance 1 (density e^{-|z|/b}/(2b), b = 1/sqrt 2, E Z^4 = 6), X is discrete with rational atoms
# and weights, Y = X + Z, mu(y) = E[X | Y = y]. Then
#     Delta_{x^4} = 6 E X^2 + 6 + E mu(Y)^4 - E X^4,   E mu(Y)^4 = int g,   g := N^4 / D^3,
# where D(y) = sum_i w_i e^{-|y - x_i|/b} / (2b) is the density of Y and N(y) = sum_i w_i x_i e^{-|y - x_i|/b} / (2b).
# Certificate (an upper bound for int g, so an upper bound for Delta):
#  * between consecutive atoms D'' = D/b^2 and N'' = N/b^2, which gives g'' = g/b^2 + 12 D mu^2 (mu')^2 >= 0
#    (Astra 6.2). So g is convex there, and the composite trapezoid sum over a partition of each inter-atom
#    interval is an upper bound for its integral;
#  * beyond the extreme atoms mu is constant and D is a multiple of e^{-|y|/b}, so int_{M}^{inf} g = b g(M) exactly,
#    and the same on the left. Nothing is truncated.
# E X^2, E X^4 are exact rationals; every evaluation of g uses mpmath.iv (outward rounding), and the node
# positions and |y - x_i| are exact rationals.
import math, os, sys
from fractions import Fraction as Fr
import mpmath as mp
from mpmath.libmp import to_rational
iv = mp.iv
iv.prec = 113
B = 1 / iv.sqrt(iv.mpf(2))                       # Laplace scale b

def up_dec(x, d=9):   # decimal >= x (x a Fraction)
    n = math.ceil(x * 10**d); s = '-' if n < 0 else ''; n = abs(n); return f'{s}{n // 10**d}.{n % 10**d:0{d}d}'

def hi(xiv):         # exact upper endpoint of an mpmath.iv interval
    return Fr(*to_rational(xiv._mpi_[1]))

def to_iv(fr):
    return iv.mpf(fr.numerator) / fr.denominator

def g_iv(y, xs, ws):
    """enclosure of N(y)^4 / D(y)^3 at the exact rational point y."""
    D = iv.mpf(0); N = iv.mpf(0)
    for x, w in zip(xs, ws):
        e = to_iv(w) * iv.exp(-to_iv(abs(y - x)) / B)
        D += e; N += e * to_iv(x)
    D /= 2 * B; N /= 2 * B
    return N ** 4 / D ** 3

def certify(name, xs, ws, nodes_per_unit):
    assert sum(ws) == 1 and all(w > 0 for w in ws) and xs == sorted(xs) and len(set(xs)) == len(xs)
    EX2 = sum(w * x * x for x, w in zip(xs, ws)); EX4 = sum(w * x ** 4 for x, w in zip(xs, ws))
    up = iv.mpf(0)
    for a, c in zip(xs, xs[1:]):
        k = max(2, int((c - a) * nodes_per_unit) + 1)
        hstep = (c - a) / k
        vals = [g_iv(a + j * hstep, xs, ws) for j in range(k + 1)]
        up += to_iv(hstep) * (sum(vals[1:-1], iv.mpf(0)) + (vals[0] + vals[-1]) / 2)
    up += B * (g_iv(xs[0], xs, ws) + g_iv(xs[-1], xs, ws))          # exact exterior integrals
    Dup = 6 * to_iv(EX2) + 6 + up - to_iv(EX4)
    print(f'{name}: {len(xs)} atoms; E X^2 and E X^4 are exact rationals:')
    print(f'  E X^2 = {EX2.numerator}/{EX2.denominator}')
    print(f'  E X^4 = {EX4.numerator}/{EX4.denominator}')
    print(f'  E mu(Y)^4 <= {up_dec(hi(up))}   Delta_x4 <= {up_dec(hi(Dup))}   (upper endpoints rounded up)')
    assert Dup.b < 0
    print(f'  CERTIFIED: Delta_x4 < 0 for {name}')
    return Dup

# --- the 17-atom symmetric example: X = 0 w.p. 0.86174, X = +-a_k w.p. w_k / 2 each
A = ['3.193', '4.496', '6.072', '7.648', '8.699', '10.386', '12.414', '14.876']
W = ['0.06504', '0.03435', '0.02047', '0.00801', '0.00507', '0.0035', '0.00142', '0.0004']
xs = [-Fr(a) for a in reversed(A)] + [Fr(0)] + [Fr(a) for a in A]
ws = [Fr(w) / 2 for w in reversed(W)] + [Fr('0.86174')] + [Fr(w) / 2 for w in W]
npu = int(sys.argv[1]) if len(sys.argv) > 1 else 1000   # NOTE-gaussian.md quotes the 1000-node run
certify('17-atom prior', xs, ws, npu)

# --- the 73-atom prior of laplace73.txt (weights normalised exactly by their sum, 1.0000000003)
rows = [l.split() for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'laplace73.txt')) if l.strip() and not l.startswith('#')]
xs = [Fr(a) for a, _ in rows]; raw = [Fr(w) for _, w in rows]; S = sum(raw)
assert len(xs) == 73 and S == Fr('1.0000000003') and all((2 * x).denominator == 1 and -20 <= x <= 20 for x in xs)
certify('73-atom prior (normalised)', xs, [w / S for w in raw], npu)
