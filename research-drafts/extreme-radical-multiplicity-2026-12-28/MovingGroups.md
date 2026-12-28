# Which equations can join independent starts?

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance, Astra proof work and Luna source searches

[Guide](README.md) · [Fixed groups](CommonPrimes.md) · [Multipliers](AllMultipliers.md) · [Generation](Generations.md)

## A count with moving equations

Use either the odd quartic pairs at the [smallest height](Quartic.md#a-single-integer-per-triple) or the original sorted sharp ABC sums. As in [Common primes](CommonPrimes.md#one-curve-and-the-exact-weights) let $x$ denote the parameter, $D$ the six or three marks, $b=|D|-2$, $Q$ the corresponding radical and $T=\log Y$. Thus
$$
 b h(x)=T+o(T),\qquad \log Q=T+o(T).
$$
Fix $k\ge2$, a degree bound $d\ge1$ and $\alpha>0$. Take any $k$ distinct parameters at this budget. We allow the following connections, chosen **after** seeing all the points. All equations are nonzero with rational coefficients of projective log height at most $B$.

* Join two by a polynomial equation of degree at most $d$ in each parameter. One may also join them by $\log\gcd(Q_i,Q_j)\ge\alpha T$.
* Join three by a geometrically irreducible equation $F=0$ of multidegree $(1,1,1)$ in their projective coordinates, subject to the determinant test below. This joins all three at once.

To test $F$, fix one variable $x$ and write $F=y^{\mathsf t}M(x)z$ with two-entry homogeneous columns. Put $\Delta_x=\det M(x)$, a binary quadratic. Do this for all three variables. The test passes if **at least one** determinant

1. has a geometric root outside $D$, or
2. has a root in $D$ whose rational Galois orbit carries log prime weight at least $\alpha T$ in that coordinate.

For an orbit use the radical of its primitive irreducible homogeneous equation evaluated at the primitive pair. The only nonsingleton orbit in the quartic case uses $r^2+s^2$. In particular one coordinate with all orbit weights at least $\alpha T$ suffices, whatever the equation.

Write $G$ for the gcd of **all** $k$ radicals. Given any pool $P$ of $m$ primes, write $G_{\rm out}$ for the part of $G$ outside $P$. There are constants $c,C>0$ depending only on the fixed data such that for large $T$ and $0\le B\le cT$,
$$
 \boxed{\displaystyle\sum_{\text{connected ordered tuples}}1/G_{\rm out}
 \le \exp\big(C\sqrt{T/\log T}+C(1+B+m)\log(2+T)\big).}                       \tag{1}
$$
Restricting to $\log G_{\rm out}\le L$ adds just $L$ to the logarithm of the unweighted bound. The count includes all choices of equations with no fixed list or uniformity assumption on the choices. Each tuple is counted once. There are also at most $\exp(C(1+B))$ such connected tuples **per given first point even without the gcd test**. For fixed $B$ the latter bound is constant.

The determinant condition has a short interpretation. Among equations failing the determinant test, the only trilinear operations left have two marked roots in every direction or a double marked root in every direction, all at small prime weight. Over the algebraic closure they are multiplication or addition in projective coordinates. To see this, the two slices of the tensor in any one direction are linearly independent by irreducibility. Their pencil cannot consist entirely of singular matrices, since two independent rank-one matrices with singular sum share a left or right factor. With two distinct singular directions take those rank-one matrices as basis. Their left factors and their right factors are independent, giving two pure products in separate coordinates, hence a product relation. With a double direction put its matrix at the upper left matrix unit. The other slice has bottom right entry zero by tangency, and both off-diagonal entries nonzero by invertibility. Subtraction of a multiple of the first slice removes the upper left entry, giving an additive relation. These forms also show the same root type in the other directions. The exceptional nonrational pair of marks need not admit split multiplicative coordinates over the rationals.

## Why a moving determinant has to be paid for

We give a sequential proof of uniformity. Allow $B=o(T)$ along a sequence. Fix the pattern of connections on a subsequence, keeping just one equation per chosen edge or triple. For overlap edges use the finite equations of [Common primes](CommonPrimes.md#one-curve-and-the-exact-weights), increasing fixed bounds as necessary. Collect all coefficients as a projective parameter tuple $s$ of height $O(1+B)$. Take a subsequence generic in its irreducible closure for $(s,x_1,\ldots,x_k)$ by minimizing dimension. Work over the rationals. Infinite rational points dense in the closure ensure geometric integrality. Resolve the parameter closure to a smooth projective $S$. On a dense open the lifted parameters have ample height $O(1+B)$ by the rational map bound. Each coordinate varies over $S$, since a coordinate algebraic over the parameter function field would have height $O(1+B)$ by specializing its fixed equation and using the root height bound.

On a triple, irreducibility holds geometrically at the generic parameter by closedness of factorization. If the relative transcendence degree of its coordinates is two, **each pair** is generic over $S$. Indeed the relative closure is then the entire irreducible hypersurface, which dominates every pair. We show this case fails the test.

For each variable $x$ adjoin to $D$ the distinct generic roots of $\Delta_x$ outside $D$. Write $e_x$ for their number. Use the reduced extra polynomial $H_x$ of degree $e_x$ over the parameter field, after removing the marked factors. Specialize on an open where this factorization and coprimality persist. All coefficient heights are $O(1+B)$ by fixed rational functions on $S$. Write $R_x$ for the radical of the product of the original marking and the specialized primitive integral $H_x$, evaluated at $x$. For any two coordinates of the triple,
$$
 \begin{aligned}
 \log R_x&\le T+e_x h(x)+o(T),\\
 \log\operatorname{lcm}(R_x,R_y)
 &\ge 2T+e_xh(x)+e_yh(y)-o(T).                              \tag{2}
 \end{aligned}
$$
The first inequality is the elementary size bound. For the second use [OpenAI, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) on $S\times(\mathbb P^1)^2$ with the enlarged coordinate boundaries. Resolve the coefficient maps on $S$ first. On an open of $S$ each marking is étale and reduced, and the two boundaries cross normally. Take a log resolution unchanged there. All divisor corrections supported over the remaining base cost $O(1+B)$ in height, since each vertical prime is dominated by a multiple of the pullback of an effective base divisor. Heights of effective divisors are bounded below off them. The log canonical height is thus
$$
 (b+e_x)h(x)+(b+e_y)h(y)+O(1+B)
$$
by the bidegrees and the base coefficient heights. Ample height upstairs is $O(T)$ by the inverse map on an open. Outside fixed bad primes and primes where the parameter reduces off the chosen open, a boundary contact is counted by the indicated lcm. The latter omitted primes have log product $O(1+B)$ by a fixed base equation and the height bound. Genericity avoids every fixed proper exception, so we can take arbitrarily small fixed tolerances. This proves (2).

Consequently $\log\gcd(R_x,R_y)=o(T)$ for every pair, and each extra polynomial supplies at least $e_x h(x)-o(T)$ in log radical. The specialized $\Delta_x(x)$ is nonzero eventually since $x$ varies over the parameter field and the sequence is generic. At a prime dividing $\Delta_x(x)$ the reduced matrix has rank at most one. If it has rank one its product of two linear factors vanishes, so either contracting with $y$ or contracting with $z$ gives the zero row or column. For rank zero both do. In either case $\Delta_y(y)=0$ or $\Delta_z(z)=0$ modulo that prime, because the corresponding matrix has $x$ in its kernel on one side. Use primitive integral representatives throughout. Polynomial contents, scaling factors and specialization denominators cost $O(1+B)$ in log primes by the same height bounds. Thus the entire determinant radical costs $o(T)$. This forces $e_x=0$ and every marked root orbit on that determinant has weight $o(T)$. The argument applies in every direction. This contradicts either passing condition.

## The curve forced by all the connections

Each connection now has relative transcendence degree one. Because each coordinate is nonconstant over the base, connectedness makes all coordinates algebraic over any one of them together with $s$. In particular each pair satisfies an equation of bounded bidegree and log height $O(1+B)$ after specialization. Its coefficients come from fixed rational functions on the parameter closure. At a given first coordinate of height $\asymp T$ it cannot vanish identically in the second, by the root height bound. Counting primitive coefficient lists gives the per-point estimate once uniformity is established below.

Resolve the total closure and the maps to $S$ and the lines. Take Stein factorization over $S$ and resolve the new base, lifting over an open. It is generically finite over $S$, so its lifted points still have height $O(1+B)$ by a polynomial root bound on an affine open. Denote the resulting smooth geometrically integral generic fibre by $X$ and the induced functions by $f_j$. We use the [relative height argument](AllMultipliers.md#all-three-covers-and-all-missing-primes). For any fixed divisor $J$ on the resolved total space its height is
$$
 (\deg J|_X)t+o(T),\qquad t=h(x_1)/\deg f_1 .
$$
Indeed compare both ways with rational multiples of the first projection leaving strictly positive degree on the generic curve. After clearing denominators and taking a multiple there is a section by Riemann–Roch. Clear poles by a base twist of height $O(1+B)$ and let the ratios converge. In particular all $f_j$ have the same degree $a$, and $bat=T+o(T)$.

Theorem A with empty boundary gives genus $g\le1$. With the reduced pullback $D_j$ of $D$ on the generic fibre it gives $2g-2+\deg D_j\le ba$, hence equality by Riemann–Hurwitz. For the reduced union of any subfamily use one member's truncated count and the ordinary heights of the other points as in [the fixed curve proof](CommonPrimes.md#one-curve-and-the-exact-weights). Distinct horizontal points are separated on an open of the base. Resolution and omitted prime costs over its complement are $O(1+B)$ as in (2). Inclusion-exclusion gives
$$
 \log G=(\deg\bigcap_jD_j+2g-2)t+o(T).
$$
In genus zero there are at least two common geometric points. No rate on the error will be used.

## Uniform descriptions of the starts

After a fixed finite extension of the base function field choose either a rational parameter $w$ with zero and pole at two such points, or a short Weierstrass model of the genus-one curve with an origin. In both cases include all the functions $f_j$ and the inverse coordinate map on an open of the total family. These finitely many choices spread out over an open after finite base change. At the points in the sequence we obtain data with the following bounds.

* The number of coefficients, their joint field degree, and the degrees of the functions are bounded. Their heights are $O(1+B)$. Indeed the finite extension can be specified by a primitive element satisfying a fixed polynomial over the base. Specialize away from poles, branch and leading coefficient zeros. Any lift has the asserted height by the root bound, and fixed rational functions preserve it.
* The point on the chosen model has projective log height $O(T)$ by the inverse coordinate map on an open. Genericity allows shrinking the base and avoiding the image of any proper exceptional set under a finite cover. On a Weierstrass model one may use ordinary affine coordinates away from the origin.
* In the rational case every prime below a nonzero valuation of $w$ divides $G$, apart from primes of log product $O(1+B)$ determined by the model. Indeed $f_j(0)$ and $f_j(\infty)$ belong to $D$ for every $j$. Exclude primes of bad reduction of the rational functions by their coefficients and nonzero resultants. Good reduction sends a zero or pole contact to a mark simultaneously in all coordinates.

These bounds and the pair equation bounds hold with **uniform constants for $B\le cT$**. Otherwise choose failures of the descriptions with all bounds multiplied by $n$ (degree and length bounds set to $n$), $T\ge n$ and $B\le T/n$. The generic subsequence argument just supplied fixed bounds on that subsequence, a contradiction. Include nonvanishing of the specialized pair equation as a polynomial in the second coordinate among these requirements. This step uses descriptions as existence assertions. It does not count possible parameter varieties.

## Counting the descriptions

There are $\exp(O(1+B))$ possible model and map lists by bounded algebraic degree and height, using coefficients of minimal polynomials. Use the field generated by the list, including a bounded-degree primitive element of the specialization field as above. In particular the point is rational over that field since it was obtained by the inverse map. Its log field discriminant is $O(1+B)$ by clearing denominators and using a polynomial discriminant. For a fixed model and point the tuple is determined.

In genus zero use the primitive marking form $F_D$ on the first line. Write $f_1=(U:V)$ in coprime homogeneous forms. Then
$$
 F_D(U(W,Z),V(W,Z))=W^{e_0}Z^{e_\infty}J(W,Z)
$$
where the two exponents are positive and $J$ is nonzero on both axes. Put aside $P$, the model's bad primes, ramified primes and primes below places where either end coefficient of $J$ is not a unit, taking the forms integral with good reduction at the remaining places. This costs $O(1+B+m)$ primes. For a remaining $p$ put $a_p=v_p(F_D(x_1))$ on the **primitive rational** representative. Wherever $w$ has nonzero valuation above $p$, evaluation on a locally primitive pair gives
$$
 v_{\mathfrak p}(w)\in\{a_p/e_0,-a_p/e_\infty\}.
$$
Indeed $U,V$ remain a primitive pair locally, and the place is unramified. Thus one integer $a_p>0$ and a bounded pattern, including zeros, determine the entire block of valuations. Also $\sum a_p\log p=O(T)$ by the rational height. Each used prime divides $G_{\rm out}$.

The primes put aside admit $(2+T)^{O(1+B+m)}$ valuation lists. For each complete record the quotients by a fixed representative are units of bounded field degree and height $O(T)$. Lattice packing costs $(2+T)^{O(1)}$ by [Orders](Orders.md#a-counting-lemma-for-the-lifts). The remaining weighted records cost $\exp(O(\sqrt{T/\log T}))$ by the [same Euler product](CommonPrimes.md#count-without-exponentiating-the-error) applied to $a_p$. This proves the required estimate without assuming the parameter is rational.

In genus one adjoin the two-torsion. Degree stays bounded and log discriminant stays $O(1+B)$ by the same argument with the roots included. There are $O(1+B)$ bad primes by the coefficients and discriminant of the equation. The [two-descent in Orders](Orders.md#a-counting-lemma-for-the-lifts) bounds the rank by $O(1+B)$ using these primes, all places above two, the unit rank and the log class number. Here the curve varies, so we give the packing detail. The canonical height differs from half the log height of the $x$-coordinate by $O(1+B)$ uniformly. The duplication map on the line has degree four and coefficient heights $O(1+B)$, so its height differs from four times the input height by $O(1+B)$ by the resultant bound. Telescope. In canonical norm modulo torsion cover the ball of radius $O(\sqrt T)$ by $(2+T)^{O(1+B)}$ balls of radius one by Euclidean volume comparison. Within an occupied ball subtract one actual point. All differences, including torsion, have canonical height at most four and hence coordinate height $O(1+B)$. Bounded-degree algebraic number counting gives $\exp(O(1+B))$ choices including the two signs and the origin. This avoids any uniform minimum assumption for the moving curves. Here use the weight bound by one. Multiplication proves (1).

## Consequences and limits

In a population of $N$ points at one budget, the number of different outputs in the population forced from two inputs among $R$ specified points by **all** passing trilinear equations of cost $B$ is $O(R\exp(C(1+B)))$. One input suffices to list the possible outputs by the per-point bound. A depth $l$ computation with such steps staying in the population thus needs at least $N\exp(-O(l(1+B)))$ starts to account for $N$ points. The same estimate applies to binary connections. Full balance guarantees the test for $\alpha$ below the least limiting orbit fraction, for instance any $\alpha<1/3$ on the balanced ABC examples. For close ratios on random supports the equation $xy=z$ can fail the test in all directions. The [quadratic array](OutputCount.md#quadratic-image-with-two-small-supports) illustrates that distinction across budgets.

For a putative violation $\log N\ge T^{1/2+\delta}$ choose $0<\epsilon<\delta$. Even after the two [strategic deletions](../../ops/repo-map-2026-12/research-opportunities/Tour-Handoff.md#start-with-the-survivors), (1) removes only a negligible fraction of vertices when $B,m,L\le T^{1/2+\epsilon}$, even for a dictionary of $\exp(T^{1/2+\epsilon})$ pools. This controls starts in connected groups with cheap intersection. The per-point estimate forces many independent starts if the permitted depth is small. It does not bound their total number. There is no proof here that arbitrary starts have such companions, and the unrestricted upper exponent is still one.
