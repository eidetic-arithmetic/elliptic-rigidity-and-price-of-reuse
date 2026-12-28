# Sparse products survive nearly quadratic prime deletion at every budget

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Sparse progression test](OrderMass.md#a-two-sided-count-of-distinct-products) · [Every budget](EveryBudget.md)

## A sharp count for restricted input products

Keep $R=\log Y$, $k,K_k,n=n(k),U=R/n,\rho,\eta,M,L$ and the test for distinct $W$ from OrderMass (5). In particular $n=U^{o(1)}$ and $1-\eta<\rho<1$. Fix $0<\alpha\le1+\delta$ as in [the two-prime correction](EveryBudget.md#correcting-a-modulus-larger-than-the-height-in-logarithmic-units). Impose $\operatorname{rad}(ab)\le U^\alpha$ on the root pair. Allow **any** deleted pool with
$$
 V=\sum_{p\in\mathcal P_Y}\log p\le
 \frac{RU}{(\log U)^{2+1/\alpha+\epsilon}},\qquad \epsilon>0 \text{ fixed}.
$$
Then for every sufficiently large budget the log count of distinct surviving $W$ is
$$
 \boxed{(\alpha+o(1))\frac{(\log U)^2}{\log\log U}.} \tag{1}
$$
The estimate is uniform over the pool, even if chosen after seeing the witnesses. For $\alpha=1$ this allows $RU/(\log U)^{3+\epsilon}$, exceeding $R^{2-c}$ for every fixed $c>0$ eventually. The proof concerns the uniform lower population. It does not assert that the peak exponent survives this larger deletion.

For the upper bound, $\log b=O(U)$ by the [marked-line bound](Transport.md#a-conservation-law) on $a^n+(b^n-a^n)=b^n$. Count signed exponent assignments as in EveryBudget. It remains to supply enough **different** products after deletion.

## Put the height inside the prescribed window

Choose $b=3^i11^l$ such that
$$
 R+C_0\le n\log b\le R+C_0+1
$$
with $C_0$ a sufficiently large fixed constant. Here $n$ can exceed every fixed power of $\log R$. By the [Baker–Wüstholz linear forms theorem](https://doi.org/10.1515/crll.1993.442.19) the irrational $\theta=\log11/\log3$ satisfies $\|q\theta\|\gg q^{-C}$ for some fixed $C$ (distance to the nearest integer). For clarity, take the last convergent denominator $q\le\sqrt U$. The next denominator exceeds $\sqrt U$, hence $q\gg U^{1/(2C)}$. The first $q$ multiples are within $1/q$ of a permuted grid of spacing $1/q$ by the convergent estimate. The required interval modulo one after division by $n\log3$ has length much larger than $3/q$. Choose $0\le l<q$ accordingly and fill with a positive $i$.

Build $a$ with $\log a=o(U)$ from the odd primorial $P$ through product $U^\alpha/(\log U)^3$, excluding three and eleven. Choose $D=2^j$ the smallest such power at least $P\log U$. Require $a\equiv b\bmod D$. Then
$$
 Q=\operatorname{rad}(ab(b^n-a^n))\le 2P b^n/D\le Y
$$
eventually. For $r=a^{n/4},s=b^{n/4}$ the smallest height is at least $b^n/16$ and $\tau\le1/2$. Taking $e^{C_0}(1-2^{-1/L})>16$ ensures the entire [quartic test (3)](Quartic.md#a-single-integer-per-triple).

## Give every large choice many short shifts

Use all the primes of $P$ other than $3,5,7,11,13$ as free primes. Their number is $m\sim\alpha\log U/\log\log U$. Put
$$
 B=\lceil(\log U)^{1+1/\alpha+\epsilon/3}\rceil.
$$
Among the $B^m$ products $x$ with free exponents in $[0,B)$, at least $U$ distinct ones share a single residue modulo $D$. Indeed $B^m/D\ge U^{1+\alpha\epsilon/3+o(1)}$. Fix all products in such a cell, a set $\mathcal X$. They have
$$
 \log x\le B\log P\le Z=(\log U)^{2+1/\alpha+\epsilon/2}
$$
for large $U$.

Independently choose free exponents that are **multiples of $B$** up to $U/(\log U)^3$, giving a large factor $y$. There are $\exp((\alpha+o(1))(\log U)^2/\log\log U)$ choices. Correct $yx$ by multiplying by a product of seven, five and thirteen as in EveryBudget, to obtain $a=a_0 x\equiv b\bmod D$. The same correction works for every $x$ in the cell, so $a_0$ depends only on $y$. Its log is $o(U)$. The free exponents recover both the large and the short choice by quotient and remainder. No pair is counted twice.

## Bound the loss for every pool

Fix the large choice. Write $f_p$ for the fraction of shifts with $p\mid b^n-a^n$. For two different shifts a common prime divides $x^n-x'^n$ since it misses $a_0$. This nonzero integer has log absolute value at most $nZ$. Equal shifts cost at most $n\log b$. Thus
$$
 \sum_p f_p^2\log p\le nZ+\frac{n\log b}{|\mathcal X|}\ll nZ .
$$
By Cauchy–Schwarz the average log weight lost to the pool is at most $O(\sqrt{VnZ})=o(R)$. By [OrderMass (1)–(4)](OrderMass.md#the-order-distribution), the simple primes of the required orders before deletion have log mass $(\rho+o(1))R$ uniformly. Hence a fraction $1-o(1)$ of the shifts in **each** cell passes the test after deletion.

Each surviving product determines its witness by [the three-sum gap](Projection.md#what-information-can-be-erased). This uses only the retained mass, independent of the original pool allowance. This proves (1). In particular one cannot eliminate these populations by deleting even all primes up to a fixed small multiple of the displayed bound on $V$, by the prime number theorem.
