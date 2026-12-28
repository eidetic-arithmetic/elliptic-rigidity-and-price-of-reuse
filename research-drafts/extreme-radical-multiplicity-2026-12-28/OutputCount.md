# Counting different outputs of an entire array

**Jason Gray and Nick Etz** · Research notes with OpenAI ChatGPT and Luna assistance

[Guide](README.md) · [The bounded partner theorem](AllMultipliers.md#a-bounded-list-against-every-multiplier-at-once)

## A linear image bound with one large support

Fix $M,L\ge1$ and $0<\alpha<1$. Take **any** population of $N$ sorted sums at $q\le Y\le MC$, and set $T=\log Y$. Use any of the six ratios from [Shared depth](SharedDepth.md#a-formula-on-the-original-population) at each input. For each ordered pair keep up to $D\ge1$ outputs of the form
$$
 z=\lambda x^a y^b,\quad 1\le |a|,|b|\le L,\quad
 h(\lambda)\le cT,\quad s(z)\le cT,\qquad
 \max(r(x),r(y))\ge\alpha T.                                  \tag{1}
$$
Here $r$ is the log radical of numerator times denominator, $s$ the log radical of all three readings minus log height, and $h$ log height. The nonzero rational multiplier, both orders and both integer powers can be chosen separately on each use. The constant $c>0$ can depend on $M,L,\alpha$. As usual omit the three marks.

**The number of different outputs is $O_{M,L,\alpha}(ND)$.** In particular an entire square of choices, with one result returned in each cell, gives only linearly many different hits. No output height cutoff or common output budget is needed. The [complete array](AllMultipliers.md#an-actual-complete-array-if-one-support-is-dropped) shows the linear order is sharp for $D=1$, even when all three lists pass the same sharp budget.

More precisely, orient each use so $r(x)\ge\alpha T$. At each fixed first vertex there is a bounded list of second vertices and a bounded list of output values such that **every** eligible cell uses a listed vertex or returns a listed value. This assertion allows unlimited tries in each cell.

Indeed put $X=x^a$, $V=y^{-b}$, so $z=\lambda X/V$. The heights of $X,V$ lie between $T/2$ and $2LT$ for large $T$, and $s(X),s(V)=O(1)$ from above by the power estimate. For $r(V)\ge\alpha T/3$ apply [All multipliers (1)](AllMultipliers.md#a-bounded-list-against-every-multiplier-at-once) to $X,V$, giving a bounded list of $V$ and hence second vertices. Otherwise
$$
 r(z)\ge r(X)-r(V)-2h(\lambda)\ge\alpha T/3
$$
for small enough $c$. Since $2h(z)\ge r(z)$ and $h(z)\le(4L+1)T$, apply the very same theorem to $X,z$ with output $V=\lambda X/z$. This time it gives a bounded list of **values** $z$. Choose $K$ covering both applications and $c$ less than both resulting thresholds and $\alpha/6$. Take the finite union over the orders and powers. Summing the two lists with respective costs $D,1$ proves the claim.

## Quadratic image with two small supports

There are also two disjoint lists of $N$ actual sharp hits each at one budget $Y$ with **all $N^2$ products different and all sharp hits at one budget $Z$**. Here $\log Z\sim 2\log Y$, $\log N=(\log Y)^{1/2+o(1)}$ and the multiplier is always one. Both inputs use little prime weight in the chosen orientation. This demonstrates a change in the number of distinct outputs, beyond the change in the number of admissible pairs.

Use the first $m$ primes of product $P$ with last prime $p$. In [the single-bin argument](../../ops/repo-map-2026-12/research-opportunities/Extreme-Height.md#a-crowd-beyond-the-threshold) allow $0\le e_\ell<64\ell$ in place of $4\ell$. There are $64^m P$ distinct smooth integers, their logs in $[0,64p\log P]$. One interval of width $2^{-m}/P$ contains at least $32^m/O(p^2)$ of them. Divide the others by the largest integer there, obtaining distinct $s_i<1$ with $1-s_i\le 2^{-m}/P$.

As in the [complete array](AllMultipliers.md#an-actual-complete-array-if-one-support-is-dropped) take one such $s$, $U=p^2\log^2 p$, $k=\lceil U/h(s)\rceil$ and $t_i=s^k s_i=a_i/b_i$ in lowest terms. Then $\log b_i=U+O(p^2)$ and $1-t_i\le(k+1)2^{-m}/P$. First retain one of the at most $3^m$ patterns of **signs of all prime valuations**, allowing zero. Then take one dyadic interval $J\le b_i<2J$. These operations leave $\exp(\Omega(m))$ points. The sign choice makes every product denominator exactly $b_i b_j$.

Inside this set choose a subfamily with all unordered products distinct, including squares. After $l$ choices at most $l^3+l^2+l$ values are forbidden by a new collision or repetition. Indeed a new product $vu$ could equal an old product, or $v^2$ could equal an old product. Positive square roots are unique. Collisions involving $v$ on both sides require repetition. Thus a greedy choice still gives $\exp(\Omega(m))$ points. Retain $2N=\exp(\Theta(m))$ and split into two lists of equal length.

For any of these fractions or any cross product $t$ of reduced denominator $b$, the radical is at most $P b(1-t)\le 2(k+1)2^{-m}b$. Hence $Y=\lfloor J\rfloor$ and $Z=\lfloor J^2\rfloor$ work for the input and output lists respectively. Every fraction and product is above one half for large $m$, so sorting preserves distinctness. As $m\sim p/\log p$ this proves the stated exponent. Even the product population uses a single prime list on the selected two readings. Its size is still at the half exponent.

## Testing the unrestricted claim

For any proposed excess, both [handoff deletions](../../ops/repo-map-2026-12/research-opportunities/Tour-Handoff.md#start-with-the-survivors) preserve the upper bound (1) on the image. The [balanced three-mark populations](Certificates.md#two-expensive-families) meet the one-support test in every order. For the [random lists](RandomSupports.md) the close ratios need not meet it. The quadratic example fails both deletions, since even on the output side the log product of the two prime supports is $O(p)$ and the direct divisibility record of those two readings is cheap. Even the trivial quadratic count preserves the double-log exponent in one generation. The difference between the two bounds matters for [growing numbers of generations](Generations.md). The proof cannot bound an independent supply of hits lacking this generation mechanism. The unrestricted upper exponent stays one.
