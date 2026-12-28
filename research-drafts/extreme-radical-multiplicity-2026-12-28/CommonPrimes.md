# Recovering a connected group from its common primes

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance, Luna searches and Sol proof work

[Guide](README.md) · [Three sums](Three.md) · [Quartic reduction](Quartic.md) · [Earlier overlap bound](Overlap.md)

## An intersection bound

Take all coprime odd pairs $0<r<s$ at
$$
 Q=\operatorname{rad}(rs(s^4-r^4))\le Y\le ((s+r)/2)^4,\qquad T=\log Y.
$$
Use $x=r/s$ as coordinate. Fix $k\ge2$ and $\alpha>0$. Count ordered tuples of $k$ distinct points connected by edges $\log\gcd(Q_i,Q_j)\ge\alpha T$. Write $G=\gcd(Q_1,\ldots,Q_k)$. For **any** set $P$ of $m$ primes chosen after seeing the population, let $G_{\rm out}$ be the part of $G$ outside $P$. Then
$$
 \boxed{\displaystyle\sum_{\text{connected tuples}}\frac1{G_{\rm out}}
 \le \exp\left(O_{k,\alpha}\left(\sqrt{T/\log T}+(1+m)\log(2+T)\right)\right).} \tag{1}
$$
Requiring $\log G_{\rm out}\le B$ adds just $B$ to the log count bound. Even if individual edges share a positive fraction of the log budget, we price only the primes common to **every** member. The sizes of primes in $P$ are unrestricted.

One can also allow edges given by **any fixed finite menu of nonzero polynomial equations in two coordinates**, with constants depending on the menu. The same theorem holds for ordinary ABC hits at the sharp budget with $x=A/C$ and $Q=\operatorname{rad}(ABC)$. Use three marks and $b=1$ below.

## One curve and the exact weights

