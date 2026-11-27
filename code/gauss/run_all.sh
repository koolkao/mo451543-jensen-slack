#!/bin/sh
# Reproduce every code/gauss/*.out file. Needs Python 3 with sympy, mpmath and numpy (f0_rational.py needs only the
# standard library). laplace_cert.py with 1000 nodes per unit takes several minutes; the rest take seconds.
set -e
cd "$(dirname "$0")"
python3 -I algebra.py > algebra.out
python3 -I f0_rational.py > f0_rational.out
python3 -I f0_interval.py > f0_interval.out
python3 -I laplace_cert.py > laplace_cert.out
python3 -I risk_check.py > risk_check.out
python3 -I e2e_random.py > e2e_random.out
