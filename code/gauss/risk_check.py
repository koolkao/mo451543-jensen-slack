# Numerical cross-check of Step 3 (not part of any proof; mpmath, 30 digits): the slack 6x^2 + 3 - R(x) of the
# estimator m, computed (i) from the definition R(x) = E D(x, m(x+Z)) and (ii) as -F(x) = -E H(x+Z) via Stein.
import mpmath as mp
mp.mp.dps = 30
m = lambda y: 2*y**3*(y**2 - 1)/(2*y**4 + 1)
H = lambda y: (-128*y**14 - 888*y**12 + 800*y**10 - 136*y**8 - 96*y**6 + 49*y**4 - 12*y**2 + 6)/(2*y**4 + 1)**4
phi = lambda t: mp.exp(-t*t/2)/mp.sqrt(2*mp.pi)
for x in [0, 0.3, 0.7, 1, 1.5, 2, 3, 5, 8, 12]:
    x = mp.mpf(x); br = [-mp.inf, -x - 1, -x, -x + 1, 0, mp.inf]
    risk = mp.quad(lambda z: (x**4 + 3*m(x + z)**4 - 4*x*m(x + z)**3)*phi(z), br)
    F = mp.quad(lambda z: H(x + z)*phi(z), br)
    print(f'x = {float(x):5.2f}  slack from the risk = {mp.nstr(6*x**2 + 3 - risk, 15):>20}   -F(x) = {mp.nstr(-F, 15):>20}')
    assert abs(6*x**2 + 3 - risk + F) < mp.mpf(10)**-20 and F < 0
print('the two computations agree to 1e-20 at every x, and F(x) < 0 there')
