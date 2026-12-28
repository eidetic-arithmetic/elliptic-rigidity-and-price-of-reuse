# Three sums on one radical

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Earlier bounded lists](Separation.md) · [Lower construction](Capacity.md)

## The sharp list size and a gap

Count positive primitive sums $A+B=C$ with $A\le B$, once each. Write $x=A/C$, $q(x)=\operatorname{rad}(ABC)$ and
$$
 E_x:\quad v^2=u(u-1)(u-x).
$$
There is an absolute $\delta>0$ such that for all sufficiently large $Y$ the following holds.

* If $C,C'\ge Y^{1-\delta}$ and $\operatorname{lcm}(q(x),q(y))\le Y^{1+\delta}$, then $E_x,E_y$ are geometrically isogenous and **$q(x)=q(y)$**.
* Consequently for **any** integer pool $P\le Y^{1+\delta}$, the sums of height at least $Y^{1-\delta}$ with $q\mid P$ have just one radical if nonempty, and there are **at most three** of them. In particular this holds at the sharp budget $q\le Y\le C$ for each fixed $q$.
* Three is sharp even at the sharp budget. Along unbounded budgets $Y$ the number of distinct radicals occurring **three times there** is at least
$$
 \exp\left((2\sqrt2-o(1))\frac{\sqrt{\log Y}}{\log\log Y}\right).
$$

