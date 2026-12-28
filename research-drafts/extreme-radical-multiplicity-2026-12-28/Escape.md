# Balanced crowds outside every fixed thin set

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Guide](README.md) · [Loss formula](Transport.md#a-conservation-law) · [Optimized construction](Capacity.md#lower-bound)

## Two conclusions

Use the notation $d,b,D,h,q_D,E_D$ of the guide. A thin set here is contained in the union of a finite set and finitely many images of rational points of curves under maps to the projective line of degree greater than one, all over $\mathbb Q$. One can use smooth projective geometrically integral curves by normalization, adding finitely many exceptions. Irreducible curves not geometrically integral contribute only finitely many rational images since rational points lie on intersections of conjugate components.

1. **No finite catalog suffices.** For any thin set $Z$, excluding $Z$ preserves the lower limsup coefficient $4\sqrt{2/b}$ in [the common-budget bound](Capacity.md#consequences-for-actual-populations). This concerns sources and also distinct radicals.
2. **Balance and escape together.** Prescribe any three marks of $D$. There are budgets $Y_i\to\infty$ and sets $A_i$ of extreme sources, with distinct radicals within each set, such that
$$
|A_i|\ge\exp((\log Y_i)^{1/2-o(1)}).
$$
Every fixed thin set misses **all** of $A_i$ eventually. Uniformly on these sets the three specified radicals are $h^{1/3+o(1)}$ and every other fixed rational linear reading is $h^{1+o(1)}$, apart from proportional copies of the three. Thus even after excluding any fixed finite list of nonlinear rational parametrizations, no fixed invertible rational linear change can expose two subpower radicals. The second assertion does not retain the first assertion's numerical coefficient.

## The only covers left are powers

Start on the line marked at $0,1,\infty$. In [Capacity](Capacity.md), put $z=\sqrt{2T}$, $P=\prod_{p\le z}p$, $s=\lambda\sqrt T/\log T$ with $0<\lambda<4\sqrt2$. Before the last height grouping we have a set of positive rationals $B$ containing $1$, with
$$
1\le t\le\exp(e^{-s}/P),\qquad
\log h(t/t')\le T,\qquad
\operatorname{rad}(\mathrm{num}(t)\mathrm{den}(t))\mid P .
$$
Its size is at least $\exp((4\sqrt2-\lambda-o(1))\sqrt T/\log T)$. Here $h$ uses the reduced fraction. The argument below is uniform for any set satisfying these restrictions. For $t=x/y>1$, $q\le P(x-y)\le e^{-s}x$.

Given a fixed thin set, images from genus at least two are finite by Faltings. A fixed genus-one curve with rational points contributes $O((1+T)^C)$ images of log height at most $T$. Indeed choose a rational origin. The pullback of $\mathcal O(1)$ is ample, so its height bounds the canonical height by $O(1+T)$ since a sufficiently large multiple dominates the divisor of the origin by an ample divisor. Count lattice points by Mordell–Weil and positive definiteness modulo torsion. Genus-zero curves with a rational point give rational functions.

For any fixed $C>0$ at most $O_C(1)$ members have height $\le P^C$, by [separation](Transport.md#a-separation-lemma-inside-one-logarithmic-interval) after clearing common denominators with primes of $P$. A rational function $f$ of degree $n>1$ with a branch value outside $0,\infty$ supplies only a bounded number of members.

Indeed, if there were arbitrarily many, we could extract $t=f(w)$ with $\log P=o(\log h(t))$ by separation. Then both marked readings $0,\infty$ have radical $h(t)^{o(1)}$, and the reading at $1$ carries its full exponent by the three-mark inequality. For a branch value outside $0,\infty$ take the rational irreducible form $G$ of its Galois orbit, of degree $g$. If the branch value is $1$ use this last full exponent. Otherwise [the extra-factor lemma](Transport.md#a-conservation-law) gives $\operatorname{rad}|G(t)|=h(t)^{g+o(1)}$ using primitive coordinates. But the pullback of $G$ has a repeated factor. Its reduced degree is at most $ng-1$, giving the upper bound $O_f(h(w)^{ng-1})$ for that radical, contrary to $h(t)\asymp_f h(w)^n$.

Ramification above just $0,\infty$ forces both fibers to be singletons by Riemann–Hurwitz. Both points are rational by uniqueness. Sending them to zero and infinity shows that the image off those two values is a coset $c\,\mathbb Q^{\times n}$.

## Removing the powers without losing the exponent

Let there be $k$ fixed power cosets. If at least half of $B$ lies outside them, remove the other thin images and $1$. These cost only a polynomial in $T$. Otherwise a single coset of exponent $n\ge2$ contains at least $|B|/(2k)$ entries. Divide these by their smallest member and take positive $n$th roots. The new entries are distinct rational numbers supported on the same primes, include $1$, and obey the same log interval bound. **Every retained pairwise log height is divided by $n$** because rational powering in lowest terms is exact. Repeat against the original list.

After at most $O(\log T)$ steps the log diameter would be below $\log 2$, impossible for two distinct entries. The total loss in size is at most polynomial in $T$, so more than two entries always remain. Thus the procedure must stop with the desired escape. The outputs need not belong to the original bin, but obey all its numerical bounds. Select one dyadic height shell as in Capacity. Transfer by a fixed projectivity to any three of $D$, having first pulled the thin restrictions back by that projectivity. This proves assertion 1, including the distinct-radical conclusion by [bounded lists](Support.md#bounded-lists).

## A map of coprime degree with three almost equal losses

On $E:y^2=x^3+1$, projection to $y$ is the quotient by the order-three automorphism $x\mapsto\zeta_3 x$ over the algebraic closure. It has index three at $(0,\pm1)$ and the origin at infinity, and is unramified elsewhere. Multiplication by a prime $\ell>3$ commutes with this automorphism. Thus
$$
y([\ell]P)=f_\ell(y(P))
$$
for a rational function of degree $n=\ell^2$ over $\mathbb Q$. Indeed the invariant field over the algebraic closure is generated by $y$, the identity descends by uniqueness, and degrees multiply. Multiplication is étale and permutes the three fixed points, a subgroup of order three.

Over each of $-1,1,\infty$ there is one unramified point of $f_\ell$ from that permutation. The other $n-1$ preimages upstairs on $E$ form triples under the automorphism, giving $(n-1)/3$ points of index three downstairs by the local degree formula. There is no other branching. Consequently each ramification contribution equals $2(n-1)/3$.

Identify the original three marks with these three by a projectivity, and send the three outputs to the specified target marks by another. For each fixed $\ell$, the two input small radicals and one full radical have losses $1,1,0$ up to $o(1)$ on the growing selected shells, by separation and the sum rule. The [transport formula](Transport.md#a-conservation-law) makes the three output radical exponents, up to permutation and $o(1)$,
$$
\frac13-\frac1{3n},\quad \frac13-\frac1{3n},\quad \frac13+\frac2{3n}.
$$
All other fixed readings have full exponent. The exact one-sided comparison in Transport keeps the common budget gain up to a constant for each fixed map. The shell transfer in Capacity works verbatim in degree $n$, with a fixed multiplicity at most $n$.

## Why a forbidden cover cannot reappear

Given finitely many forbidden covers, choose $\ell$ larger than all their degrees. The inverse image of their thin set under the composite map above is still thin. For each cover of degree $m$, the two function field extensions of the target have coprime degrees $m,n$, even over the algebraic closure. Their compositum has degree divisible by both and at most $mn$. Thus the fiber product is generically geometrically integral and its normalization maps to the input line with degree $m>1$. Rational pairs lift away from finitely many singular points. Add the finitely many images of those exceptions and inverse images of forbidden singletons. Apply the power-removal argument to this input restriction.

Finally enumerate the countably many covers, rational singletons and fixed rational readings. At stage $i$ take the first $i$ restrictions and a prime $\ell_i>i+3$ also exceeding the listed degrees. Fix $\lambda$, for example one. With this stage fixed take $T$ sufficiently large that all listed exponent errors are below $1/i$, the new budget exceeds the previous one, and the distinct population is at least $\exp((\log Y_i)^{1/2-1/i})$. This is possible by the positive fixed-stage coefficient in units $\sqrt{\log Y}/\log\log Y$. This order of choices needs no uniform constants in the covers or the prime. It proves assertion 2.
