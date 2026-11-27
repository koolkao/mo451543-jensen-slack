# Exact symbolic checks for NOTE-gaussian.md, Theorem A (sympy). Every check is an exact identity or an exact
# rational computation; the script asserts each one. Lean re-proves the starred items (Gauss451543.lean).
import sympy as sp
y, u, s, t, d = sp.symbols('y u s t d')
R = sp.Rational
m = 2*y**3*(y**2 - 1)/(2*y**4 + 1)
Q = -128*u**7 - 888*u**6 + 800*u**5 - 136*u**4 - 96*u**3 + 49*u**2 - 12*u + 6

# (1*) m = y - y(2y^2+1)/(2y^4+1), and m' (Lean: hasDerivAt_m)
assert sp.simplify(m - (y - y*(2*y**2 + 1)/(2*y**4 + 1))) == 0
dm = (4*y**8 + 4*y**6 + 10*y**4 - 6*y**2)/(2*y**4 + 1)**2
assert sp.simplify(sp.diff(m, y) - dm) == 0
# |m(y)| <= |y|: y^2 - m^2 = y^2 (2y^2+1)(4y^4-2y^2+1)/(2y^4+1)^2 >= 0 (4w^2-2w+1 > 0)
gap = sp.factor(sp.together(y**2 - m**2))
assert sp.simplify(gap - y**2*(2*y**2 + 1)*(4*y**4 - 2*y**2 + 1)/(2*y**4 + 1)**2) == 0
print('y^2 - m^2 =', gap)

# (2*) H = 3m^4 - 4y m^3 + y^4 + 12 m^2 m' - 12 y^2 + 6 = Q(y^2)/(2y^4+1)^4  (Lean: H_eq)
H = 3*m**4 - 4*y*m**3 + y**4 + 12*m**2*dm - 12*y**2 + 6
assert sp.simplify(H - Q.subs(u, y**2)/(2*y**4 + 1)**4) == 0
print('H = Q(y^2)/(2y^4+1)^4: ok')

# (3*) Q > 0 on [0, 1/2]: Bernstein coefficients (Lean: Q_pos_of_le_half via Q_hom)
v = sp.symbols('v')
Qv = sp.Poly(sp.expand(Q.subs(u, v/2)), v)           # v = 2u in [0, 1]
n = 7
a = [Qv.coeff_monomial(v**k) for k in range(n + 1)]
bern = [sum(sp.binomial(j, k)/sp.binomial(n, k)*a[k] for k in range(j + 1)) for j in range(n + 1)]
print('Bernstein coefficients of Q on [0,1/2]:', bern)
assert all(b > 0 for b in bern)
hom = R(1, 2)**7 + (239*u**7 + 3817*u**6*s + 10987*u**5*s**2 + 19933*u**4*s**3 + 21629*u**3*s**4
                    + 13067*u**2*s**5 + 4601*u*s**6 + 767*s**7)
assert sp.expand(hom.subs(s, R(1, 2) - u) - Q) == 0
print('Q_hom identity: ok')

# (4*) Q strictly decreasing on [1/2, oo): all Taylor coefficients at 1/2 of positive degree are < 0 (Lean: Q_decr)
tay = [sp.diff(Q, u, k).subs(u, R(1, 2)) for k in range(8)]
print('Q^(k)(1/2), k = 0..7:', tay)
assert tay[0] == R(15, 8) and all(c < 0 for c in tay[1:])
D2 = sp.Poly(sp.expand(Q.subs(u, R(1, 2) + s) - Q.subs(u, R(1, 2) + s + d)), s, d)
assert all(c > 0 for c in D2.coeffs())
print('Q(1/2+s) - Q(1/2+s+d): all', len(D2.coeffs()), 'coefficients positive')
# unique positive root u0 (exact Sturm count on (0, 8]; Cauchy bound 1 + 888/128 < 8)
QP = sp.Poly(Q, u)
assert QP.count_roots(0, 8) == 1 and QP.eval(0) != 0
u0 = sp.nsolve(Q, u, 0.54)
print('unique positive root u0 =', sp.N(u0, 15), ' r = sqrt(u0) =', sp.N(sp.sqrt(u0), 15))
assert QP.eval(1) == -405   # so r < 1

