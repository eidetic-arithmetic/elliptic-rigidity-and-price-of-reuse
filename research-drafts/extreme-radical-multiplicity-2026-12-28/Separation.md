# Counting prime supports instead of points

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Canonical cubes](Concentration.md) · Prime lists

## A bounded number of neighbours

Write $A+B=C$, $0<A\le B$, $\gcd(A,B)=1$, $q=\operatorname{rad}(ABC)$ and
$$
S=\{p:v_p(ABC)\not\equiv0\pmod3\},\qquad W=\prod_{p\in S}p.
$$
For any fixed $K,\delta>0$, in the shell $H\le C<2H$, $q\le KC$, each point has only $O_{K,\delta}(1)$ neighbours with
$$
\gcd(q,q')\ge H^\delta.
$$
Indeed apply [OpenAI, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) over the rationals to the square of the three-mark line with the coordinate boundary and big bundle $\mathcal O(1,1)$. As in the [bounded list proof](Support.md#bounded-lists), the truncated count uses the union of primes. Off a fixed proper locus
$$
(1-\eta)\log(CC')\le\log\operatorname{lcm}(q,q')+O(1).
$$
Take $2\eta<\delta$. Every such pair in large shells lies on a fixed nonzero polynomial in $A/C,A'/C'$. Only finitely many first coordinates kill all coefficients. Their reduced heights are bounded. Every remaining fibre has bounded size.

Consequently on $W\ge H^\delta$ the number of points, number of distinct supports and number of classes of $ABC$ modulo rational cubes agree up to bounded factors. For any $0<\rho<\delta$ one can retain a fixed positive fraction with pairwise support gcd below $H^\rho$ by greedy deletion. Even lists with arbitrary cardinality and product at most $H^M$ for **any fixed** $M$ cover only boundedly many such points per list if outside product is at most $H^{\delta/2}$. Indeed in a separated subfamily take $k>4M/\delta$ points and $\rho<\delta/(2k)$. The union inside the list has log weight at least $(k\delta/2-\binom{k}{2}\rho)\log H>M\log H$. This contradicts the product bound.

## A power map that spends no radical allowance

Of the signed terms $A,B,-C$ choose the two odd ones $s,t$. For $m=2^j$, $j\ge1$, form the positive sum from $s^m,t^m$ and their absolute difference, of height $C_1=\max(|s|,|t|)^m$. Omit $A=B=1$. The new radical $q_1$ divides
$$
q\left|\frac{s^m-t^m}{m(s+t)}\right|.
$$
Indeed the quotient is integral by the factorization into $s-t$ and $s^{2^i}+t^{2^i}$ for $1\le i<j$, each even, and two is already in $q$. For opposite signs the difference quotient is bounded by $m C^{m-1}$ and $C_1=C^m$. For equal signs $s+t=C$ and $|s^m-t^m|\le C_1$. Thus
$$
q_1/C_1\le q/C
$$
with a further factor $1/m$ in the equal-sign case. The map has bounded multiplicity for fixed $m$ by taking positive roots and restoring signs.

The form $G=(s^m-t^m)/(s+t)$ is squarefree of degree $m-1$ and coprime as a polynomial to $st(s+t)$. For $q\le KC$ the [conservation law](Transport.md#a-conservation-law) gives $\operatorname{rad}|G|=C^{m-1+o(1)}$. Primes of repeated occurrence have product at most $|G|/\operatorname{rad}|G|=C^{o(1)}$. Outside fixed resultants the remaining primes occur to order one in the new triple. Therefore
$$
W_1\ge C_1^{1-1/m-o(1)}.
$$
In particular for every fixed $K>0$ and $0<\beta<1$, the limsup double-log exponent of the shell count $q\le KC$ equals that of **distinct supports** with the same constraint and $W\ge C^\beta$. Use $1-1/m>\beta$, boundedly many output shells at scale $H^m$, and the neighbour bound. The reverse direction is inclusion. Here and below the exponent uses $\log\log(2+\text{count})/\log\log H$.

