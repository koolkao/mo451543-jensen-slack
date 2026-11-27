# Interval-arithmetic certificate for F(0) = E H(Z) < 0 (NOTE-gaussian.md, Lemma 3, second proof), with mpmath.iv
# (outward rounding). Repairs the cell-width bug of the first version found by Astra 6.2 and Gemini 4 Neon:
# the n cells of [0, T] are the exact dyadic intervals [i h, (i+1) h], h = T/n = 2^-11, built in interval arithmetic,
# and the width h is exact. The tail |y| > T is dropped, which can only raise the value, since H < 0 for |y| > r
# (r = 0.7364 < 1 < T; Lean: H_sign, and Q(1) = -405 < 0). F is even, so the [0, T] sum is doubled.
# The second part prints non-rigorous high-precision quadratures for orientation only.
import math
from fractions import Fraction
import mpmath as mp
from mpmath.libmp import to_rational
iv = mp.iv
iv.prec = 113

def Hiv(Y):
    U = Y * Y
    num = ((((((-128 * U - 888) * U + 800) * U - 136) * U - 96) * U + 49) * U - 12) * U + 6   # Horner form of Q(U)
    return num / (2 * U * U + 1) ** 4

TWO_PI = 2 * iv.pi
def phiiv(Y):
    return iv.exp(-Y * Y / 2) / iv.sqrt(TWO_PI)

T, n = 4, 8192
h = iv.mpf(T) / n                       # = 2^-11 exactly
assert h.a == h.b
tot = iv.mpf(0)
for i in range(n):
    I = iv.mpf([i, i + 1]) * h          # exact dyadic cell
    tot += Hiv(I) * phiiv(I) * h        # encloses [inf, sup] of H phi on the cell, times its exact width
ub = 2 * tot                           # an enclosure of the upper Darboux sum; its upper endpoint bounds F(0)
assert ub.b < 0
U = Fraction(*to_rational(ub._mpi_[1]))  # exact upper endpoint
n = math.ceil(U * 10**12)
print(f'CERTIFIED (interval arithmetic, cells 2^-11 on [-4, 4]): F(0) <= -{(-n) // 10**12}.{(-n) % 10**12:012d} < 0'
      ' (upper endpoint rounded up)')

# ---- orientation only (not part of any proof): mpmath adaptive quadrature, 30 digits
mp.mp.dps = 30
H = lambda y: (-128*y**14 - 888*y**12 + 800*y**10 - 136*y**8 - 96*y**6 + 49*y**4 - 12*y**2 + 6) / (2*y**4 + 1)**4
phi = lambda y: mp.exp(-y*y/2) / mp.sqrt(2*mp.pi)
u0 = mp.findroot(lambda u: -128*u**7 - 888*u**6 + 800*u**5 - 136*u**4 - 96*u**3 + 49*u**2 - 12*u + 6, 0.54)
r = mp.sqrt(u0)
pos = 2 * mp.quad(lambda y: H(y) * phi(y), [0, r])
neg = 2 * mp.quad(lambda y: H(y) * phi(y), [r, 1, 2, 4, mp.inf])
m = lambda y: 2*y**3*(y**2 - 1)/(2*y**4 + 1)
Em4 = 2 * mp.quad(lambda y: m(y)**4 * phi(y), [0, 1, 2, 4, mp.inf])
print('r =', mp.nstr(r, 12), ' positive lobe int_{|y|<r} H phi =', mp.nstr(pos, 10),
      ' negative part =', mp.nstr(neg, 10))
print('F(0) =', mp.nstr(pos + neg, 15), ' 3(E m(Z)^4 - 1) =', mp.nstr(3 * (Em4 - 1), 15), ' E m(Z)^4 =', mp.nstr(Em4, 12))
q = 1 - mp.ncdf(1); p = mp.npdf(1)
lhs = 2 * mp.quad(lambda y: (y - 1/y)**4 * phi(y), [1, 2, 4, mp.inf])
print('E[(Z-1/Z)^4; |Z|>=1] =', mp.nstr(lhs, 15), ' 56q/3 - 8p =', mp.nstr(56*q/3 - 8*p, 15))
for x in [20, 50]:
    Fx = mp.quad(lambda z: H(x + z) * phi(z), [-mp.inf, -x - 1, -x, -x + 1, 0, mp.inf])
    print(f'x^2 F(x) at x = {x}:', mp.nstr(x * x * Fx, 8), '  asymptotic -8 - 79.5/x^2 - 609/x^4:',
          mp.nstr(-8 - mp.mpf(79.5)/x**2 - 609/mp.mpf(x)**4, 8))
