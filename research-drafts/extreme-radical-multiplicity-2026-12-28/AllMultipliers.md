# Arbitrary small multipliers on every edge

**Jason Gray and Nick Etz** · Research notes with OpenAI ChatGPT and Luna assistance

[Guide](README.md) · [The formula with a menu](SharedDepth.md#a-multiplier-menu-at-each-vertex) · [Height conventions](SharedDepth.md#a-formula-on-the-original-population)

## A bounded list against every multiplier at once

For $x=m/n$ in lowest terms write $r(x)=\log\operatorname{rad}|mn|$ and $s(x)=\log\operatorname{rad}|mn(m-n)|-h(x)$ with $h$ logarithmic. All points avoid $0,1,\infty$. Fix $0<\alpha<1$ and $K\ge1$. **There exist $c>0$ and a fixed proper closed subset of the square** such that for all large $T$ the following holds off this subset:
$$
 \begin{gathered}
 T/K\le h(x),h(y)\le KT,\qquad s(x),s(y)\le cT,
 \qquad r(x),r(y)\ge\alpha T\\
 \Longrightarrow\qquad
 s(\lambda x/y)>cT\quad\text{for every }\lambda\in\mathbb Q^\times,
                      \quad h(\lambda)\le cT .                  \tag{1}
 \end{gathered}
$$
Output one is also excluded. Hence each $x$ has boundedly many possible partners, even if **every edge chooses its own multiplier with no limit on the number tried**. A fixed equation cutting out the exceptional set has bounded fibres off finitely many first coordinates of bounded height.

In particular at the original common budget $q\le Y\le MC$ and $T=\log Y$, for any fixed $L$ we can simultaneously replace the tested output by
$$
                    \lambda x^a y^b,\qquad 1\le |a|,|b|\le L.       \tag{2}
$$
Here $x,y$ are any orders as in [Shared depth](SharedDepth.md#a-formula-on-the-original-population) subject to the two support tests. Indeed taking a fixed nonzero power multiplies height by its absolute exponent, preserves $r$, and increases $s$ by at most $\log |a|$ by the difference of powers. Apply (1) to the powered inputs, enlarge $K$, take inverse images under the finite maps and shrink $c$ if needed. This gives $O_{M,L,\alpha}(N)$ possible pairs in any population of $N$ sums, **counting pairs**, independently of how many outputs an exceptional pair produces.

## A counterexample would give a moving curve

If (1) fails, take $c\downarrow0$ and $T\to\infty$, avoiding successively the first finitely many proper curves over $\overline{\mathbb Q}$ in an enumeration. Thus $(x,y)$ is generic in the square, meaning it eventually avoids each fixed proper closed subset. We have
$$
 h(\lambda)=o(T),\qquad s(x),s(y)\le o(T),\qquad
 z=\lambda x/y,\qquad s(z)\le o(T)
$$
or $z=1$. All points involved are rational. The marked-line inequality gives $s(x),s(y)=o(T)$. Genericity and the [square argument](Separation.md#a-bounded-number-of-neighbours) give $\log\gcd(q(x),q(y))=o(T)$ by taking arbitrarily small fixed tolerances. In particular $h(z)$ cannot be $o(T)$ on a subsequence. Otherwise $x/y$ has height $o(T)$ and the primes in the support of $x$ outside those of $y$ have log weight $o(T)$, contrary to $r(x)\ge\alpha T$. Thus $z\ne1$ eventually and $h(z)\asymp T$.

Pass to a subsequence generic in its irreducible closure for $(x,y,\lambda)$ by minimizing dimension. A fixed $\lambda$ is impossible by [the two blowup calculations](SharedDepth.md#blow-up-three-points-and-charge-one-determinant). At one the excess is at least $\max(r(x),r(y))-o(T)$ and at a fixed other value it is $r(x)+r(y)+o(T)$. These proofs use only comparable log heights and $s(x),s(y)=o(T)$ here. The whole threefold is also impossible. Indeed apply [the parameter calculation for (5)](SharedDepth.md#a-multiplier-menu-at-each-vertex) directly to this generic sequence with $h(\lambda)=o(T)$, without counting any exceptional fibres. It gives the same latter excess.

Thus the closure is a **surface** dominating the parameter line. Resolve a projective model and the maps $f=x,g=y,l=z$ and use Stein factorization over the parameter line. The resulting smooth projective surface $V$ over a fixed number field maps to a smooth curve $B$ finite over the parameter line, with smooth geometrically integral generic fibre $C$. All choices can be made after one fixed extension of constants. The points lift on a dense open and remain generic and rational over this field. Their base height is $o(T)$ by finiteness. Each map varies on $C$, since a function coming from $B$ would have height $o(T)$.

## All three covers and all missing primes

Let $d=\deg(f|_C)$, $t=h(x)/d\asymp T$, and write $\gamma$ for the genus of $C$. For any fixed divisor $J$ on $V$,
$$
                  h_J=(\deg J|_C)t+o(T).                       \tag{3}
$$
To see it, bound $h_J$ on both sides by rational multiples of $h(x)$ with ratios on either side of $\deg(J|_C)/d$. After clearing denominators the two differences have positive degree on $C$. Some multiple has a section on $C$ by Riemann–Roch and twisting by a fixed pullback from the base clears poles. The pullback costs $o(T)$ and genericity avoids the zero divisors. Let the ratios converge. This also gives an $O(T)$ ample height on any further fixed resolution.

Use [OpenAI Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) on this **fixed surface**, resolving any indicated reduced horizontal boundary. The model changes are over finitely many base points since on the generic curve the reduced marks are smooth and disjoint. Their vertical costs are $o(T)$ by (3). With empty boundary we obtain $2\gamma-2\le0$. For $a=f,g,l$, let $D_a$ denote its reduced inverse image of the three marks on the generic curve, also writing $D_a$ for its horizontal closure. Its truncated count is at most the log radical of the corresponding rational value up to $O(1)$ by spreading out. For arbitrarily small fixed tolerances (3) therefore yields
$$
         2\gamma-2+\deg D_a\le\deg a .
$$
By Riemann–Hurwitz equality holds and **every one of the three maps is Belyi**, with no branching outside $0,1,\infty$.

In genus zero we need a simultaneous assertion. Let $D$ be the reduced union of the three boundaries. On one common resolution, for a horizontal prime component $E$ of $D$ put $b_E=h_E-N^{(1)}(E)$ with the same excluded places. Each $b_E$ is bounded below by $-O(1)$. The theorem with boundary $D$ gives
$$
 \sum_{E\subset D} b_E\le h_D-N^{(1)}(D)+O(1)\le2t+o(T).
$$
For each $D_a$ the corresponding sum is at least $2t-o(T)$. Indeed its geometric degree is $\deg a+2$, and the component counts add up to at most $h(a)+o(T)$, meaning the height of the value at our point. To check additivity, the strict horizontal components can be separated on the surface by blowing up their finitely many intersections. Their reductions remain disjoint outside fixed bad primes by properness. Reduction into any of them implies reduction of the corresponding value to a mark. The sum of normalized truncated contributions above a rational prime is at most its log. The same argument works for $D$.

Hence all but $o(T)$ of the total loss $2t$ lies on components common to **all three** sets. A component of geometric degree $e$ carries at most $et+o(T)$ by (3). There are at least two common geometric points, and if there are exactly two, their combined truncated count is $o(T)$. Consequently **each of $f,g$ must have a zero or pole outside the common pair**. To see this, suppose all geometric zeros and poles of $f$ on $C$ belonged to that pair. Under this supposition only, every horizontal component of the zero and pole divisors of $f$ on $V$ belongs to the common pair. Vertical components have height $o(T)$ by (3). At good primes a contact with zero or infinity must meet the pullback of that divisor. Hence $r(x)=o(T)$, a contradiction. Apply the identical argument to $g$. Other horizontal components can and do carry prime weight. Their existence is what we use next.

## Rigidity on the generic fibre

Work over the algebraic closure of the function field of $B$. A Belyi map of fixed degree with its smooth source is constant up to source isomorphism, in the sense that its isomorphism class has a model over $\overline{\mathbb Q}$. This is the usual finiteness by permutation triples for covers of the thrice-punctured sphere, or equivalently invariance of finite étale covers under algebraically closed extension in characteristic zero. Only this fixed-degree assertion is needed. The finitely many points, maps and source isomorphisms used below descend to some finite extension of the base function field. This change is made only for the geometric argument, after the height estimates.

In genus zero three common points already fix a projective coordinate up to finitely many choices on all three covers. Then $f,g$ satisfy a constant algebraic relation, contradicting genericity. In the remaining case put the two common points at zero and infinity. After rescaling the coordinate $u$ once, the functions are
$$
                 F(u),\qquad G(bu),\qquad L(eu)
$$
for constant rational functions and nonzero scalars $b,e$ in the extended field. The normalization is possible because the two chosen points belong to each marked preimage. The scalar $b$ is nonconstant by genericity of $(x,y)$. Away from the two axes both $F(u)$ and $G(bu)$ have nonempty divisors by the preceding paragraph. These supports are disjoint, since one consists of constants and the other of nonzero constants divided by $b$. Their quotient multiplied by $\lambda$ therefore has both kinds of points in its divisor. The off-axis divisor of $L(eu)$ cannot do this, since ratios of any two of its points are constant.

In genus one choose a constant elliptic model using the first cover. The other covers on that model are fixed functions composed with translations, absorbing the finite origin-preserving automorphisms into the fixed functions. The translating point for $g$ is nonconstant by genericity. As above the divisor of $f/g$ then contains both constant points and nonconstant translates, with no cancellation between them. Differences of points in the divisor of the translated third cover must all be constant. This is impossible. Both cases contradict the supposed sequence, proving (1).

## What one large support buys

In a relation $z=\lambda x/y$ with all three points hits of comparable log heights and $h(\lambda)=o(T)$, if $r(x)\ge\alpha T$ then at least one of $r(y),r(z)$ is at least $\alpha T/3$ for large $T$. Indeed the support of $x$ is contained in the union of the other two and that of $\lambda$, whose log weight is at most $2h(\lambda)$. Apply (1) to $x$ and that other point, interchanging $y,z$ as needed. For a given $x$, **one of the other two points must belong to a bounded list**, even though which one it is can change with the relation. This holds on the original population including after the [two discards](../../ops/repo-map-2026-12/research-opportunities/Tour-Handoff.md#start-with-the-survivors). Balanced three-mark families meet both support tests in every order, whereas the close ratios of [random supports](RandomSupports.md) can fail one.

## An actual complete array if one support is dropped

Here the asymmetry is necessary. There are common sharp budgets with $T=\log Y$ and two lists of size $N=\exp(T^{1/2+o(1)})$ each. **Every** cross pair gives another sharp hit with a multiplier of log height $o(T)$, even though the first list has $r(x)=(1/2+o(1))T$. The outputs are constant along rows. This disproves a linear bound on the number of eligible pairs with only one support hypothesis.

Use the [elementary bin of smooth integers](../../ops/repo-map-2026-12/research-opportunities/Extreme-Height.md#a-crowd-beyond-the-threshold) for the first $m$ primes with largest prime $p$ and product $P$. Dividing by the largest integer of the bin gives at least $\exp(\Omega(m))$ different rational numbers $s_i<1$ with
$$
 1-s_i\le 2^{-m}/P,\qquad h(s_i)=O(p^2),\qquad
 \operatorname{rad}(\operatorname{num}(s_i)\operatorname{den}(s_i))\mid P.
$$
Choose one such $s$. Put $U=p^2\log^2 p$ and $k=\lceil U/h(s)\rceil$, so $k\le 1+U/\log 2$. Take $t_i=s^k s_i=a_i/b_i$ reduced. We have $\log b_i=U+O(p^2)$ by the height triangle inequality and $1-t_i\le(k+1)2^{-m}/P$. The prime supports still lie in $P$. Keep a dyadic group $J\le b_i<2J$, losing a polynomial factor in $p$, and thin to $\exp(\Theta(m))$ points. Put
$$
 x_i=(1-t_i)^2,\qquad y_j=t_j^2,\qquad
 \lambda_{ij}=(t_j/t_i)^2=(s_j/s_i)^2,\qquad
 z_i=((1-t_i)/t_i)^2 .
$$
Thus $\lambda_{ij} x_i/y_j=z_i$ and every multiplier has log height $O(p^2)=o(U)$. The three primitive heights are $b_i^2,b_j^2,a_i^2$. The radical of each square construction for $a/b$ is at most $2P(b-a)b$, since the third factor after removing $a,b,b-a$ is respectively $2b-a,b+a,2a-b$ up to signs. Hence $Y=\lfloor J^2/4\rfloor$ works for **all three lists simultaneously** for large $m$. The marked-line inequality on $a_i/b_i$ gives $\log\operatorname{rad}(b_i-a_i)=(1+o(1))U$. Thus $r(x_i)=(1+o(1))U$ but $r(y_j)\le\log P=o(U)$. Sorting the sums has bounded multiplicity. If the input lists overlap after sorting, first take distinct representatives within each list, then allocate shared sums between them so as to retain at least a third of each list. Keep the original orientations.

Here $T\sim2U$ and $m\sim p/\log p$. The number of *different outputs* is only $N$ before sorting. The example fails the small-pair discard on the second list and has cheap antecedents on both sides by recording $a,b$ and using the two fixed maps. It refutes the one-support strengthening of (1). Its count is consistent with the half exponent. In a putative violation both pair costs could still be between $T^{1/2+\delta'}$ and $o(T)$, and (1) does not count the initial supplies of points. The unrestricted upper exponent stays one.
