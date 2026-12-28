# Four independent elliptic points from every occupied quartic radical

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance, building on the Astra and Sol line arguments

[Guide](README.md) · [Three sums](Three.md) · [Line spacing](IndependentLines.md#spacing-along-the-entire-line)

## The two elliptic curves have different jobs

For all sufficiently large common budgets $Y$, the [sharp theorem](Three.md#the-sharp-list-size-and-a-gap) gives at most three sorted primitive sums $A+B=C$ on each $q=\operatorname{rad}(ABC)\le Y\le C$. Here is the reconstruction.

* Nearly full overlap forces a fixed exceptional curve by OpenAI Theorem A on the marked square. In the limit of full relative overlap, height comparison on its normalization gives equal projection degrees $d$. The union of the two reduced marked pullbacks has log canonical degree at most $d$ by the same theorem on the normalization. Riemann–Hurwitz forces the two pullbacks to coincide and both covers to be unramified off the three marks.
* Uniformize the common punctured source. The two modular lambda coverings differ upstairs by a half-plane automorphism commensurating the level-two group. The parabolic fixed points force a rational matrix up to scalar. Thus the two Legendre curves are geometrically isogenous. Negative valuations of $j$ detect precisely the odd primes of the radical, and two always occurs. This also proves the [uniform gap](Three.md#why-near-equality-forces-a-modular-correspondence) by contradiction.
* At large height the curves are non-CM. A primitive geometric isogeny has cyclic rational kernel since Galois acts by signs on geometric Hom. Between full rational two-torsion vertices extend the cyclic path by a different order-two line at either end, giving cyclic degree $4n$. Mazur–Kenku leaves $n=1,2,3,4$. A degree-three edge excludes any third vertex. Otherwise degree four factors through a full vertex and nonbacktracking paths of two-isogenies are cyclic, hence have length at most two. Only outer roots can give full neighbours by the quotient discriminant. Thus at most three vertices occur, one sorted sum each. See [the graph proof](Three.md#the-three-vertices).
* Two neighbours at the middle vertex require its parameter and complement to be squares. The [primitive Pythagorean parametrization](Three.md#every-triple-and-a-large-supply) gives precisely the three numbers below, up to complements. Their strictly decreasing reduced heights are $s^4,((s^2+r^2)/2)^2,((s+r)/2)^4$, so the extremes recover the pair. Factoring the differences gives the same radical for all three. The sharpness construction supplies infinitely many budgets.

Now take **every** coprime odd pair $0<r<s$ with
$$
 F=rs(s^4-r^4),\quad Q=\operatorname{rad} F\le Y\le ((s+r)/2)^4,\quad T=\log Y .
$$
Use a different curve, the fixed $E:v^2=u^3+1$. Put
$$
 t=r/s,\quad D=-4t(1-t^4)=-4F/s^6,\quad w=\sqrt[3]D\ \text{real},\quad L=\mathbb Q(w).
$$
For all sufficiently large $Y$ we have the following conclusions.

1. $L$ has degree three. The three witnesses give independent points in $E(L)$ modulo torsion. A fourth point independent of those three belongs to $E(L(i))$ and is negated by complex conjugation.
2. Their canonical height pairing matrix is $(T/3)I_4+o(T)$, uniformly. In fact all off-diagonal entries are bounded absolutely.
3. Each field occurs only boundedly many times. Taking one pair per field, the four-point groups for different fields are mutually orthogonal over the whole selection. Thus the number of **distinct fields realized with the displayed budget** has exactly the unrestricted exponent, and we may simultaneously retain four independent points per field.

## The cubic support is large

Write $R=\prod_{3\nmid v_p(F)}p$. We have $\log Q=T+o(T)$ and $4\log s=T+o(T)$ by the marked-line inequality at $t^4$. Since $F\le s^6$,
$$
 3\log Q-2\log R\le\log F\le(3/2+o(1))T,\qquad
 \log R\ge(3/4-o(1))T.                                        \tag{1}
$$
The support of the cube class of $D$ agrees with $R$ away from two. In particular the class is nontrivial. This estimate uses the entire quartic condition, including the smallest height.

## The actual points

In the order outer, outer, middle put
$$
 X=t^4,\qquad Z=((1-t)/(1+t))^4,\qquad Y_0=(2t/(1+t^2))^2 .
$$
Their real lifts under $\pi=(1+v)/2$ and an extra point are
$$
 \begin{aligned}
 P&=(tw,2X-1),\\
 R_1&=(2(1-t)w/(1+t)^3,2Z-1),\\
 S&=(-w^2/(1+t^2)^2,2Y_0-1),\\
 J&=\left(\frac{(1+t^2)w}{4t(1-t^2)},
            \frac{i(t^4-6t^2+1)}{4t(1-t^2)}\right).
 \end{aligned}                                                \tag{2}
$$
Substitution gives the curve equation in each case. Taking a complement negates the corresponding lift. Each $v$ is a fixed rational function of degree four over $\mathbb Q(i)$. Since its pole divisor on $E$ is $3[O]$, the canonical heights are $(4/3)\log s+O(1)$. The fourth point is orthogonal to the first three by complex conjugation.

Over $K=\mathbb Q(\zeta_3,i)$ the cube root transforms by a nontrivial cubic character since $[K:\mathbb Q]=4$. The first two points transform by this character acting on $u$, the third by its square. Different characters give orthogonal points by [the rotation argument](TwistRigidity.md#why-no-small-parameter-family-captures-the-lifts). For the remaining pair the group law gives
$$
 \begin{aligned}
 \pi(P+R_1)&=\frac{(t^2+1)(t^2-2t-1)^3}{t(t-1)(t^2+t+2)^3},\\
 \pi(P-R_1)&=\frac{(t-1)(2t^2+t+1)^3}{(t^2+1)(t^2+2t-1)^3}.
 \end{aligned}
$$
Both maps have degree eight, so the two canonical heights differ by $O(1)$ by rational map height comparison. Polarization gives $\langle P,R_1\rangle=O(1)$. This proves positive definiteness for all large budgets. On the rational models $v^2=1+D u^3$, $v^2=1+D^2u^3$ and $-v^2=1+D u^3$, the rank lower bounds are respectively two, one and one by rescaling (2).

## The population of fields

If two fields agree, after adjoining $K$ their nontrivial characters generate the same order-three subgroup. Their radicands therefore agree up to a cube or inversion and a cube. This descends to rational cube classes since a rational noncube has no cube root in $K$. Conversely either relation gives the same real cubic field using real roots. This counts isomorphism classes as well, since each pure cubic field here has a unique real embedding.

Equal fields give $\log\gcd(Q,Q')\ge(3/4-o(1))T$ by (1). [The fixed overlap argument](CommonPrimes.md#one-curve-and-the-exact-weights) with cutoff $1/2$ bounds the number of such partners per vertex, uniformly. Different fields have disjoint sets of nontrivial characters, so (2) for one representative per field gives mutually orthogonal four-dimensional spaces. They remain independent in the compositum even when there are relations involving three or more of the characters.

Consequently if $N_3(Y)$ is the number of triply occupied radicals, $H(Y)$ the number of these fields and $r(Y)$ the dimension over $\mathbb Q$ spanned modulo torsion by **all** points in (2), then
$$
 H(Y)\le N_3(Y)\ll H(Y),\qquad 4H(Y)\le r(Y)\le4N_3(Y).
$$
The [quartic comparison](Quartic.md#a-single-integer-per-triple) transfers their common limsup exponent to the unrestricted problem. This counts actual independent directions at the original quartic budget. It does not bound how many fields occur. In particular (1) gives only a lower bound on visible prime weight. Counting fields by conductor or ranks alone drops the budget test on the primes occurring to orders divisible by three. Neither direction of the half-exponent question can be inferred from such a relaxation without a further estimate.

## How much can the fields share?

There is also a uniform restriction on the joint field of **any** subfamily of $N$ quartic pairs at this budget. Let $M$ be its compositum with $K$, and write $j=\lfloor(\log\log\log T)^c\rfloor$ for the positive constant in [Overlap](Overlap.md#the-overlap-threshold-can-shrink). Then
$$
 \log(2+N)\ll T^{o(1)}+\frac{\log[M:K]}{j}.                     \tag{3}
$$
Thus a population of size $\exp(T^{\Omega(1)})$ forces the compositum degree to exceed every fixed power of the population. The field degree in (3) is an extra variable, not a bound in terms of $T$.

Use the sorted witness of $X=t^4$, whose height is $s^4$ and radical is $Q$. They are distinct by the list theorem and the extreme-height recovery of the pair. Group the heights in dyadic shells. There are $O(T)$ choices, each with log scale $T+o(T)$. The coloring proof of Overlap gives a subfamily of size $N'\ge N\exp(-T^{o(1)})$ with pairwise log gcd at most $5T/j$ after taking a largest shell and color. For $l=\lfloor j/32\rfloor$ and sufficiently large $T$, every choice of at most $2l$ of the corresponding radicands is independent modulo cubes. Indeed by (1) each retains positive log weight of odd primes of nonzero order modulo three outside every other support in the choice. The valuation at one such prime rules out a nonzero coefficient there in any relation.

When $N'\ge l$ the $\binom{N'}{l}$ products of $l$ distinct classes are all different, still over $K$ by coprime degree. By Kummer theory their number is at most $[M:K]$. Use $\binom{N'}{l}\ge(N'/l)^l$ and absorb $\log l$ into the error. For $N'<l$ the error alone suffices. This proves (3).
