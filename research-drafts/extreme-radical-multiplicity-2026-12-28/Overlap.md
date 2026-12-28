# Counting occupied supports by their shared prime weight

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Sharp support tests](Shears.md) · [Fixed overlap](Separation.md#a-bounded-number-of-neighbours)

## A direct count with arbitrary prime weights

Use positive primitive sums $A+B=C$, $A\le B$, in $H\le C<2H$ with $q=\operatorname{rad}(ABC)\le KC$ for fixed $K$. Put $T=\log H$ and $W=\prod_{3\nmid v_p(ABC)}p$. One may replace $W$ by **any** divisor of $q$ chosen separately on each witness. Give primes nonnegative real weights $b_p$ of finite squared norm $V=\sum b_p^2\log p$. The weights can be chosen after seeing the whole population.

There is a constant $c>0$ such that for $j=\lfloor(\log\log\log T)^c\rfloor$, $L=4T/j$, and $D=\exp(T^{o(1)})$, the number of occupied supports satisfying
$$
 \sum_{p\mid W}b_p\log p\ge s,\qquad s>0,\qquad s^2>LV,\qquad V>0
$$
is at most
$$
 \boxed{D\,\frac{(T+O_K(1))V}{s^2-LV}}. \tag{1}
$$
The bound also counts witnesses, without any restriction on how many primes can occur in one support. The constants and $D$ are uniform over the weights. This is useful when the exceptional primes vary inside a large pool.

For instance for any fixed $\alpha>0$ and **any** pool $P$ with
$$
 \sum_{p\in P}\log p\le \alpha^2 jT/8,
$$
at most $\exp(T^{o(1)})$ supports have $\log\gcd(W,\prod_{p\in P}p)\ge\alpha T$. Take the indicator of $P$. Even $\exp(T^{1/2+o(1)})$ such pools together cost at most the half exponent. Their products can grow faster than every fixed power of height. The pool may contain, for example, all primes through $\alpha^2 jT/10$ by the prime number theorem. Neither enumerating subsets of this pool nor bounding a single elliptic rank by its size gives this estimate.

## The overlap threshold can shrink

Apply [Alpöge, Anonymous and Claude, VojtaExplicitWith](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/VojtaConjecture.lean#L334-L347) as in [the quantitative calculation](Support.md#quantitative-exceptional-equations), now on the **unmodified square** of the three-mark line with its coordinate boundary, over the rationals in degree one, big bundle $\mathcal O(1,1)$, tolerance $1/j$. Its log canonical divisor has bidegree $(1,1)$. Keep the same fixed local modulus convention and use the size parameter for this square. With $a$ the corresponding constant in Upper take $c=1/(2a)$. Then $e_j=\max(G(g),E_3((j+2)^a))=T^{o(1)}$ in that notation. The truncated count uses the union of primes. Outside the exceptional locus
$$
 (1-1/j)\log(CC')\le\log\operatorname{lcm}(q,q')+e_j+O(1).
$$
Hence $\log\gcd(q,q')\le 2T/j+e_j+O_K(1)<L$ for large $T$.

For completeness the exception polynomial has degree at most $\exp(O(e_j^3))$. There are $O(e_j^2)$ coefficients in each test on two algebraically independent functions, each bounded by $2^{e_j}$. Clear fixed denominators, multiply all nonzero tests and include the fixed excluded locus. Regard the polynomial in $A/C,A'/C'$ as a polynomial in the second variable. At most its degree many first coordinates annihilate every coefficient. **Remove those coordinates first**, since the exception polynomial varies with $T$. On the rest the graph joining pairs with overlap above $L$ has maximum degree at most the degree bound. Greedy coloring and singleton colors for the removed points partition all witnesses into $D=\exp(T^{o(1)})$ classes of pairwise overlap at most $L$.

## Summing the supports directly

In one color take the $N$ witnesses passing the test and sum their indicator vectors $v_W$ in the inner product with prime mass $\log p$. Then
$$
 N^2 s^2\le V\left\|\sum v_W\right\|^2
 \le V\bigl(N(T+O_K(1))+N(N-1)L\bigr).
$$
This proves (1) for $s>0$, as intended throughout. For a population of $N$ arbitrary witnesses, let $f_p$ denote the fraction with $p\mid W$. The same proof, or counting ordered pairs and the exceptional rows directly, gives
$$
 \sum_p f_p^2\log p\le L+O_K(DT/N).
$$
Indeed at most $O(DN)$ ordered pairs are exceptional, including the diagonal. Thus even an adaptively selected pool of total log weight $o(jT)$ captures only $o(T)$ average log weight in any crowd of size $\exp(T^{\Omega(1)})$. In the sharp band $\log W\gg T$ almost all of that weight must escape every such individual pool. The argument does not bound how many pools are needed.

All conclusions apply to [the consecutive-integer tests](Shears.md#why-the-shears-suffice) by taking $K=M$ and grouping the heights dyadically. The log heights are comparable with log budget by the fixed marked-line cutoff.
