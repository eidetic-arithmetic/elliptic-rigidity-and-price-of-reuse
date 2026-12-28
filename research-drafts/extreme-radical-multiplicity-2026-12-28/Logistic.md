# A larger population from mean distance

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Earlier diameter construction](Capacity.md) · [Quartic count](Quartic.md)

## Two improved lower bounds

Let $N(Y)$ count the **distinct** integers
$$
 \operatorname{rad}\big(rs(s^4-r^4)\big)\le Y\le ((s+r)/2)^4,
 \qquad 0<r<s,\quad r,s\text{ odd and coprime}.
$$
For sufficiently large $Y$ these are exactly the radicals with three sorted witnesses at the sharp three-mark budget. Write $E_D^{\rm rad}$ for the number of different radicals in the [general population](README.md). For any fixed configuration of $d\ge3$ distinct rational marks let $b=d-2$. Then
$$
 \boxed{\limsup_{Y\to\infty}\frac{\log(2+N(Y))\log\log Y}{\sqrt{\log Y}}\ge2\sqrt e,\qquad
 \limsup_{Y\to\infty}\frac{\log(2+E_D^{\rm rad}(Y))\log\log Y}{\sqrt{\log Y}}\ge4\sqrt{e/b}.} \tag{1}
$$
Here $e=\exp(1)$. The previous coefficients were $2\sqrt2$ and $4\sqrt{2/b}$. We use many short pairs in a bin. The difficulty is that the bin is selected **after** imposing a very fine real constraint. Our mean bound holds for every subfamily.

## The inequality that survives selection

Let $F(x)=1/(1+e^{-x})$ be the logistic distribution function, $f=F'=F(1-F)$, and
$$
 V(x)=-\log f(x)=2\log(2\cosh(x/2)).
$$
For independent logistic $Z,Z'$ one has
$$
 \mathbb E|x-Z|=V(x),\qquad \mathbb E|Z-Z'|=2.
$$
For the first identity differentiate both sides and compare at positive infinity. For the second integrate $2F(1-F)=2f$. For any integrable $X$ of distribution function $G$, with an independent copy $X'$ and independent $Z$,
$$
 \mathbb E|X-X'|=2\mathbb E V(X)-2-2\int_{\mathbb R}(G-F)^2\,dx. \tag{2}
$$
Indeed the integrand for $\mathbb E|X-Z|$ is $G(1-F)+F(1-G)$ by cutting the real line between the two values.

Use an input log height $T$ and let
$$
 z=\sqrt{eT},\quad S=\{p:2<p\le z\},\quad k=|S|,\quad P=\prod_{p\in S}p,\quad
 \epsilon=k^{-1/5},\qquad \sigma=(1-\epsilon)T/k.
$$
Form the finite set $\mathcal A$ of rationals with integer exponent vectors satisfying
$$
 u=\prod_{p\in S}p^{a_p},\qquad
 \sum_{p\in S} V(a_p\log p/\sigma)\le(2+\epsilon/4)k. \tag{3}
$$
For **any** probability law on this set, if $u,v$ are independent draws,
$$
 \mathbb E\sum_p|a_p(u)-a_p(v)|\log p\le (2+\epsilon/2)k\sigma. \tag{4}
$$
Apply (2) in each scaled coordinate, using only the pointwise bound (3). No independence across primes is needed.

## Counting vectors

In $\mathbb R^k$ use independent logistic coordinates. With probability $1-o(1)$ their total $V$ lies within $\epsilon k/8$ of $2k$ by finite variance and Chebyshev. The density on that set is at most $\exp(-(2-\epsilon/8)k)$, so its volume is at least $\exp(2k-o(k))$. Round to the rectangular lattice with steps $\log p/\sigma$. Since $V$ is 1-Lipschitz this increases the total by at most $\log P/(2\sigma)=o(\epsilon k)$. Dividing by cell volume gives
$$
 \log|\mathcal A|\ge 2k+k\log\sigma-\sum_{p\in S}\log\log p-o(k).
