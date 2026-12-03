from fractions import Fraction as F
from math import ceil, floor, log2, isclose


def xlog(x):
    return float(x) * log2(float(x)) if x else 0.0


def entropy(p):
    return -sum(map(xlog, p))


def check(d, e, v):
    beta = v / e
    k, r = floor(1 / beta), ceil(1 / beta)
    m = d - r
    t = 1 - k * beta
    mu = e - k * v
    a = [beta] * k + ([t] if t else [])
    sigma = a + [F(0)] * m
    rho = [(1-e)*x for x in a] + [e/m]*m
    diff = [abs(x-y) for x,y in zip(rho,sigma)]
    assert len(rho) == len(sigma) == d
    assert sum(rho) == sum(sigma) == 1
    assert min(rho + sigma) >= 0
    assert sum(diff)/2 == e and max(diff) == v
    bound = -xlog(e)-xlog(1-e)+k*xlog(v)+xlog(mu)+float(e)*log2(m)-xlog(e)
    assert isclose(entropy(rho)-entropy(sigma),bound,abs_tol=1e-12)


if __name__ == '__main__':
    n = 0
    for d in range(2, 21):
        for den in range(1, 13):
            for num in range(den, den*(d//2)+1):
                ratio = F(num, den)
                for e in (F(1,100), F(1,3), F(2,3), F(1)):
                    check(d,e,e/ratio)
                    n += 1
    print(f'Passed {n} extremizer checks (exact distances; numerical entropy).')
