# Family C(a, b, eps) of NOTE.md section 3 (Theorem 1), exact rationals, f = x^4.
# Prints: a, b, the trapezoid defect T(a, b) = f(b) - f(a) - (b - a)(f'(a) + f'(b))/2, and Delta(eps)/eps for
# eps = 1/10, 1/10^3, 1/10^6, which tends to T(a, b). A negative T(a, b) means (1) fails for small eps.
from fractions import Fraction as F
def Delta(f,a,b,eps):
    h=b-a; ya=a-eps*h/(1-eps)
    J={(a,ya):(1-eps)/2,(a,b):eps/2,(b,b):F(1,2)}
    xs={k[0] for k in J}; ys={k[1] for k in J}
    for x in xs:
        px=sum(v for k,v in J.items() if k[0]==x); assert sum(v*k[1] for k,v in J.items() if k[0]==x)==x*px
    mu={y:sum(v*k[0] for k,v in J.items() if k[1]==y)/sum(v for k,v in J.items() if k[1]==y) for y in ys}
    assert mu[ya]==a and mu[b]==(b+eps*a)/(1+eps)
    L=sum(v*(f(k[0])-f(mu[k[1]])) for k,v in J.items()); R=sum(v*(f(k[1])-f(k[0])) for k,v in J.items())
    return R-L
f=lambda x:x**4; fp=lambda x:4*x**3
for a,b in [(F(0),F(1)),(F(1),F(0)),(F(-1),F(2)),(F(2),F(-1))]:
    T=f(b)-f(a)-(b-a)*(fp(a)+fp(b))/2
    print(a,b,'T',T,[float(Delta(f,a,b,F(1,10**k))*10**k) for k in (1,3,6)])