$$
By the prime number theorem, $k\sim z/\log z$, $k\log z-\log P\sim k$ by integrating the prime count against $dx/x$, and $\sum_{p\in S}\log\log p=k\log\log z+o(k)$ by splitting at $\sqrt z$ as in [Capacity](Capacity.md#lower-bound). Therefore
$$
 \log(|\mathcal A|/P)\ge k(3+\log(T/z^2))-o(k)
 =2k-o(k)=(4\sqrt e-o(1))\frac{\sqrt T}{\log T}. \tag{5}
$$

## Turning the mean into distinct radicals

Take $w=\sqrt k$. By $V(x)\ge|x|$ all $\log u$ lie in an interval of length $O(T)$. Bin them at width $e^{-w}/P$. By (5) some bin has size at least $\exp(2k-o(k))$. For independent uniform choices there, the logarithmic height of the reduced quotient is
$$
 h(u/v)=\tfrac12\Big(\sum_p|a_p(u)-a_p(v)|\log p+|\log(u/v)|\Big).
$$
By (4) its mean is at most $(1-\epsilon/2)T$ for large $T$. Markov gives fraction at least $\epsilon/2$ with $h(u/v)\le T$. Fix an anchor with at least this fraction of partners. Remove equality, orient the quotients to be greater than one and reduce. Multiplicity is at most two with this anchor. Select one dyadic shell at a further cost $O(T)$. We obtain $\exp(2k-o(k))$ or more distinct coprime odd pairs with
$$
 J\le s<2J,\qquad s\le e^T,\qquad
 1\le s-r\le se^{-w}/P,\qquad \operatorname{rad}(rs)\mid P .
$$
In particular $J\to\infty$.

Now $Q(r,s)\le4s^4e^{-w}$. At $Y=\lfloor J^4/16\rfloor$ all three heights qualify and the radicals are distinct by [the sharp list theorem and ordered heights](Three.md#every-triple-and-a-large-supply). Using $\log Y\le4T$ gives the first bound of (1). The margin tends to infinity, so the same bound holds under [Quartic (3)](Quartic.md#a-single-integer-per-triple) with fixed $M,L$, shrinking the budget by a fixed factor if needed.

For the general configuration use the primitive sum $r+(s-r)=s$, of radical at most $se^{-w}$. Send its three marks by a fixed rational projectivity to three members of $D$. As in [the transport argument](Capacity.md#consequences-for-actual-populations), after omitting finitely many inputs the height is comparable to $J$ and $q_D\ll_D J^b e^{-w}$. Choose a sufficiently small fixed $c_D>0$ and budget $\lfloor c_D J^b\rfloor$. All inputs qualify eventually. The [bounded list bound](Support.md#bounded-lists) retains a fixed fraction as distinct radicals. This gives the second bound of (1).

The score (5) exceeds the sharp diameter score because some quotients may be too tall. The proof needs only many partners for one anchor, a conclusion preserved under the fine bin selection by (2).

## The improved constants survive thin-set exclusions

Both bounds in (1) still hold if we insist that $r/s$ in the quartic problem, or the source on the general marked line, avoid any prescribed fixed thin set in [the sense of Escape](Escape.md#two-conclusions). The quartic statement concerns the **parameter** $r/s$, since one output fraction is always a fourth power. Pulling back by inversion or the fixed projectivity, we can impose the exclusions on $s/r$.

Start with the fullest fine bin **before** choosing an anchor. Keep a pool of distinct positive rationals supported on $S$ with the same log width bound. At stage $i$ require that the mean quotient log height under every probability law on the pool be at most $(1-\epsilon/2)T/2^i$. Initially this holds by (4). Take the uniform law and choose one anchor with at least an $\epsilon/2$ fraction of partners of log quotient height at most $T/2^i$. Remove equality and keep one side of the anchor having at least half of the remaining partners. Orient all quotients on this side to be greater than one. This gives distinct candidates with a common orientation.

By [the branch-value argument](Escape.md#the-only-covers-left-are-powers), all excluded images together contribute at most polynomially many of these candidates apart from finitely many cosets $c\mathbb Q^{\times m}$ with $m\ge2$. The proof there only uses the individual height bound for the positive-genus counts. The separation step uses the interval width and support of the candidates. One may include two in the primorial for that step since $e^{-w}/P<1/(2P)$ eventually.

If at least half the candidates avoid the power cosets, delete the other excluded images and pass to the dyadic shell as before. Otherwise choose a most frequent power coset, divide its candidates by one of them and take positive $m$th roots. This gives a new rational pool with the same allowed primes and even smaller log width. Every quotient in it is the $m$th root of an original partner quotient or its inverse. Therefore the mean bound for **all laws** is divided by $m$, and the induction continues.

This cannot take more than $O(\log T)$ steps since the equal law on any two distinct elements has mean quotient log height at least $(\log2)/2$. Each continuation retains at least a fixed multiple of $\epsilon$ times the current size, so the entire loss in log size is $O((\log T)^2)=o(k)$. There are always enough candidates for the deletions just made. Thus the same constants hold. No diameter assumption on a selected subfamily was needed.
