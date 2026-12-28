# Charge only the primes that survive cancellation

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Guide](README.md) · [Diameter and the fixed-list optimization](Capacity.md)

## The entropy optimum

For positive rationals $x,y$, let $R(x,y)$ be the radical of the product of numerator and denominator of $x/y$ in lowest terms. Let $X,X'$ be independent with the same law on a finite set of positive rationals with pairwise reduced log heights at most $T$. Entropies use natural logs. Then
$$
\sup\big\{H(X)-\mathbb E\log R(X,X')\big\}
=(4\sqrt2+o(1))\frac{\sqrt T}{\log T}.
$$
Both the law and its support may vary. The lower bound follows from the [fixed-list construction](Capacity.md#lower-bound) with uniform probability, since every quotient costs at most the whole prime list. The upper bound needs to account for possibly very different cancellations in different pairs.

## A local inequality

Fix $p$. The integer $V=v_p(X)$ has atoms of masses $\mu_i$. Reveal the value if its mass is at least $\tau=p^{-1/10}$ and a single symbol otherwise. Call this observation $Z$ and write $w$ for the probability of that symbol, $u=1-w$. Then
$$
H(Z)+(1-\tau)w\log p\le (1-\textstyle\sum_i\mu_i^2)\log p+O(1/p)
\tag{1}
$$
with an absolute constant.

Indeed with $\nu$ the law conditional on a revealed integer, and $D=1-\sum\nu_i^2$, disagreement probability is at least $(1-\tau)w+uw+u^2D$, since unrevealed atoms contribute at most $\tau w$ to agreement. Take terms involving $\nu$ as zero for $u=0$. We must pay the binary entropy $h(w)$ and $uH(\nu)$. It suffices to check large primes, since $Z$ has at most $1+1/\tau$ choices.

If $u<1/2$ and positive, $u\ge\tau$, so $h(w)+uH(\nu)\le u(1+2\log(1/\tau))\le uw\log p$. If $u\ge1/2$, then $H(\nu)\le D\log(1/\tau)/(1-\tau)$ by applying the decreasing function $-\log x/(1-x)$ to each nonzero probability, all at least $\tau$. Thus $uH(\nu)\le u^2 D\log p$. For $w\ge1/\log^2 p$ use $h(w)\le w(1+2\log\log p)\le uw\log p$. For smaller $w$, maximize $h(w)-w(1-1/\log^2 p)\log p$ over the unit interval to get $\log(1+p^{-1+1/\log^2 p})=O(1/p)$. This proves (1).

## Conditioning leaves a diameter problem

Only varying primes need be used. They are at most $e^T$ individually, so the sum of errors in (1) is $O(\log(2+T))$ by the prime harmonic sum. Condition on the entire vector of observations. Let $S$ be the primes that gave the unrevealed symbol. In each cell all other exponents are fixed. A prime in $S$ could be fixed too, in which case retaining its charge only decreases the score and it may be dropped for the upper bound. By the chain rule and subadditivity, with $A_Z$ the conditional support,
$$
H(X)-\mathbb E\log R(X,X')
\le \mathbb E\left[\log |A_Z|-\sum_{p\in S}(1-p^{-1/10})\log p\right]+O(\log(2+T)).
$$
Here independence of the two draws gives the exact disagreement probability at each prime. Exponents within a draw need no independence.

The discounted charge in brackets has the same upper asymptotic as in [the volume bound](Capacity.md#upper-bound-and-stability). Here are details to ensure uniformity over cells. Put $z=\sqrt{2T}$. For nonnegative score the first lattice sum there, with $1/(z\log z)$, still gives $\sum_{p\in S}\log p=o(T)$: above $T^{3/4}$ the local log term is at most $-\tfrac15\log p$ for large $T$, and the smaller primes cost $O(T^{3/4}\log T)$. The cube and difference-body argument therefore gives the same bound with the summands replaced by
$$
\log(z\log z/(p\log p))+p^{-1/10}\log p.
$$
All are negative for $p>2z$ for large $z$, and below $2z$ the total added cost is $O(z^{9/10}\log z)=o(z/\log z)$. This proves the claimed optimum.

## What this does and does not count

A uniform pool of $N$ entries satisfies $\log N\le\mathbb E\log R+(4\sqrt2+o(1))\sqrt T/\log T$. In particular even a cap on the **geometric mean** of the actual reduced supports suffices in place of one common prime product in the score bound. A mean cap alone need not guarantee that a particular close pair has low cost. The theorem controls the global average, not the conditional distribution inside a chosen short interval.

## Dense sets of cheap pairs

There is a second half-exponent law which handles a cost chosen **after** seeing the pair. For any such finite support $A$ set $K_{xy}=1/R(x,y)$. Then
$$
\sup_A \log\|K\|_{2\to2}\asymp\frac{\sqrt T}{\log T}.
$$
Only order of growth is asserted here. The uniform vector on the fixed-list examples gives the lower bound $|A|/P$ for the norm.

For the upper bound translate all exponent vectors by one of them. Then their weighted absolute sums are at most $2T$. Set $\sigma=1/(z\log z)$ with $z=\sqrt{2T}$. Dampen each row and column by $\exp(-\sigma\sum |a_p|\log p/2)$. Undoing the two diagonal factors costs at most $\exp(2\sigma T)$ in operator norm. The damped matrix is a principal submatrix of a tensor product on the varying prime coordinates. The factor at $p$ on integer indices is
$$
(1-1/p)\operatorname{diag}(p^{-\sigma|i|})+p^{-1}vv^\top,\qquad v_i=p^{-\sigma|i|/2}.
$$
Use any finite truncations containing all indices and zero. These factors are positive semidefinite. Their norms are at most $1+2/[p(p^\sigma-1)]$ by separating the diagonal from the rank-one term.

For $p\le 8z$ the logarithms of these bounds sum to $O(z/\log z)$. Indeed up to $\sqrt z$ use $O(\log z)$ each, and above that use $\log(1+4z/p)$, summing in dyadic ranges with $\pi(t)\ll t/\log t$.

For $p>8z$ the diagonal plus rank-one representation gives a sharper test. For $L>1$ the norm is at most $L$ if
$$
\frac1p\sum_i\frac{p^{-\sigma|i|}}{L-(1-1/p)p^{-\sigma|i|}}\le1
$$
by weighted Cauchy–Schwarz. Put
$$
\Delta=\exp(-p\sigma\log p/8)+16/(p^2\sigma),\qquad L=1+\Delta.
$$
The zero term is $1/(1+p\Delta)$. For the other terms, replace $1-1/p$ by one in the denominator, and bound the decreasing sum for positive indices by the integral from zero. Including negative indices gives at most
$$
\frac{2}{p\sigma\log p}\log(1+1/\Delta).
$$
If $p\Delta\ge1$, this is at most $1/4+2\log(2)/(p\sigma\log p)<1/2$. Otherwise $\Delta\ge p^{-2}$, so the expression is at most $6/(p\sigma)\le p\Delta/2$. Either way the sum fits. Finally $\sum_{p>8z}\Delta\ll z/\log z$ by summing $\exp(-p/(8z))$ on dyadic ranges and using $\sum_{p>8z}p^{-2}\ll 1/(z\log z)$. This proves the norm bound.

Consequently for **any** two subsets $B,C$ of the pool, the number of ordered pairs in $B\times C$ with $R(x,y)\le R_0$ is at most
$$
R_0\sqrt{|B||C|}\exp(O(\sqrt T/\log T)).
$$
In particular if $N=|A|$ with $\log N\gg\sqrt T/\log T$ by a factor tending to infinity, then for each fixed $\delta>0$ the fraction of pairs of cost at most $N^{1-\delta}$ is at most $N^{-\delta+o(1)}$. This applies inside any putative super-half-exponent extreme crowd: use a fixed rational projective coordinate, omit zeros and poles and identify signs with multiplicity at most two. By the one-line height bound $h^{b/2}\ll_D Y$, the diameter parameter can be taken $T=O_D(\log Y)$ for a fixed coordinate. Thus any counterexample must have expensive quotients on almost every pair, even though each individual source is extreme.
