# Exact rational certificate (Python standard library only) for two signs in NOTE-gaussian.md:
#   (a) F(0) < 0, through E m(Z)^4 < 1 (NOTE-gaussian.md, Lemma 3, the analytic bound suggested by Astra 6.2);
#   (b) Delta_|x| = 2 phi(1) - 4 (1 - Phi(1)) < 0 (the |x| contrast).
# Every quantity below is a Fraction with a proved enclosure; no floating point is used in any decision.
from fractions import Fraction as Fr
import math
# Assumed known: Machin's formula pi = 16 atan(1/5) - 4 atan(1/239), the Taylor series of atan, exp and of
# int_0^t e^{-y^2/2} dy, and the alternating-series bound (partial sums of an alternating series with
# non-increasing terms bracket its sum).

def atan_bounds(x, N=40):
    """atan(x) for 0 < x <= 1 (rational) via the alternating series sum (-1)^k x^(2k+1)/(2k+1):
    the terms decrease, so consecutive partial sums bracket the value."""
    assert 0 < x <= 1
    S, terms = Fr(0), []
    for k in range(N + 1):
        S += (-1) ** k * x ** (2 * k + 1) / (2 * k + 1)
        terms.append(S)
    return min(terms[-2:]), max(terms[-2:])

# pi by Machin's formula pi = 16 atan(1/5) - 4 atan(1/239)
a_lo, a_hi = atan_bounds(Fr(1, 5)); b_lo, b_hi = atan_bounds(Fr(1, 239))
PI_LO, PI_HI = 16 * a_lo - 4 * b_hi, 16 * a_hi - 4 * b_lo
assert PI_LO < PI_HI and PI_HI - PI_LO < Fr(1, 10 ** 50)

def isqrt_bounds(x, digits=40):
    """rational lo, hi with lo^2 <= x <= hi^2 (x > 0 rational)."""
    from math import isqrt
    sc = 10 ** digits
    r = isqrt(x.numerator * sc * sc // x.denominator)
    lo, hi = Fr(r, sc), Fr(r + 1, sc)
    assert lo * lo <= x <= hi * hi
    return lo, hi

# c = 1/sqrt(2 pi): c_lo <= c <= c_hi, checked through 2 pi c^2 = 1
s_lo, _ = isqrt_bounds(2 * PI_LO); _, s_hi = isqrt_bounds(2 * PI_HI)   # s_lo <= sqrt(2pi) <= s_hi
C_LO, C_HI = 1 / s_hi, 1 / s_lo

def exp_neg_bounds(x, N=60):
    """e^{-x} for 0 < x <= 1 rational: alternating series with decreasing terms."""
    assert 0 < x <= 1
    S, ps = Fr(0), []
    term = Fr(1)
    for k in range(N + 1):
        S += term; ps.append(S); term *= -x / (k + 1)
    return min(ps[-2:]), max(ps[-2:])

def I_bounds(tt, N=80):
    """I(t) = int_0^t e^{-y^2/2} dy = sum (-1)^k t^(2k+1)/(2^k k! (2k+1)); for 0 < t <= 2 the terms decrease
    (ratio t^2 (2k+1)/(2 (k+1)(2k+3)) <= 2/3), so consecutive partial sums bracket I(t)."""
    assert 0 < tt <= 2
    S, ps, fact = Fr(0), [], 1
    for k in range(N + 1):
        if k: fact *= k
        S += Fr((-1) ** k) * tt ** (2 * k + 1) / (2 ** k * fact * (2 * k + 1))
        ps.append(S)
    return min(ps[-2:]), max(ps[-2:])

E_LO, E_HI = exp_neg_bounds(Fr(1, 2))                  # e^{-1/2}
I1, I15, I2 = I_bounds(Fr(1)), I_bounds(Fr(3, 2)), I_bounds(Fr(2))

# enclosures of the normal quantities (Z ~ N(0,1))
p_lo, p_hi = C_LO * E_LO, C_HI * E_HI                  # p = phi(1)
q_lo, q_hi = Fr(1, 2) - C_HI * I1[1], Fr(1, 2) - C_LO * I1[0]          # q = 1 - Phi(1) = P(Z > 1)
Pc_hi = 2 * C_HI * I1[1]                                # P(|Z| < 1)
P152_lo = 2 * C_LO * (I2[0] - I15[1])                   # P(3/2 <= |Z| < 2)
P2_lo = 1 - 2 * C_HI * I2[1]                            # P(|Z| >= 2)
def _fmt(n):
    s = '-' if n < 0 else ''; n = abs(n); return f'{s}{n // 10**12}.{n % 10**12:012d}'
def up12(x):   # 12-digit decimal >= x (exact ceiling); every printed bound is rounded outward
    return _fmt(math.ceil(x * 10**12))
def dn12(x):   # 12-digit decimal <= x (exact floor)
    return _fmt(math.floor(x * 10**12))

print('pi in [', dn12(PI_LO), ',', up12(PI_HI), ']')
print('phi(1) in [', dn12(p_lo), ',', up12(p_hi), ']   q = 1 - Phi(1) in [', dn12(q_lo), ',', up12(q_hi), ']')
print('P(|Z|<1) <=', up12(Pc_hi), '  P(3/2<=|Z|<2) >=', dn12(P152_lo), '  P(|Z|>=2) >=', dn12(P2_lo))

# (a) Lemma 3: E m(Z)^4 <= (4/729) P(|Z|<1) + E[(Z-1/Z)^4; |Z|>=1] - (7/50) P(3/2<=|Z|<2) - (29/50) P(|Z|>=2),
#     with E[(Z-1/Z)^4; |Z|>=1] = 56q/3 - 8p (algebra.py, check 8).
B = Fr(4, 729) * Pc_hi + Fr(56, 3) * q_hi - 8 * p_lo - Fr(7, 50) * P152_lo - Fr(29, 50) * P2_lo
print('upper bound for E m(Z)^4 (rounded up):', up12(B))
assert B < 1
print('CERTIFIED: E m(Z)^4 <=', up12(B), '< 1, hence F(0) = 3(E m(Z)^4 - 1) <=', up12(3 * (B - 1)), '< 0')

# (b) the |x| contrast
Dabs_hi = 2 * p_hi - 4 * q_lo
Dabs_lo = 2 * p_lo - 4 * q_hi
assert Dabs_hi < 0
print('CERTIFIED: Delta_|x| = 2 phi(1) - 4(1 - Phi(1)) <=', up12(Dabs_hi), '< 0  (and >=', dn12(Dabs_lo) + ')')
