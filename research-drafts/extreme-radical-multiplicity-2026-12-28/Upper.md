# Counting the exceptional equations

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Guide](README.md) · [The threefold argument](../../ops/repo-map-2026-12/research-opportunities/Extreme-Height.md#one-exceptional-divisor)

## A rate for the entire population

For each fixed rational configuration $D$ in the guide there is a constant $\gamma_D>0$ such that, writing $T=\log Y$ and $\log_3 T=\log\log\log T$ for sufficiently large $T$,
$$
\log(2+E_D(Y))\ll_D\frac{T}{(\log_3 T)^{\gamma_D}}.
$$
The exponent can be extremely small. This supplies a rate for the subpower bound. It still gives only one as an upper bound for the limsup in the guide.

Use the first, bounded-degree implication in Alpöge, Anonymous and Claude's [VojtaExplicitWith](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean#L334-L347), with [the specified functions](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean#L258-L262) and [project 06 theorem](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/projects/06-vojta/src/Statements/VojtaConjectureProved.lean). Take the smooth projective threefold obtained by first blowing up the marked diagonal points in $(\mathbb P^1)^3$, then the strict small diagonal. As proved in the linked threefold argument, its reduced boundary has normal crossings and the log canonical divisor is linearly equivalent to $bA+E$ for $b=|D|-2$, $A$ the big pullback of the sum of coordinate hyperplanes and $E$ the final exceptional divisor. Use rational points, base field $\mathbb Q$, a fixed finite excluded set and fixed Weil functions.

Fix data of size $g$ supplied by the theorem. For integers $j\ge2$ use tolerance $1/j$ (so $\lfloor(1/j)^{-1}\rfloor=j$), and write $E_k(u)$ for $k$ iterations of $u\mapsto 2^u$. The theorem charges
$$
B_j=E_3((j+2)^a),\qquad a=2^{2\cdot10^{15}(g+2)^5},\qquad
e_j=\max(G(g),B_j)
$$
with $G$ the fixed five-exponential function. Here the degree bound and ground field degree are both one. A single local modulus $N$ works for every $j$: take the one for $1/2$. In [Data.IsModulus](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean#L312-L328) the three local bounds use only $G(g)$ and the extra condition has antecedent $\epsilon>1$. Thus the additive error including the Weil term and fixed model changes is at most $B_j+O_D(1)$.

## The cost of avoiding all exceptional equations

In addition to a fixed proper locus the exception tests nonzero polynomials in three fixed algebraically independent rational functions $\tau_i$. By [Bounded](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean#L22-L24), total degree is at most $e=e_j$ and coefficient one-norm at most $2^e$. Thus there are at most
$$
(2^{e+1}+1)^{\binom{e+3}{3}}=\exp(O(e^4))
$$
tests. Work on a fixed affine open of the original product where the blowups are isomorphisms, the fixed exceptions are avoided and the functions are regular with fixed denominators nonzero. Clearing denominators in each test gives a nonzero polynomial of degree $O_D(e)$, by algebraic independence. Include equations cutting out the discarded locus by taking a nonzero polynomial vanishing on it. Multiplication gives a single nonzero exception polynomial of degree at most $\exp(O_D(e^4))$. A set of more than this many affine coordinates therefore contains an allowed triple by interpolation. Include all equal-coordinate diagonals in the discarded locus.

## From a triple to a count

The linked argument gives, outside this exception,
$$
(b-1/j)\sum_{i=1}^3\log h_i+h_E
\le\log\operatorname{lcm}(q_1,q_2,q_3)+B_j+O_D(1).
$$
For three extreme sources the right side without the error is at most $3T$, and the first term on the left is at least $3T-3T/(bj)$. Group points by a good prime $p\nmid q$ among the first $1+\lfloor T/\log 2\rfloor$ good primes, then by projective residue modulo the least power $p^k$ with
$$
k\log p>3T/(bj)+B_j+C_D .
$$
The choice of prime is possible by multiplication. Each common class avoids the marks modulo $p$, so $h_E\ge k\log p-O_D(1)$. With $C_D$ sufficiently large no allowed triple fits. There are $O_D((1+T)^3\exp(3T/(bj)+B_j))$ classes by the prime size bound. The interpolation estimate now yields
$$
\log(2+E_D(Y))\ll_D T/j+e_j^4+\log(2+T).
$$
Take $j=\lfloor(\log_3 T)^{1/(2a)}\rfloor$. Then $e_j^4=T^{o(1)}$ since $(j+2)^a=O_D(\sqrt{\log_3 T})$, proving the result with $\gamma_D=1/(2a)$.

## What the half exponent asks of the arithmetic

The last step works with any uniform error $C(j)$ and exceptional polynomial of degree $L(j)$ on the original threefold chart. It costs
$$
O_D(T/j+C(j)+\log(2+L(j))+\log(2+T)).
$$
Thus $C(j)+\log(2+L(j))\le j^{1+o(1)}$ would suffice by taking $j\sim\sqrt T$. Conversely this combined cost cannot be $O(j^{1-\delta})$ for any fixed $0<\delta<1$: taking $j\asymp T^{1/(2-\delta)}$ would contradict the [crowds](Capacity.md#consequences-for-actual-populations). This obstruction applies even if the inequality is required only on triples of extreme sources with a common budget. The arithmetic input above has much larger cost.

More precisely the combined cost is $\gg_D j/(\log j)^2$ along an unbounded sequence. At the budgets in the lower bound take $j=\lceil K\sqrt T\log T\rceil$ with $K$ fixed sufficiently large to absorb the $T/j$ term in the known lower bound. The remaining $\sqrt T/\log T$ is comparable to $j/(\log j)^2$.