For distinct occupied radicals at the sharp budget we therefore have $\gcd(q,q')<Y^{1-\delta}$. The gap is uniform over distinct radicals. We give no numerical $\delta$.

## Why near equality forces a modular correspondence

The two-reading rigidity of Paper 20 requires negligible weight at low orders. Here orders one and two are unrestricted. We use near equality of the **whole** union to identify a different covering problem.

If the first assertion fails, take failures with $\delta\to0$ and $Y\to\infty$. Put $T=\log Y$. By [OpenAI, Theorem A on the marked line](Transport.md#a-conservation-law), both log heights are $(1+o(1))T$. By [the same theorem on the square](Separation.md#a-bounded-number-of-neighbours) at tolerance $1/4$, the points must lie on a fixed proper closed set since the log union costs only $(1+o(1))T$. As in [the normalization argument](Support.md#curve-normalization), pass to infinitely many nonsingular rational points on one geometrically integral curve. Write $X$ for its smooth projective normalization, $f,g$ for the projections, and $D_f,D_g$ for their reduced inverse images of $0,1,\infty$. The two maps have the same degree $d$ by height comparison. Put $D=D_f\cup D_g$ with reduced structure.

At good primes the truncated count of $D$ uses the union of the two supports. Apply [OpenAI, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) on $X$ with degree bound one, big bundle $f^*\mathcal O(1)$ and arbitrarily small fixed tolerance. Divide by $T$, use height comparison and let the tolerance tend to zero. The exceptional points are finite at each tolerance. The count here is bounded by $(1+o(1))T$, giving
$$
 \deg(K_X+D)\le d.
$$
Riemann–Hurwitz gives $\deg(K_X+D_f)=d+\deg R_f^{\rm out}$ where $R_f^{\rm out}$ is ramification over values outside the three marks. The same holds for $g$. Thus
$$
 D=D_f=D_g,\qquad R_f^{\rm out}=R_g^{\rm out}=0.
$$

Over the complex numbers both maps on the **same punctured curve** are finite unramified coverings of the thrice-punctured sphere. Use its classical uniformization by the modular lambda function on the upper half-plane with deck group $\Gamma(2)/\{\pm1\}$, equivalently the ordered Legendre branch points. On the universal cover the maps are $\lambda(z),\lambda(Mz)$ for an automorphism $M$ of the half-plane. The deck group upstairs has finite index in the lambda group and its $M$-conjugate has finite index there too. Their parabolic fixed points are exactly $\mathbb P^1(\mathbb Q)$, since every parabolic has a positive power in a finite-index subgroup. Thus $M$ permutes $\mathbb P^1(\mathbb Q)$, so has a rational matrix up to scalar by its values at three points. The corresponding complex lattices are commensurable up to scaling. This proves geometric isogeny.

Finally
$$
 j(E_x)=256\frac{(A^2-AC+C^2)^3}{A^2B^2C^2}.
$$
At every odd prime, negative valuation is equivalent to membership in $q(x)$. Integrality of $j$ at a prime is invariant under isogeny by the classical modular polynomial, integral and monic in each variable for a cyclic isogeny, and composition. Two always belongs to both radicals. Thus the radicals agree exactly, contradicting the assumed failures.

## The three vertices

Each geometric isomorphism class gives just one sorted sum, since the six Legendre parameters over a given $j$ are obtained by permuting the marks, and sorting chooses one. At large heights $j$ is nonintegral since some odd prime divides $ABC$, so there is no complex multiplication.

Here the cyclic-kernel argument from the three-curve descent and the two extra lines in the Hesse manuscript work together. Between two geometrically isogenous curves over $\mathbb Q$ in this class take a generator of geometric Hom, of degree $n$. It has cyclic kernel, as a noncyclic kernel would contain full $\ell$-torsion for some prime and give divisibility by $\ell$. Galois acts on Hom by signs, so the kernel is rational. Take the quotient over $\mathbb Q$. Its two-torsion is still rational since it is a quadratic twist of the specified target and twisting does not change two-torsion.

Prepend the dual of a quotient by a rational order-two line at the source, chosen different from the kernel line when $n$ is even. The dual sends two-torsion onto that chosen line. After the degree-$n$ map its image is still a line. Postcompose with the quotient by a different line at the target. The degree-$4n$ kernel is cyclic since it does not contain full two-torsion and its odd parts are unchanged. By the [Mazur–Kenku list](https://arxiv.org/pdf/1509.00528#page=8) the only possibilities are
$$
 n\in\{1,2,3,4\}.
$$
This applies between **any** two rational full vertices in the geometric isogeny class, where full means that all two-torsion is rational. It applies to any cyclic isogeny between them since a nontrivial multiple of a Hom generator would have noncyclic kernel.

If there is a degree-three edge, there is no third full vertex. Another edge of degree two or four from an endpoint would compose to cyclic degree six or twelve. Two distinct degree-three edges from that endpoint would compose, reversing the first, to cyclic degree nine by the distinct kernel lines. All are impossible. We can compose geometrically throughout, since the resulting cyclic kernel descends as above.

Otherwise the full vertices form a connected graph under degree two. A cyclic degree-four map factors through a rational intermediate vertex with two distinct rational order-two subgroups, the incoming dual kernel and the outgoing kernel, hence full. Any nonbacktracking path is cyclic by the argument in Paper 29. No such path can have length three by the degree list. There are no loops or multiple edges since geometric endomorphisms are integers and Hom has rank one.

At a full vertex put its three real roots in increasing order. Quotienting at the middle root never gives a full neighbour. Indeed after translation to $v^2=u(u^2+au+b)$ the quotient has equation $v^2=u(u^2-2au+a^2-4b)$ with quadratic discriminant $16b$. At the middle root $b<0$. Thus the graph has degree at most two, so contains at most three vertices. This proves the bound.

## Every triple and a large supply

Three vertices force the middle vertex to have two full neighbours. For the ordered roots $0,x,1$ this says precisely that $x$ and $1-x$ are squares, by the two outer-root discriminants just computed. Allow the swap of the summands. Then $x=a^2/c^2$ where $a^2+b^2=c^2$ is primitive, $a$ odd, $b$ even. Write
$$
 a=rs,\quad b=(s^2-r^2)/2,\quad c=(s^2+r^2)/2,\qquad 0<r<s,\quad (r,s)=1,\quad r,s\ \text{odd}.
$$
Indeed $c-b,c+b$ are coprime odd integers of square product. The two outer quotients have parameters $((c-a)/(c+a))^2$ and $((c-b)/(c+b))^2$ up to mark permutations, by taking the ratios of their two nonzero roots. Thus **all** triples are, after sorting each sum, the following three fractions and their complements:
$$
 \left(\frac r s\right)^4,\qquad
 \left(\frac{2rs}{s^2+r^2}\right)^2,\qquad
 \left(\frac{s-r}{s+r}\right)^4. \tag{1}
$$
Conversely every such pair gives three distinct sums with exactly the same radical
$$
 Q(r,s)=\operatorname{rad}\big(rs(s^4-r^4)\big).
$$
The radical identity follows by factoring the differences, since for the last fraction $(s+r)^4-(s-r)^4=8rs(s^2+r^2)$, and two occurs in every primitive sum. The reduced heights in descending order are
$$
 s^4,\qquad ((s^2+r^2)/2)^2,\qquad ((s+r)/2)^4. \tag{2}
$$
Here $\gcd(s-r,s+r)=2$ and $\gcd(2rs,s^2+r^2)=2$. The strict ordering follows from $r<s$. The two extreme heights recover $r,s$. These formulas also show why a height restriction matters. For example $(2,3,5),(3,5,8),(4,5,9),(9,16,25)$ all have radical 30, all **below** height 30.

To realize many triples simultaneously use the [capacity construction](Capacity.md#lower-bound) at input log height $U$ with the prime two deleted, costing only $O(\log U)$ in the log count by projection before selecting the unit interval. Write $P$ for the product of the selected odd primes. Take a fullest bin of log width $e^{-w}/P$ with $w\to\infty$, $w=o(\sqrt U/\log U)$, and divide by its smallest entry. As in [the budget calculation](Capacity.md#consequences-for-actual-populations) this gives, in one shell $J\le s<2J$,
$$
 \exp\left((4\sqrt2-o(1))\frac{\sqrt U}{\log U}\right)
$$
or more distinct reduced quotients $s/r>1$ with $s\le e^U$, $\operatorname{rad}(rs)\mid P$ and $s-r\le s e^{-w}/P$. In particular $J\to\infty$. Then $Q(r,s)\le4s^4e^{-w}$. Take the single budget $Y=\lfloor J^4/16\rfloor$. Eventually all three heights exceed $Y$ and the radical is smaller. Different pairs have different radicals by the upper bound and (2). Since $\log Y\le4U$, the stated lower bound follows.
