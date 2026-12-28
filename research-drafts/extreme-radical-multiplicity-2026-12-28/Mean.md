# The exact entropy price at mean height

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Construction](Logistic.md) · [Diameter version](Adaptive.md)

## A sharp count even with cancellation

Take any finitely supported random positive rational $X$, with an independent copy $X'$. Write $h$ for logarithmic height and $R(X,X')$ for the radical of numerator times denominator of the reduced quotient. Only require
$$
 \mathbb E h(X/X')\le T .
$$
Even the largest prime and the diameter are unrestricted. Then
$$
 \boxed{\sup_X\big(H(X)-\mathbb E\log R(X,X')\big)
    =(4\sqrt e+o(1))\frac{\sqrt T}{\log T}.} \tag{1}
$$
The same asymptotic holds if one charges the product of **all** varying primes and requires uniform probability, even requiring the mean height bound on every subfamily. In particular (1) is optimal for the entropy score in [the new construction](Logistic.md#turning-the-mean-into-distinct-radicals). The actual occupancy of a special bin may exceed the averaging guarantee.

For the lower bound use [the logistic vectors](Logistic.md#counting-vectors) and retain a fullest unit interval of log values, at cost $O(\log T)$ in log size. The mean bound (4) there gives $\mathbb E h(X/X')\le T$ for any law on that interval. The price is at most $\log P$, proving the lower bound in both versions.

## Why the logistic law appears

For a real random variable with density $f$, distribution function $F$, differential entropy $\mathcal H$ and finite mean absolute difference $g$ between independent copies, one has
$$
 \mathcal H\le 2+\log(g/2).
$$
Indeed $\mathbb E[-\log(F(X)(1-F(X)))]=2$ by the uniform law. Subtract this from entropy and apply Jensen to $F(X)(1-F(X))/f(X)$ on the positive density set. Its expectation is at most $\int F(1-F)=g/2$. Equality holds for a scaled logistic distribution. Only bounded piecewise constant densities of bounded support are needed for the upper bound below.

For a finite integer law $V$ set $g(V)=\mathbb E|V-V'|$. Add independent uniform noise of length one. The differential entropy equals $H(V)$, and the mean distance increases by at most $1/3$ by the triangle inequality. Thus for every $\lambda>0$,
$$
 H(V)-\lambda g(V)/2\le 1-\log\lambda+\lambda/6. \tag{2}
$$
Maximize $2+\log((g+1/3)/2)-\lambda g/2$ over $g>-1/3$. Also $g$ is concave in the law since $g=2\int F(1-F)$. In particular the average conditional mean distance never exceeds the unconditional one.

## Optimize one prime at a time

Write $z=\sqrt{eT}$, $\sigma=z\log z/e$, $V_p=v_p(X)$, $l=\log p$ and $\lambda=l/\sigma$. Since $\sum_p g(V_p)\log p\le2T$ and the valuation vector identifies the rational, the score in (1) is at most
$$
 T/\sigma+\sum_p \big(H(V_p)-l\Pr(V_p\ne V'_p)-\lambda g(V_p)/2\big). \tag{3}
$$
For $p\le z^6$ use the [local disclosure inequality](Adaptive.md#a-local-inequality). It reveals the atoms of mass at least $p^{-1/10}$ individually and groups the rest into one symbol of mass $w$. The entropy of the disclosure costs at most the disagreement charge minus $w(1-p^{-1/10})l$, plus $O(1/p)$. Conditional entropy is $w$ times the entropy on the hidden symbol. By concavity of $g$, at least $w$ times its conditional mean distance is available there too. By (2) the summand in (3) is at most
$$
 \left[\log\frac{z\log z}{p\log p}+\frac{\log p}{6\sigma}
                  +p^{-1/10}\log p\right]_+ + O(1/p).
$$
The positive part vanishes for $2z<p\le z^6$ for large $z$. Up to $2z$ the last two terms cost $o(z/\log z)$ in total. The sum of the positive parts of the main terms is
$$
 \sum_{p\le z}\log\frac{z\log z}{p\log p}\sim z/\log z
$$
by the [same prime sums](Logistic.md#counting-vectors).

For $p>z^6$ we cannot sum errors of order $1/p$ with no limit on the diameter. If every mass is at most $3/4$, disagreement is at least $1/4$, so (2) makes the summand nonpositive. Indeed $1+\log(\sigma/l)+l/(6\sigma)-l/4<0$ throughout that range. Otherwise translate the largest atom to zero and write $r<1/4$ for the remaining mass. Disagreement is at least $3r/2$, and $g(V_p)\ge 2(1-r)\mathbb E|V_p|$. The entropy inequality against the discrete Gibbs weights now bounds the summand by
$$
 \log\left(1+p^{-3/2}\sum_{n\ne0}e^{-3\lambda |n|/4}\right)
 \ll \frac{\sigma}{p^{3/2}\log p}.
$$
This uses just nonnegativity of relative entropy after normalizing the weights. The sum is $o(1)$. Finally $T/\sigma=z/\log z$, proving (1).

## What a larger family must pay

For any $n$ distinct positive rational parameters sampled uniformly with mean log quotient height at most $T$, their geometric mean reduced radical is at least
$$
 n\exp\left(-(4\sqrt e+o(1))\frac{\sqrt T}{\log T}\right).
$$
This is an upper bound for the actual number of quartic parameters among any subpopulation with a prescribed mean cancellation budget. The [quartic radical budget](Quartic.md#a-single-integer-per-triple) bounds individual products involving the five factors. It does not supply such a small mean budget for reduced quotients of different parameters.
