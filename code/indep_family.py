# Independent-noise family of NOTE.md section 3 (Theorem 2), exact rationals, f = x^4.
# Prints: a, b, q, the predicted eps-derivative (1 - q) 2T(a, b) + q [f(2b - a) - f(b) - (b - a) f'(b)], and
# Delta(eps)/eps for eps = 1/10^3, 1/10^5, which tends to it.
from fractions import Fraction as F
from collections import defaultdict
def Delta(X,Z,f):
    J=defaultdict(F)
    for x,px in X.items():
        for z,pz in Z.items(): J[(x,x+z)]+=px*pz
    py=defaultdict(F); sx=defaultdict(F)
    for (x,y),p in J.items(): py[y]+=p; sx[y]+=p*x
    mu={y:sx[y]/py[y] for y in py}
    return sum(p*(f(y)+f(mu[y])-2*f(x)) for (x,y),p in J.items())
f=lambda t:t**4; fp=lambda t:4*t**3
for a,b in [(F(0),F(1)),(F(1),F(0)),(F(-1),F(2))]:
  h=b-a
  for q in [F(1,10),F(1,2)]:
    lim=(1-q)*(2*(f(b)-f(a))-h*(fp(a)+fp(b)))+q*(f(2*b-a)-f(b)-h*fp(b))
    vals=[]
    for k in [3,5]:
        e=F(1,10**k)
        X={a:1-q,b:q}; Z={-e*h:1-e,(1-e)*h:e}
        vals.append(float(Delta(X,Z,f)/e))
    print(a,b,q,'limit',float(lim),'Delta/eps',vals)