Put $D=\{0,\infty,1,-1,i,-i\}$ and $b=4$. The log canonical degree is $b$. At a rational point the truncated count equals $\log Q+O(1)$ by good reduction. [OpenAI, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) on the line gives $bh(x)=T+o(T)$ and $\log Q=T+o(T)$, with $h$ absolute log height. On the square with both sets of coordinate marks the truncated count is the log lcm up to $O(1)$. As in [Separation](Separation.md#a-bounded-number-of-neighbours), a fixed tolerance sufficiently small compared to $\alpha$ forces every edge onto a fixed finite list of curves. Vertical and horizontal components drop out as both heights grow.

Choose a spanning tree and one equation per edge. Over any one coordinate the others have finitely many choices outside fixed exceptional values, by following the tree. Thus tuples lie on finitely many curves after discarding bounded coordinates. Keep only geometric components occurring at unbounded budgets. Each is defined over the rationals since distinct conjugates meet only finitely often. Off finitely many points lift to the smooth projective normalization $X$. All projections $f_j$ have the same degree $d$ by height comparison. Every fixed divisor of degree $e$ has height $et+o(T)$ with $t=T/(bd)$. The genus $g$ is at most one by Theorem A with empty boundary.

Write $D_j=(f_j^{-1}D)_{\rm red}$. Theorem A in degree one with ample height from a projection gives $2g-2+\deg D_j\le bd$. Use arbitrarily small fixed tolerances, each with finite exceptions on $X$. Riemann–Hurwitz gives the reverse inequality with excess exactly the ramification away from $D$. Thus each $f_j^4$ is Belyi in the quartic case and $\deg D_j=bd+2-2g$.

For nonempty $I$ let $U_I=\bigcup_{j\in I}D_j$ reduced. Its truncated count equals $\log\operatorname{lcm}_{j\in I} Q_j+O(1)$ by good reduction of the maps and disjointness of distinct geometric points outside fixed primes. Theorem A gives a lower bound $(2g-2+\deg U_I)t-o(T)$. For the reverse bound take one $D_j$ in the union, whose count is $bdt+o(T)$, and charge the other points at full height. Hence by inclusion-exclusion
$$
 \log\gcd_{j\in I}Q_j
 =\big(\deg\bigcap_{j\in I}D_j+2g-2\big)t+o(T).                 \tag{2}
$$
For $g=0$ at least two geometric points belong to **all** the boundaries. For an exact prime incidence pattern on a proper nonempty subset of the indices, its log weight is $t$ times the number of geometric points with exactly that pattern, up to $o(T)$. Only the all-member pattern has the correction $2g-2$.

## Count without exponentiating the error

For $g=1$ the entire fixed curve contributes only $(2+T)^{O(1)}$ points by Mordell–Weil and canonical height comparison. For $g=0$ identify $X$ with the rational line using a rational point. Choose two distinct common geometric points and a fractional linear coordinate $w$ with zero and pole there over a fixed Galois splitting field $K$. The argument $u$ is rational, $h(w(u))=O(T)$, and outside fixed bad primes **every** rational prime below a zero or pole of the value divides $G$.

Even nonrational points cost only one depth per rational prime. Enlarge the bad set to exclude ramification, bad projective models and collisions among all distinct conjugates of the two points. Fix a place over each remaining $p$. Since $u$ is rational, valuations at all places over $p$ can be read at this one place using all conjugate functions. At most one conjugate point meets $u$ in reduction there. All nonzero valuations thus have one absolute value $e_p$, the depth of contact, with signed pattern determined by that point. There are boundedly many patterns. Also $\sum e_p\log p=O(T)$ by the height of $w(u)$ and its inverse.

At bad primes and primes in $P$ record all valuations at cost $(2+T)^{O(1+m)}$ possibilities. For any complete valuation record, values with that record differ by units of $K$. Fix one value and bound quotient heights by $O(T)$. Dirichlet's unit theorem and lattice packing give $(2+T)^{O(1)}$ possibilities. The coordinate $w$ is injective. Each used good prime outside $P$ contributes a factor $p$ to $G_{\rm out}$. For $\sigma>0$ the remaining weighted sum is at most
$$
 \exp(O(\sigma T))\prod_p\left(1+\frac{C}{p(p^\sigma-1)}\right)
$$
for a fixed integer $C$. The [prime sum in Two counts](TwoCounts.md#a-supply-of-balanced-records) with $\sigma=1/\sqrt{T\log T}$ gives (1).

## What the estimate removes

Take a dictionary of $\exp(T^{1/2+o(1)})$ pools, each of cardinality $T^{1/2+o(1)}$. Remove every vertex in **any** such connected tuple with outside log gcd at most $T^{1/2+o(1)}$ for any dictionary entry. By (1) the removed set has upper exponent at most one half. For a path of fixed length the endpoints alone suffice for the small gcd test. For a violation of exponent $1/2+\delta$ one can even use $T^{1/2+\epsilon}$ throughout for fixed $0<\epsilon<\delta$. This applies before or after the [strategic deletions](../../ops/repo-map-2026-12/research-opportunities/Tour-Handoff.md#start-with-the-survivors).

The unrestricted upper exponent remains one. An isolated vertex supplies no second coordinate to put on a curve, and a large common prime product can itself encode the starting point. The random supports and their fixed balanced images already fit the half-scale count. Neither pair separation nor (1) forces a tuple through every vertex.

## The possible overlaps vary

For pairs, above any fixed positive cutoff there are only finitely many limiting overlap fractions by (2). They are rational. A limit of one forces equal puncture sets. The [isogeny classification](Three.md#why-near-equality-forces-a-modular-correspondence) then gives equal radicals, hence equal qualifying odd pairs. For partial intersection the two punctured sources can differ.

Every $1/n$ for fixed $n\ge2$ occurs. Let $m(t)=(1-t)/(1+t)$ and take
$$
 f=t^n,\qquad g=m(m(t)^n).
$$
Both reduced pullbacks of $D$ contain $D$, since $m$ permutes $D$. The first is $\{0,\infty\}\cup\mu_{4n}$ and the second its image by $m$. Their intersection is precisely $D$ since $m$ sends the unit circle to the imaginary axis. They generate the rational function field, since only the identity among $t\mapsto\zeta t$, $\zeta^n=1$, preserves the zero of $m(t)^n$ and hence fixes $g$. Thus $d=n$.

Take $t=r/s\to1$ from below using ordered powers of 3 and 5, by irrationality of the log ratio. Both output fractions have odd reduced coordinates, since $m(t)$ has opposite parities after reduction. Their multiplicative heights are comparable to $s^n$. Each pullback has degree $4n+2$ and contains $0,\infty,1$. Its radical on the input is $O_n(15(s-r)s^{4n-1})=o(s^{4n})$ by evaluation of the remaining fixed factors. Fixed bad primes do not change this bound. One sufficiently small fixed multiple of $s^{4n}$ therefore works as budget. Formula (2) gives $(6-2)/(4n)$.

Another fraction is $3/8$. Take $f=t^2+2t$ and $g=m(2t/(1-t^2))$. The branch values belong to $D$. The pullbacks share exactly $0,\infty,-1$ and the two roots of $t^2+2t-1$. The involution $t\mapsto-2-t$ of $f$ does not fix $g$, so $d=2$. Take $t=3^j/5^l$ tending to $\sqrt2-1$ from below by density. Both outputs are in $(0,1)$ with odd reduced entries. For $g$ the two entries before reduction are $s^2-r^2\pm2rs$, each of exact order one at two. The common quadratic factor is $o(s^2)$ and $rs$ has bounded radical. The same argument gives a sharp common budget and (2) gives $(5-2)/8$.

## A path with bounded common radical

Take $f_a(t)=t/(t+a)$ for $a=1,2,4$. The boundaries are
$$
 0,\infty,-a,-a/2,-a(1+i)/2,-a(1-i)/2.
$$
Adjacent pairs share three points, the endpoints only two. Thus the two edge weights approach $T/4$. We can keep the common radical bounded.

Use $t=5^l/2^k\in(1,2)$. For each $j\to\infty$ impose
$$
 k\equiv3^{j-1}\pmod{2\cdot3^{j-1}},\qquad
 k+2\equiv5\cdot11^{j-1}\pmod{10\cdot11^{j-1}},\qquad
 l\equiv0\pmod{\varphi(3^j)\varphi(11^j)}.
$$
The moduli have gcd two and the prescribed parities agree. Irrationality of $\log 5/\log 2$ gives arbitrarily large choices in the real interval even on these progressions. Then $3^j\mid 5^l+2^k$ and $11^j\mid 5^l+4\cdot2^k$ by the unique element of order two modulo an odd prime power (the powers are already $-1$ modulo the underlying primes). The first factor occurs for $a=1,2$, the second for $a=4$. After removing the two axis factors with bounded radical, each radical is $O(2^{4k}3^{1-j})$. All reduced pairs are odd and the three smallest heights are $\gg 2^{4k}$. One common sharp budget exists. Outside fixed bad primes only the two axes can contribute to the common gcd, so it is bounded independently of $j$.
