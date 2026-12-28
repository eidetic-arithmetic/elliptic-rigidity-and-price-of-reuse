# Removing the weights on a prescribed list of primes

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Guide](README.md) · [Six orders](Orders.md) · [Reduction to three cubes](Concentration.md)

## A bound independent of prime sizes

Take three rational marks with order three or four rational marks with order two. Other marks may be ignored. Write $r$ for the common order and $S(v)$ for the primes at which at least one chosen reading has valuation not divisible by $r$. Fix any finite set $P$ of primes and $B\ge0$. For $T\ge3$,
$$
\#\{v:\log h(v)\le T,\quad
\sum_{p\in S(v)\setminus P}\log p\le B\}
\le \exp\big(O_D((1+|P|+B)\log(2+T))\big).
$$
No radical budget or weights are required. For example the list can contain $\lfloor\sqrt T\rfloor$ primes each of log size comparable to $\sqrt T$. The discriminant argument of Orders would charge log size of order $T$ before packing. Here the log count costs only $O_D(\sqrt T\log T)$ when $B\le\sqrt T$.

## Proof

Use $K=\mathbb Q(\zeta_3)$ for cubes and $\mathbb Q$ for squares. With $F$ the product of the chosen forms take the smooth completion of
$$
c w^r=F(x,y)/L(x,y)^{\deg F},
$$
where $L$ is a fixed auxiliary linear form. Omit its zero. A source lifts to a rational point on the twist with $c$ representing the class of $F(x,y)$ modulo rational $r$th powers. There are at most $e^B$ choices for the product of the outside primes. For each choice let $\mathcal S$ consist of its prime divisors, the list $P$ and the fixed bad primes, including $r$. There are at most $2r^{|\mathcal S|}$ classes by taking each valuation modulo $r$.

The curves are elliptic by the ramification calculation in [Orders](Orders.md#four-lifts-to-elliptic-curves), taking a branch point as origin. Each twist $E_c$ has good reduction away from $\mathcal S$: locally it becomes the fixed curve over an unramified extension obtained by extracting a root of a unit. Good reduction descends under unramified extension by the good reduction criterion.

For squares use multiplication by two. All four kernel points are rational branch points. For cubes let $\tau:w\mapsto\zeta_3w$ and use $\phi=1-\tau$ over $K$. Its kernel consists of the three rational branch points. We have $1+\tau+\tau^2=0$ since $1-\tau$ is an isogeny. Thus $\phi^2=-3\tau$. In both cases the kernel is isomorphic over $K$ to a product of at most two copies of $\mu_r$.

Kummer theory injects the quotient by the chosen isogeny on $E_c(K)$ into at most two copies of $K^\times/K^{\times r}$. Outside places above $\mathcal S$ these classes are unramified: the isogeny extends to the good abelian schemes and is finite étale there, so division of a local point gives an unramified torsor. Thus valuations are multiples of $r$ outside those places. Taking an $r$th root of the fractional ideal outside the set bounds the dimension by the unit rank with these places inverted plus fixed torsion and the $r$-rank of the localized class group. The field is fixed, so this is $O_D(1+|\mathcal S|)$. In the cubic case the index of $\phi^2$ is at most the square of the index of $\phi$ by applying $\phi$ to the quotient. This bounds the index of multiplication by three. In both cases Mordell–Weil gives rank $O_D(1+|\mathcal S|)$.

Over a degree at most $r$ extension of $K$ rescale $w$ to identify the twist with the fixed curve, preserving origin and projection to the line. On that fixed curve the pullback of the height from the line corresponds to an ample divisor. Thus canonical heights of the lifts are $O_D(1+T)$ independently of $c$. Northcott in bounded degree on the fixed curve bounds torsion uniformly and separates nontorsion points from zero in the canonical norm. Lattice packing as in Orders gives $(2+T)^{O_D(1+|\mathcal S|)}$ possibilities per twist. Since $|\mathcal S|\le |P|+B/\log2+O_D(1)$, summing proves the assertion.

## How much diversity would a counterexample need?

In the [diagonal cubic test](Concentration.md#a-single-diagonal-equation-for-the-remaining-upper-bound) the exceptional primes are contained in the prime support of $abc$ (the three coefficients). Write $T=\log H$. For a fixed constant $K>0$, allow a dictionary of at most $\exp(K\sqrt T)$ lists, each of size at most $K\sqrt T$. For each solution the list may be chosen separately, with outside product at most $\exp(K\sqrt T)$. All these solutions together, even counted without weights, cost at most $\exp(O_{D,K}(\sqrt T\log T))$. The same conclusion at exponent $1/2+o(1)$ holds if $\sqrt T$ in these allowances is replaced throughout by $T^{1/2+o(1)}$.

More quantitatively, if a collection has clipped mass $M$, a dictionary with list sizes at most $m$ and outside log budget $B$ needs at least
$$
M\exp(-O_D((1+m+B)\log(2+T)))
$$
lists. A mass $\exp(T^{1/2+\delta})$ for a fixed $\delta>0$ would therefore persist up to a factor $1-o(1)$ after deleting every solution covered by any one such dictionary of half-exponent size. Taking a different unrestricted list for every point would erase the saving.
