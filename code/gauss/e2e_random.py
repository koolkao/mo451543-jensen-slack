# Numerical corroboration (not part of any proof; numpy, floating point). For 3000 random discrete laws of X and
# random sigma, compute the exact posterior mean on a fine grid (log-sum-exp) and check
#   Delta_{x^4} >= -E F(X/sigma) sigma^4 > 0   (Theorem A, through the risk of m), and
#   E e^{c mu} >= e^{-c^2 sigma^2/2} E e^{cX}  (Theorem B), for c = 1, -2, 1/2.
import numpy as np
from numpy.polynomial.hermite_e import hermegauss

def stats(x, p, f=lambda v: v ** 4, N=20001, pad=12.0):
    """sigma = 1: returns E f(Y), E f(mu(Y)), E f(X) for X with atoms x, weights p, Y = X + Z."""
    x = np.asarray(x, float); p = np.asarray(p, float); p = p / p.sum()
    y = np.linspace(x.min() - pad, x.max() + pad, N); dy = y[1] - y[0]
    L = np.log(np.maximum(p, 1e-300))[:, None] - (y[None, :] - x[:, None]) ** 2 / 2
    mx = L.max(0); W = np.exp(L - mx); S = W.sum(0)
    py = S * np.exp(mx) / np.sqrt(2 * np.pi)
    mu = (W * x[:, None]).sum(0) / S
    return np.sum(py * f(y)) * dy, np.sum(py * f(mu)) * dy, np.sum(p * f(x))

z, wz = hermegauss(160); wz /= wz.sum()
P = lambda y: -128*y**14 - 888*y**12 + 800*y**10 - 136*y**8 - 96*y**6 + 49*y**4 - 12*y**2 + 6
F = lambda x: (P(x[:, None] + z[None, :]) / (2 * (x[:, None] + z[None, :]) ** 4 + 1) ** 4 * wz).sum(1)
rng = np.random.default_rng(7)
worst, worst_e, worst_F, n_e = np.inf, np.inf, -np.inf, 0
for it in range(3000):
    K = rng.integers(1, 8)
    x = rng.normal(size=K) * np.exp(rng.normal() * 1.5) + rng.normal() * 3
    p = rng.dirichlet(np.ones(K) * 0.5)
    s = np.exp(rng.normal()); xs = x / s                 # work in sigma = 1 units
    EY, Emu, EX = stats(xs, p); D = EY + Emu - 2 * EX
    bound = -(p * F(xs)).sum()
    assert np.isfinite(D) and D >= bound - 1e-6 * max(1, EX) and bound > 0, (x, p, s, D, bound)
    worst = min(worst, D); worst_F = max(worst_F, F(xs).max())
    for c in [1.0, -2.0, 0.5]:
        if abs(c) * (np.abs(xs).max() + 12) > 600:      # e^{cy} would overflow on the grid; skip this case
            continue
        EYe, Emue, EXe = stats(xs, p, f=lambda v, c=c: np.exp(c * v))
        ratio = Emue / EXe / np.exp(-c * c / 2)
        assert np.isfinite(ratio) and ratio >= 1 - 1e-6, (x, p, s, c, ratio)
        worst_e = min(worst_e, ratio); n_e += 1
print('3000 random laws: min Delta_x4 (sigma = 1 units) =', round(worst, 6), ' max F at an atom =', round(worst_F, 6))
print(f'{n_e} exponential cases: min E e^(c mu) / (e^(-c^2/2) E e^(cX)) =', round(worst_e, 6), '(Theorem B says >= 1)')
