# One growing power separates every pair

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Progression layers](Progressions.md) · [Consecutive powers](Consecutive.md)

## A uniform gap without a radical hypothesis

Take **all** primitive sums $0<A\le B$, $A+B=C$, $H\le C<2H$. Write $x=A/C$, $T=\log H$,
$$
 Q_m(x)=\operatorname{rad}\big(AC(C^m-A^m)\big),\qquad U=mT.
$$
For every integer degree $m=m(H)\to\infty$, with no restriction on the rate,
$$
 \boxed{\max_{x\ne y}\log\gcd(Q_m(x),Q_m(y))=o(U).} \tag{1}
$$
On the other hand $\log Q_m(x)=(1+o(1))U$ uniformly by the [marked-line inequality and trivial upper bound](Progressions.md#why-a-single-support-suffices), which work for composite $m$ as well.

Thus **any** divisor of the support with log weight at least $\alpha U$, for any fixed $\alpha>0$, identifies the input uniquely among the entire shell once $H,m$ are large. This is uniqueness given the degree and shell. It supplies no efficient inverse algorithm. At prime degree it applies to the [simple progression layer](Progressions.md#the-count) and even to any fixed positive fraction of its weight. In [the consecutive graph](Consecutive.md#keep-the-budget-in-the-intersection) every vertex has degree one, and every edge has exactly one witness. In any prescribed subset of the shell the count with radical at most $Y$ is **exactly** the number of its edges with endpoint gcd at most $Y$.

## What the exceptional curves would have to be

Suppose an overlap at least $\alpha U$ persists along a sequence with $H,m\to\infty$. Apply [OpenAI, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) to $(x^m,y^m)$ on the [three-mark square](Separation.md#a-bounded-number-of-neighbours) with tolerance $\eta<\alpha/4$. Off a fixed proper locus,
$$
 (1-\eta)m(\log C+\log C')\le
 \log\operatorname{lcm}(Q_m(x),Q_m(y))+O(1).
$$
Since $Q_m(x)\le 2C^{m+2}$ and likewise for $y=A'/C'$, this is impossible eventually. Pass to one curve with infinitely many distinct rational points, avoiding its finitely many singular points and intersections with other components. Both projections vary since both heights tend to infinity. The component is defined over the rationals and geometrically integral, as a distinct conjugate would intersect it in only finitely many points.

On its smooth projective normalization write $f,g$ for the two projections and $D$ for the **reduced zeros and poles only** of both. Apply Theorem A again over the rationals in degree one, with big line bundle $(f,g)^*\mathcal O(1,1)$. Its logarithmic height is $2U+O(m+1)$. The truncated count for $D$ is at most
$$
 \log\operatorname{rad}(ACA'C')+O(1)=O(T).
$$
Indeed away from finitely many primes the maps and divisor extend to good models and a meeting with $D$ forces a zero or pole in a coordinate modulo that prime. If $\deg(K+D)>0$, the ratio of its height to the big height tends to a positive constant by height comparison on a curve. Choose smaller tolerance. The exceptional set on the curve is finite, giving a contradiction.

There must be genus zero and exactly two boundary points, since $f$ alone has a zero and a pole. Both functions are constant multiples of powers of the same parameter over the algebraic closure. Their degrees agree since their logarithmic height ratio tends to one. Thus either $fg$ or $f/g$ is constant. The product tends to zero and is nonzero. The quotient would give $(x/y)^m=c$ for a fixed positive rational $c$. Every prime valuation of $c$ is divisible by arbitrarily large $m$, forcing $c=1$ and $x=y$. This proves (1).

## Removing the quantitative exceptional equations

Fix $\epsilon>0$. With $j=\lfloor(\log\log\log T)^c\rfloor$ from [the explicit square estimate](Overlap.md#the-overlap-threshold-can-shrink), for **every** $m\ge T^{1+\epsilon}$ and all sufficiently large $H$ we have
$$
 \log\gcd(Q_m(x),Q_m(y))\le 4U/j\qquad(x\ne y). \tag{2}
$$

Keep the tests in [Alpöge, Anonymous and Claude's explicit inequality](Upper.md#the-cost-of-avoiding-all-exceptional-equations) separate. Each is an integral polynomial of degree $\le e_j$ and coefficient one-norm $\le 2^{e_j}$ in two fixed algebraically independent rational functions. After clearing fixed denominators raised to power $e_j$ it gives a **nonzero** polynomial $P$ in the two coordinates of degree and log one-norm at most $E=T^{o(1)}$, uniformly over tests. Indeed coefficient norms multiply submultiplicatively. Fixed algebraic coefficients can be cleared by taking the product of the fixed field conjugates after integral scaling. Include one nonzero fixed equation containing the fixed excluded locus. Increase $E$ to at least two. Multiplying all the varying tests together here would lose the bound.

We show that no such $P$ vanishes at $(x^m,y^m)$. Distinct $x,y$ in this shell are multiplicatively independent. Otherwise by prime valuations they are powers of a common positive rational $v<1$ with distinct positive integer exponents. Their log heights would differ by at least $\log 2$, impossible in the half-open shell.

For a nonzero term indexed by $(a,b)$ give it weight $w=a\log(1/x)+b\log(1/y)$. Let $w_0$ be the minimum, attained uniquely. The exponents with $w-w_0<1/(10E)$ are collinear. Otherwise the two difference rows from the minimum would have absolute determinant at least one, and Cramer's rule would bound both logarithms by $2E/(10E)<\log 2$. Divide by the minimal-weight monomial. If $P$ vanishes, the cluster has absolute value at most
$$
 \exp(E-m/(10E)).
$$
One term alone is impossible. Along the primitive direction $(r,s)$ from the minimum the cluster equals $P_0(u^m)$ for $u=x^r y^s<1$, $|r|,|s|\le E$. The polynomial $P_0$ has integral coefficients, nonzero constant term, degree $\le 2E$ and log one-norm $\le E$. We have $\log 2\le h(u)\ll ET$ for absolute logarithmic height $h$.

Here we use the linear forms step of [the algebraic-rays manuscript](../../papers/14-Cubic-Septic-Last-Height-Rank-Transition-and-Algebraic-Rays/Cubic-Septic-Last-Height-Rank-Transition-and-Algebraic-Rays.tex#L797-L808) with two logarithms and variable field degree. For each root $\beta$ of $P_0$, its degree is at most $2E$ and $h(\beta)\le E$ by the Mahler measure bound. For $\beta>0$, $u^m\ne\beta$ by height. Baker and Wüstholz, *Logarithmic forms and group varieties*, J. reine angew. Math. 442 (1993), 19–62, gives
$$
 \log|m\log u-\log\beta|\ge -E^{O(1)} T\log(2m).
$$
Indeed the two modified heights are $O(ET)$ and $O(E^2)$ even allowing for the sizes of the chosen real logarithms, the degree is $O(E)$ and the fixed two-logarithm constant is polynomial in that degree up to a logarithm. For $\beta=1$ use $1-u\ge\exp(-h(u))$ directly. Since $|\beta|\ge\exp(-2E^2)$, the same lower bound with adjusted constants holds for $\log|u^m-\beta|$, using $|e^z-1|\gg\min(1,|z|)$ for real $z$. Negative roots are at least $|\beta|$ away. For nonreal roots apply the height bound to $\beta-\bar\beta\ne0$, of degree at most $4E^2$ and height at most $2E+\log 2$.

Taking the product over roots gives $\log|P_0(u^m)|\ge-E^{O(1)}T\log(2m)$. This contradicts the cluster bound uniformly since $m/\log(2m)\gg_\epsilon T^{1+\epsilon}/\log T$. This proves avoidance of every test. The explicit square inequality now gives
$$
 \log\gcd(Q_m(x),Q_m(y))
 \le (m/j+2)(\log C+\log C')+e_j+O(1)\le 4U/j,
$$
as required.

## A direct count with no exceptional multiplier

For a fixed degree in (2), use any pool of log weight $\le\alpha^2 Uj/16$. At most $j/6$ inputs share log weight at least $\alpha U$ with it. Indeed the [squared norm argument](Overlap.md#summing-the-supports-directly) gives
$$
 N^2\alpha^2 U^2\le(\alpha^2 Uj/16)(2NU+4N^2 U/j).
$$
At prime degree this includes the progression primes through $\alpha^2m^2Tj/256$ for fixed $\alpha>0$ by [Brun–Titchmarsh](Progressions.md#a-simultaneous-estimate-at-growing-precision). At **any** growing degree, (1) gives the analogous constant bound for pools of log weight $KU$ and fixed $K,\alpha>0$.

These counts are per pool and degree. Before the budget test even the matching has order $H^2$ edges. The outstanding count concerns how often an edge has small gcd.
