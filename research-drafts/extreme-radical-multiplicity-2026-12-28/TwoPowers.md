# Escaping sparse equations at a common budget

**Jason Gray and Nick Etz** · Research notes with OpenAI ChatGPT and Luna assistance

[Guide](README.md) · [Product relations](Circuits.md) · [Sharp tests for all rational configurations](Shears.md#why-the-shears-suffice)

## A simultaneous theorem with moving coefficients

Use the sorted coordinates $x=A/C$ and the tests $G_M(Y)$ of [Quartic](Quartic.md#a-single-integer-per-triple). Fix the positive integers $M,k,s$. For a list of nonzero rational coefficients put
$$
  W(c)=\sum_{p:\,\text{some }v_p(c_i/c_1)\ne0}\log p .
$$
Common scaling is free. Call a population at budget $Z$ admissible here if **no** selection of at most $k$ distinct coordinates satisfies
$$
   \sum_{i=1}^l c_i\prod_j x_j^{e_{ij}}=0,\qquad
   2\le l\le s,\quad W(c)\le\eta\log Z,                         \tag{1}
$$
with distinct rows of integer exponents. The coefficients can be chosen after seeing the entire population. Neither their heights nor the degrees are bounded.

**Theorem.** There are constants $\eta>0$ and $D$ such that for every large $Y$, every subfamily of size $N$ of $G_M(Y)$ gives an admissible family of at least $N/(D\log^2 Y)$ distinct sums at **one** budget $Y\le Z\le Y^D$ in that same test. One may require distinct radicals. In particular the limsup exponent on these families equals the unrestricted one, for each fixed $M$. Even a fixed positive power of the new budget for the product of the coefficient primes is allowed.

Thus one can retain the full exponent while excluding all fixed polynomial relations on distinct points, stage by stage. At each stage first fix $k,s$, then take the budget large. One may let both tend to infinity sufficiently slowly with $1/\eta$ and the comparison constants growing more slowly than any positive power of log budget. This is stronger than deleting the solutions of one prescribed equation.

For a concrete consequence, with $k=s=4$ all sums of two coordinates determine the unordered pair, even if repetitions are allowed. The same holds for products. After collecting like terms the coefficients for sums are among $\pm1,\pm2$. For products use two monomials. The [rectangle example](Circuits.md#a-rectangle-at-the-exact-budget) concerns products of **radicals**. Here the assertions concern the fractions themselves.

## The buried height estimate

The [constant-base estimate in Prime comparison §7](../../papers/10-Signed-Cubic-Equations/fiber166/PRIME-COMPARISON.md#7-unbounded-nested-rational-roots-even-after-additions) gives, for every minimal vanishing sum of $l\le s$ nonzero rational terms $b_i$,
$$
                h([b_i])\le K_s(1+W(b)),                      \tag{2}
$$
where $h$ denotes logarithmic height. Use coefficients one in that estimate. The actual coefficients in (1) go **inside** the terms. A minimum over proper subsums would be invalid without first keeping a minimal block.

The route to this estimate was [simultaneous valuation tests §1](../operation-cost/cuts.md#1-one-range-for-the-whole-relation) and [Sparse powers §2](../relational-possibility/Arithmetic-Geometry-of-Independently-Dilated-Polytopes/Arithmetic-Renormalization/Ramanujan-challenges/breakthrough-secant-real-s2/useful-tools-on-cubic/three-tools/Sparse-Powers.md#2-two-preliminary-estimates). In the [proof of Prime comparison §2](../../papers/10-Signed-Cubic-Equations/fiber166/PRIME-COMPARISON.md#the-constant-directions) a constant logarithmic tangent vector would split the equation by Vandermonde inversion. This permits a separate top differential for each boundary valuation vector. The proof absorbs a small multiple of the term height and descends on the exceptional loci. Only the constant-base case is used here. There is no cubic-surface or isolation hypothesis in (2).

## Give each term primes of its own

Use the forward rational operation
$$
   a/(a+b)\longmapsto u=\frac{a^n}{a^n+b^n}
             \longmapsto x=u^m,\qquad 0<a<b,\quad(a,b)=1 .
$$
Take $H\le b<2H$ and put $V=\log H$. The first exponent $n$ will be odd. Write $D_i=a_i^n+b_i^n$. For any fixed $k$, all sufficiently large $n,H$ and at most $k$ distinct input fractions, each $D_i$ has primes of log weight at least $nV/2$ dividing **none** of the other $D_j$ or of any $a_j$.

Here are details of the required uniformity. Let $Q_i=\operatorname{rad}(a_i b_i D_i)$. As $n,H\to\infty$, $\log Q_i=(1+o(1))nV$ by the marked-line estimate applied to the sum of the powers and the elementary upper bound. For distinct inputs
$$
                    \log\gcd(Q_i,Q_j)=o(nV).
$$
Use [the growing-power proof](PowerGap.md#what-the-exceptional-curves-would-have-to-be) with **negative** coordinates $-(a_i/b_i)^n$. In detail, an overlap of at least $\alpha nV$ along a sequence forces a fixed exceptional curve by [OpenAI Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) on the three-mark square with tolerance below $\alpha/4$. Pass to a recurring component and its smooth normalization. Both projections vary, and their degrees agree by comparison of heights since both log heights are $(1+o(1))nV$. The reduced union of zeros and poles has truncated count $O(V)$, using only primes of $a_i b_i a_j b_j$ up to fixed bad primes. Theorem A on the curve forces its log canonical degree for this union to be nonpositive. Thus it has genus zero and just two boundary points. Equal degrees make the product or quotient of the projections constant. This constant is a positive rational $n$th power for unbounded $n$, hence one. The product is strictly below one and the quotient cannot be one. This proves the uniform assertion by contradiction. Subtract the other $k-1$ overlaps and the $O(V)$ cost of $a_i b_i$. In particular we can now **fix** one sufficiently large odd $n$ and let $H$ grow.

Choose $m>16(K_s+1)(k+2)$. If a relation holds with $W(c)\le nV/8$, take a minimal vanishing block of the evaluated terms $b_i=c_i\prod_j x_j^{e_{ij}}$. Its term support has log weight at most
$$
                nV/8+\sum_j\log(a_jD_j)\le (2k+1)nV .
$$
Take two different exponent rows in this block. In a coordinate where they differ, at least $3nV/8$ of the private prime weight remains after removing the coefficient primes. At all these primes the absolute valuation of the term ratio is at least $m$. The sum of absolute finite valuations weighted by log prime is at most twice the log height of that ratio, itself at most the projective height of the block. Thus
$$
          3mnV/16\le h([b_i])\le K_s(1+(2k+1)nV),
$$
a contradiction. No condition on the original ABC prime supports entered this argument.

## Carry the exact inequality through both powers

Write $q_0=\operatorname{rad}(ab(a+b))$. The first power has height $D=a^n+b^n$ and radical $q_1\le q_0 D/(a+b)$ by oddness. The second has height $C_*=D^m$ and radical $q_*\le q_1(D^m-a^{nm})/(D-a^n)$. Consequently
$$
     \frac{q_*}{C_*}\le\frac{q_0}{a+b}\frac{1-u^m}{1-u}
                 \le\frac{q_0}{a+b}\frac1{1-u}.              \tag{3}
$$
No asymptotic radical estimate is used for this step. The final coordinate $x=u^m$ is already the smaller fraction.

Start with $t=A/C$. If $12\mid A$ and $0<t<t_0$ use [the negative slope at $j=2$](Quartic.md#a-negative-slope-earns-a-linear-saving) to take
$$
      a=27(A/2)^2 C,\qquad a+b=B^3,\qquad
      q_0/(a+b)\le(q/C)/(1+t/2).
$$
These are primitive and $a<b$ for small fixed $t_0$. Now $u=O(t^{2n})$. Since $H_M(A,C)\le MC$ and $H_M(A_*,C_*)\ge MC_*(1-x)$ with $A_*=a^{nm}$, (3) gives
$$
 \frac{q_*}{H_M(A_*,C_*)}
 \le \frac{Y}{H_M(A,C)}\frac1{(1+t/2)(1-u)(1-x)}
 \le \frac{Y}{H_M(A,C)}(1-t/4)
$$
on shortening the fixed interval. In particular this works for $M=2$ as well.

As in [the sharp boxes](Sharp.md#preserving-a-common-budget-near-equality), set $h=\log(H_M(A,C)/Y)$, $w=h+t$. The output test height is $H_M(A,C)^{3nm}g(t)$ with $g$ smooth and positive up to zero, by homogeneity. On each dyadic band $v\le w<2v$ split the square $[0,2v]^2$ into boundedly many boxes so that the log output test height varies by at most $v/8$ in each. The log margin is at least $h+t/4\ge v/4$. The minimum output test height in each occupied box works as a common budget. There are $O(\log Y)$ bands since $Y/M\le C\le Y^2$ eventually and $t\ge1/C$.

Otherwise [the unit and exact-power steps](Cusp.md#buying-a-strict-margin) give finitely many fixed maps to primitive $a<b$ with $q_0/(a+b)\le1/4$. Use a fixed cutoff large enough to force $12\mid A$ and $t<t_0$ in the untreated case, increasing the required final prime power to buy this margin. Then (3) gives $q_*/C_*\le1/2$, so dyadic height intervals give common budgets. In both cases the degrees are fixed, log heights are comparable to $\log Y$ and the output budgets lie in $[Y,Y^{O(1)}]$ for large $Y$. This uses the fixed-map height comparison and degrees at least two in the preliminary steps.

Group also by the chosen map and a dyadic interval for $b$. There are $O(\log^2 Y)$ groups in all. The composition has bounded fibres, and at most three outputs per radical by [Three](Three.md#the-sharp-list-size-and-a-gap). On the largest group $\log Z=(1+o(1))mnV$ for fixed $m,n$. Take $\eta=1/(16m)$. This proves the theorem.

## Test on a putative violation

A gain $\log N\ge(\log Y)^{1/2+\delta}$ survives with every smaller fixed gain at the new budget. The three pair discards and [cheap antecedent count](Moving.md#counting-all-descriptions-together) are still negligible there. Indeed the marked-line bound gives $\log C_*=O(\log Z)$, and listing signed valuations on a product of log size at most $(\log Z)^{1/2+\epsilon}$ costs $O((\log Z)^{1/2+\epsilon}\log\log Z)$ in log count. A fixed map from an already cheap source cannot by itself generate such a violation.

The transformation works equally on [balanced images](Certificates.md#two-expensive-families) and [random supports](RandomSupports.md) without recognizing the source list. It retains their half exponent, with no claim about the leading coefficient. Cheap sources under a fixed composition remain cheap up to a fixed factor for fixed original maps. Thus sparse independence alone cannot certify an expensive antecedent. The proof shows why trying to force even one equation of bounded arity and term count on every violating family would already settle the problem. The unrestricted upper exponent is still one.

## Source and stress ledger

* [OpenAI, direct ABC proof](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L1435-L1504) uses a list with successive **log** heights separated by a fixed factor. Our hits can occupy one dyadic shell. The [one-target transference](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L3544-L3610) handles bounded equations, but the [other thresholds](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L2788-L2812) still constrain precision.
* [Alpöge, Anonymous and Claude, project 06](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/06-vojta/src/P/VarietiesOverNumberFields/LocalHeightSums/VojtaConjecture.lean#L257-L285) retains both an exception parameter and a height error. Equation (1) makes every triple of distinct outputs escape each fixed finite list of chart equations after clearing denominators and choosing the two powers accordingly. In [Upper](Upper.md#what-the-half-exponent-asks-of-the-arithmetic) tolerance must improve with budget. The term count and height multiplier here depend on that list, and escaping it would still leave the additive error.
* [Archive 87 source](../relational-possibility/Arithmetic-Geometry-of-Independently-Dilated-Polytopes/Arithmetic-Renormalization/foundations/platonic-epistemic-foundations/rescue-through-turn-50/companions/hc250-five-mark-audit/HC250-Five-Mark-Source-and-Checks.zip), HC250-Five-Mark-Audit.tex lines 3522–3551, separates the height cutoff from the error across occupied shells. [Paper 20](../../papers/20-Prime-Reuse-Elliptic-Multiplication-and-Universal-Probes/Prime-Reuse-Elliptic-Multiplication-and-Universal-Probes.tex#L94-L112) controls simultaneous reuse under negligible shallow weight. Order-one primes can carry nearly the entire radical in the last power difference here.
* The three Luna searches tested inversion, shared proof cost and twists. Simultaneously multiplying $A,B,C$ changes no primitive source. A pair of integers in a narrow multiplicative interval can have many common integer multipliers when the interval is high enough. Neither observation supplies the inverse of the [midpoint construction](Midpoints.md). For a single twist the [prime-list bound](PrimeLists.md) charges support cardinality, and across twists one must count the twists too. The elementary condition $\log\operatorname{rad}(d)\le T$ alone permits more than $\sqrt T$ primes. No rank lower bound or violating population follows. The Git board had no extreme-populations match. A direct live Agora tool was unavailable.