# (5*) central bound: m(y)^2 <= 2/27 for y^2 <= 1 (Lean: m_sq_le_central)
#   m^2 = u (u-1)^2 * 4u^2/(2u^2+1)^2,  4/27 - u(1-u)^2 = (1-3u)^2 (4-3u)/27,  1/2 - 4u^2/(2u^2+1)^2 = (2u^2-1)^2/(2(2u^2+1)^2)
assert sp.expand(R(4, 27) - u*(1 - u)**2 - (1 - 3*u)**2*(4 - 3*u)/27) == 0
assert sp.simplify(R(1, 2) - 4*u**2/(2*u**2 + 1)**2 - (2*u**2 - 1)**2/(2*(2*u**2 + 1)**2)) == 0
assert sp.simplify(m**2 - (y**2*(y**2 - 1)**2)*(4*y**4/(2*y**4 + 1)**2)) == 0
print('central bound m^2 <= 2/27 on |y| <= 1: ok (so m^4 <= 4/729)')

# (6*) tail bounds: (y - 1/y)^4 - m^4 - c = T_c(y^2) / (y^4 (2y^4+1)^4), and T_c(u1 + t) has positive coefficients
def T(c):
    return sp.expand((u - 1)**4*((2*u**2 + 1)**4 - 16*u**8) - c*u**2*(2*u**2 + 1)**4)
# also |m(y)| <= |y - 1/y| for y != 0: m = (y - 1/y) * 2y^4/(2y^4+1)  (Lean: m_pow_four_le)
assert sp.simplify(m - (y - 1/y)*2*y**4/(2*y**4 + 1)) == 0
for u1, c in [(R(9, 4), R(7, 50)), (4, R(29, 50))]:
    assert sp.simplify((y - 1/y)**4 - m**4 - c - T(c).subs(u, y**2)/(y**4*(2*y**4 + 1)**4)) == 0
    co = sp.Poly(sp.expand(T(c).subs(u, u1 + t)), t).all_coeffs()
    assert all(x > 0 for x in co)
    print(f'tail bound: (y - 1/y)^4 - m(y)^4 >= {c} for y^2 >= {u1}: ok ({len(co)} positive coefficients)')

# (7) F(0) = 3 (E m(Z)^4 - 1): pointwise, H(y) - (3 m^4 - 3) = (y^4 - 12 y^2 + 9 ... ) has Gaussian mean 0 by Stein:
#     H - 3m^4 + 3 = -4 y m^3 + 12 m^2 m' + (y^4 - 12 y^2 + 9); E[Z g(Z)] = E[g'(Z)] with g = m^3, and E[Z^4 - 12 Z^2 + 9] = 0
assert sp.expand(H - 3*m**4 + 3 - (-4*y*m**3 + 12*m**2*dm + y**4 - 12*y**2 + 9)) == 0
assert sp.simplify(sp.diff(m**3, y) - 3*m**2*dm) == 0
print('F(0) = 3(E m(Z)^4 - 1) decomposition: ok')

# (8) E[(Z - 1/Z)^4 ; |Z| >= 1] = 56 q/3 - 8 p, q = 1 - Phi(1), p = phi(1): expand and use the moments on [1, oo)
#     int y^4 phi = 4p + 3q, int y^2 phi = p + q, int phi = q, int y^-2 phi = p - q, int y^-4 phi = q/3
p, q = sp.symbols('p q')
mom = {4: 4*p + 3*q, 2: p + q, 0: q, -2: p - q, -4: q/3}
expr = sp.expand((y - 1/y)**4)
tot = sum(expr.coeff(y, k)*mom[k] for k in mom)
assert sp.expand(2*tot - (R(56, 3)*q - 8*p)) == 0
print('E[(Z-1/Z)^4; |Z|>=1] = 56q/3 - 8p: ok')
print('ALL ALGEBRA CHECKS PASSED')
