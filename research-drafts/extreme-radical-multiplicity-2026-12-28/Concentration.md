# Belyi transport and the valuation-pattern lemma

**Jason Gray and Nick Etz** · Excerpts for this edition

## Moving the whole shell

Suppose a fixed rational map $f$ of degree $n$ takes the source marks to target marks and every branch value is a target mark. By [Transport](Transport.md#a-conservation-law), $h(f(v))\asymp_f h(v)^n$ and
$$
w_D(v)\ll_{D,D',f} w_{D'}(f(v)).
$$
The latter follows by taking reciprocals in the one-sided comparison and clipping at one. Omit the finitely many points mapping to marks. The image lies in boundedly many dyadic shells, with multiplicity at most $n$. Thus $\alpha_D\le\alpha_{D'}$. The same inequality holds for the exponent of a restricted output sum whenever every sufficiently tall image meets the restriction.

A projectivity sends the three standard marks into any three specified marks. In reverse we give the short rational Belyi construction. Normalize three of the given marks to $0,1,\infty$. If there is another, transform it into $a/(a+b)$ for positive integers $a,b$ by a permutation of the three standard values. Apply
$$
t\longmapsto \frac{(a+b)^{a+b}}{a^a b^b}\,t^a(1-t)^b .
$$
The extra mark goes to one, the two finite standard marks coalesce at zero, and infinity stays fixed. Differentiation puts every branch value in the standard triple. The rational image set still contains the standard triple and has strictly fewer points. Iterate. Previous branch values remain marked throughout. This proves universality.


## Forcing the full valuation pattern, including on ordinary inputs

Let a fixed rational map of degree $n$ have, in each marked fiber, one simple point and $(n-1)/r$ points of multiplicity $r$. Each reading is therefore a simple linear factor times the $r$th power of a squarefree form $G$ of degree $g=(n-1)/r$, up to fixed normalization factors. Write $h_0$ for input height and $h\asymp h_0^n$ for output height. Write $u_i$ for the product of primes occurring at exact valuation $r$ in the reading and $a_i$ for its residual factor after dividing out $u_i^r$.

The input is **not assumed extreme**. Apply [OpenAI, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) on the rational line to the reduced divisor of $G$ alone, with degree bound one, standard big line bundle and tolerance one. Outside a fixed finite set,
$$
\operatorname{rad}|G(v)|\gg_f h_0^{g-3},\qquad
|G(v)|/\operatorname{rad}|G(v)|\ll_f h_0^3 .
$$
The product of the primes of multiplicity at least two in $G(v)$ is bounded by the second expression. Remove them and finitely many bad primes, including resultants with the simple factor and the other fibers, primes of normalization and primes of non-distinct reduction. The remaining primes contribute exactly order $r$ to their single output reading. Their product is $\gg_f h_0^{g-6}$. Hence the prescribed $u_i$ satisfies
$$
u_i\gg_f h^{1/r-(6+1/r)/n},\qquad
a_i\ll_f h^{(6r+1)/n}.
$$
The trivial size bound gives the upper bound on $u_i$. Choose $n$ first and then the shell sufficiently large. This proves the valuation-pattern bounds uniformly, with arbitrarily small tolerance.

