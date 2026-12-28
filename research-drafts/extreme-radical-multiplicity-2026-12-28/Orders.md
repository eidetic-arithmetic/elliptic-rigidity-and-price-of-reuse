# Six ways to spend two units of radical loss

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Thread](README.md) · [Changing maps](Moving.md)

## Test the exponents themselves

At each mark prescribe an order $r_i\in\{1,2,3,\ldots,\infty\}$. Charge a prime once if **some** $v_p(L_i)$ is not divisible by $r_i$. For infinity only valuation zero passes. Let $W$ be the product of charged primes. Put $1/\infty=0$ and
$$
\kappa=\sum_i(1-1/r_i).
$$
We have $q_D\le W\prod_i |L_i|^{1/r_i}\ll_D W h^{d-\kappa}$. Thus $\kappa=2$ is the critical case. For fixed orders with $\kappa>2$ and $\log W=o(\log h)$ only bounded heights are possible by the [marked-line inequality](Transport.md#a-conservation-law).

At equality, dropping order one and permuting, the entire list is
$$
(\infty,\infty),\quad(2,2,\infty),\quad
(3,3,3),\quad(2,4,4),\quad(2,3,6),\quad(2,2,2,2).
$$
Each nontrivial term costs at least one half. For three terms the reciprocals sum to one, so the smallest order is two or three. With two first, the remaining reciprocals sum to one half, giving the three possibilities with next order two, three or four. With three first all are three. The list classifies the prescribed divisibilities, not all ways in which a source can be extreme.

**Theorem.** For any of these patterns on fixed rational marks, $T\ge3$, $B\ge1$, the number of sources with $\log h\le T$ and $\log W\le B$ is at most
$$
\exp\big(O_D((1+B)\log(2+T))\big).
$$
No radical constraint is needed. In particular for every fixed $K>0$, the union of these tests with $B=K\sqrt{\log Y}$ among extreme sources has limsup exponent exactly $1/2$. For the lower bound use the two smooth readings of [the powered ratios](Certificates.md#matching-lower-exponent-by-rescaling-every-ratio) with infinity orders. For the upper use $\log h\ll_D1+\log Y$. The same statements hold for distinct radicals. We make no matching lower claim for each pattern separately.

## A counting lemma for the lifts

Let $S$ include the primes of $W$ and a fixed finite set including bad model primes and those of the chosen auxiliary equations. We count over all fields of bounded degree ramified only in $S$. There are $\exp(O_D(1+B))$ possibilities. Indeed $\sum_{p\in S}\log p\le B+O_D(1)$. In bounded degree the discriminant exponent at a prime is bounded in terms of the degree alone by the different bound $v_{\mathfrak p}(\mathfrak D)\le e-1+e v_p(e)$. Thus the absolute discriminant is at most $\exp(O_D(1+B))$. The classical polynomial field count in fixed degree suffices. To recall the argument, embed the ring of integers as a lattice in Minkowski space. Nonzero vectors have norm bounded below by an absolute constant by the norm product. Minkowski's second theorem gives a rational basis of integral elements of length $O_D(\sqrt{|\mathrm{disc}|})$. A linear combination with bounded integral coefficients separates all embeddings by avoiding the finitely many pairwise equality hyperplanes on a fixed grid. Its monic minimal polynomial has integral coefficients of polynomial size in the discriminant. Each polynomial gives only boundedly many embedded choices.

For any one such field $L$ we need two bounds.

* **Units outside $S$.** The $S$-unit rank is $O_D(1+|S|)$ by Dirichlet's unit theorem with finite places. In the logarithmic embedding the absolute logarithmic height gives a norm after quotienting by roots of unity, using the sum of the weighted absolute logs divided by twice the degree. Distinct lattice vectors have a uniform positive separation by Northcott in bounded degree. The torsion is uniformly bounded for the same reason. Packing disjoint balls therefore bounds the number of units of log height $O_D(1+T)$ by $(2+T)^{O_D(1+B)}$.
* **A fixed elliptic curve $E$.** Enlarge $L$ by the fixed field of the two-torsion and include the fixed bad primes and two in $S$. This keeps the degree bounded and log discriminant $O_D(1+B)$. The rank is $O_D(1+B)$. Indeed two-descent injects $E(L)/2E(L)$ into two copies of $L^\times/L^{\times2}$ unramified outside $S$ and the infinite places. The Kummer classes are unramified at the other primes because multiplication by two is finite étale on the good proper model there. These squareclasses have even valuations away from $S$. Taking the square root of their ideal outside $S$ maps them into the two-torsion of the $S$-class group with kernel given by $S$-units modulo squares. The latter has dimension $O_D(1+|S|)$, and the log class number is $O_D(1+B)$ by Minkowski's ideal bound and polynomial growth of the number of ideals of bounded norm in bounded degree (compare the zeta series at two with $\zeta(2)^{[L:\mathbb Q]}$). This proves the rank estimate by Mordell–Weil. The square root of the canonical height is a norm modulo torsion with uniform positive lattice separation, by Northcott on the **fixed** curve in bounded degree. The same packing argument bounds the number with canonical height $O_D(1+T)$ by $(2+T)^{O_D(1+B)}$.

There are at most $e^B$ choices for $W$. The costs of fields and supports are absorbed in the theorem.

## Two lifts to units

Coordinate changes sending three rational marks to $0,1,\infty$ change the individual valuations in primitive homogeneous coordinates only at fixed primes: both the matrix and its inverse are integral away from those primes and marked equations change by fixed scalars. For two infinity orders send those marks to zero and infinity. The ratio is an $S$-unit.

For $(2,2,\infty)$ put the two order-two marks at zero and infinity and the remaining mark at one. Write the affine coordinate as $t$. Outside $S$ its valuations are even and it never reduces to one. Thus $w=\sqrt t$ lives in a field of degree at most two unramified outside $S$ after including two. Then
$$
u=(1+w)/(1-w)
$$
is an $S$-unit. At poles of $w$ the two valuations cancel, and where it is integral neither factor vanishes in reduction. The height of $u$ is $O_D(1+T)$ on the log scale and it determines $t$.

## Four lifts to elliptic curves

For a finite pattern let $m$ be the least common multiple of its orders. Choose an auxiliary rational linear form $L$ and consider the smooth projective normalization of
$$
w^m=\prod_{r_i>1} L_i^{m/r_i}/L^a,\qquad a=\sum_{r_i>1} m/r_i.
$$
Here $a$ is a multiple of $m$. A mark of order $m$ has exponent one, so the cover is geometrically integral and has a rational point over that mark by total ramification. The only branching is at the indicated marks with indices $r_i$. Riemann–Hurwitz gives $2g-2=-2m+m\kappa=0$. Choose the rational point as origin on this fixed elliptic curve.

Omit the single auxiliary zero and include primes dividing $m$ in $S$. At every prime outside $S$ the right side has valuation divisible by $m$. On removing an $m$th power the equation is extraction of a root of a local unit, hence unramified. A lift is defined over a field of degree at most $m$ with exactly the required ramification restriction. Its canonical height is $O_D(1+T)$ by comparison with the ample height pulled back from the line. The counting lemma finishes the proof.

## Allow these tests before a moving map

One may also take **any fixed finite list** of these marked test lines as possible inputs to the [moving-map theorem](Moving.md), permitting $\log W+l(f)\log 2\le K\sqrt{\log Y}$. The uniform bound on the input height there is independent of which test is applied. The number of maps is at most $\exp(O_K(\sqrt{\log Y}))$. Summing the present theorem over all maps keeps the upper half exponent. The union with the earlier divisibility test therefore still has the exact half exponent. The unresolved case has no such small description at the relevant scale.
