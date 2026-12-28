# Counting quartic radicals by successive divisibility observations

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · Fixed divisor records · [Sparse progression count](OrderMass.md)

## An unweighted upper half

Work with primitive $0<a<b$, $\log b\le H$, $H\ge3$, and
$$
 F=ab(b^n-a^n),\qquad Q=\operatorname{rad} F,\qquad X=\min(a,b-a).
$$
Use $n=4$ for [the original quartic count](Quartic.md#a-single-integer-per-triple), or the growing $n=H^{o(1)}$ in [the progression count](OrderMass.md#a-two-sided-count-of-distinct-products). In either count $Q\le M b^n$ for fixed $M$. Write $\tau(n)$ for the number of divisors of $n$ in this note.

The following choices are allowed.

* A record at $p$ is either blank or a depth $j\ge1$ with the projective residue of $(a,b)$ modulo $p^j$, where $p^j\mid F$. Depths need not be maximal. A complete record uses each prime at most once. Write $m$ for the product of its nonblank prime powers. Require $\log m\le4H$, or allow just one nonblank entry of depth one.
* Before reading a record, choose a rule that asks for the primes in any order, without repetition. At each step the next prime and a probability distribution $\pi$ over the allowed answers may depend on **all previous answers**. The same rule is used for the population, and may be designed after seeing it. Allow a different rule in each dyadic box of $b,X$. It is enough to visit all primes through $\exp((n+2)H)$, with blanks at unused primes.
* An answer $v$ at $p$ costs $\min(\log p,-\log\pi(v))$, taking $-\log0=\infty$. Add a final cost $\log^+(bX/m)$ for ambiguity. Let $C$ be the least total cost over valid records of the point for this rule.

For $2\le n\le H^{1/8}$ the following bound is uniform over all rules:
$$
 \boxed{\log\big(1+\#\{(a,b): C\le B\}\big)
 \le B+O\left(\sqrt{\frac{H\tau(n)}{\log H}}\right)\qquad(B\ge0).} \tag{1}
$$
There is no weight in this count. In fact the same bound holds for the size of any nonempty family with **mean** cost at most $B$. In the two applications $B\le H^{1/2+o(1)}$ gives the upper half. One can also use a dictionary of $\exp(H^{1/2+o(1)})$ different rules at that scale.

The radical constraint guarantees cheap final ambiguity. Indeed
$$
 \frac{|F|}{Q}\ge\frac{a(b-a)}{M}\ge\frac{bX}{2M}.
$$
Thus it suffices even to use only primes occurring repeatedly. If one of these primes exceeds $bX$, keep it alone to depth one. Otherwise multiply their prime powers successively, stopping as soon as $bX$ is reached and shortening the last power to the first depth that suffices. The product is then at most $(bX)^2$. If the threshold is never reached, the full repeated product is at least $|F|/Q$. These rules bound final ambiguity by $\log(2M)$. The open issue is the cost of the answers.

## Proof by a sum over the decision tree

In a dyadic box $b\asymp D,X\asymp E$ split according to the smaller of $a,b-a$. In coordinates $(b,a)$ or $(b,b-a)$ the points lie in a rectangle of area $O(DE)$. Two with the same transcript have determinant divisible by $m$. Ordering the distinct primitive directions by slope, the triangles formed by successive pairs and the origin have disjoint interiors and area at least $m/2$. Thus the transcript admits $O(1+DE/m)$ points. In particular, after multiplying by $\min(1,m/(bX))$ the total per transcript is $O(1)$.

At depth $j$ the number of possible projective residues at $p$ is at most
$$
 c_p=2+\#\{u\in(\mathbb Z/p^j)^\times:u^n=1\}
$$
where in what follows we take the maximum over depths. There are the two axis directions, or both entries are units. By the structure of the unit groups, $c_p\le 2+2n$, and for $p\nmid 2n$ we have $c_p=2+\gcd(n,p-1)$.

Let $A$ be the sum of the answer costs, without final ambiguity. For $\sigma>0$, sum $\exp(-A)m^{-\sigma}$ over all transcripts, relaxing consistency of the answers. At the node for $p$ the sum of the outgoing factors is at most
$$
 D_p=1+\frac1p+\frac{c_p}{p(p^\sigma-1)}.
$$
Indeed each factor is $\max(\pi(v),1/p)p^{-j\sigma}$ with $j=0$ for a blank. The probability part contributes at most one. Sum the rest by depth. By induction the full sum is at most $\prod_p D_p$ over the allowed primes, even with history-dependent order, since the children of one node have the very same set of unused primes. One can cap the depths at $(n+2)H/\log p$ throughout. Undoing the tilt for $\log m\le4H$ costs $e^{4\sigma H}$. For single entries of depth one sum with no tilt, obtaining at most $\prod_p(1+(1+c_p)/p)$ by allowing every prime a blank or depth one.

Put $x=H^{1/3}$ and $\sigma=\sqrt{\tau(n)/(H\log H)}$. The primes through $x$ contribute $O(x\log H)$ to $\log\prod D_p$ by the crude bound on $c_p$. The sum of $1/p$ over allowed primes is $O(\log H)$. For the remaining term use
$$
 \sum_{p>x}\frac{c_p}{p\log p}\ll\frac{\tau(n)}{\log H}. \tag{2}
$$
Indeed $x>n^2$ for large $H$, and $\gcd(n,p-1)=\sum_{d\mid n,\ p\equiv1\bmod d}\varphi(d)$. On each interval $V<p\le2V$ above $x$, Brun–Titchmarsh gives $O(V/(\varphi(d)\log V))$ such primes per divisor, also using the ordinary prime bound for $d=1$. The weights $\varphi(d)$ cancel. Sum the resulting $O(\tau(n)/\log^2 V)$ over dyadic $V$. This proves (2). Since $p^\sigma-1\ge\sigma\log p$, the logarithmic cost including $4\sigma H$ is $O(\sqrt{H\tau(n)/\log H})$. The single-entry bound costs only $O((1+n)\log H)$ in the logarithm.

Choose a least-cost transcript for each point. Applying the triangle estimate and summing the $O(H^2)$ boxes proves
$$
 \sum_{(a,b)}e^{-C(a,b)}\le
 \exp\left(O\left(\sqrt{H\tau(n)/\log H}\right)\right).
$$
Jensen gives the mean-cost assertion and (1).

## The rare answers cannot carry the count

In a single box choose one transcript per point by any deterministic convention with final ambiguity at most $\log(2M)$, for instance the repeated-prime rule above. Take the uniform distribution on a family of $N$ points, ask in any adaptive order, and at each node use the actual conditional probabilities of its answers. Put $I_p=-\log\pi(v)$ for the answer observed on the random path. Then
$$
 \Pr\left\{\sum_p(I_p-\log p)_+\ge u\right\}
 \ll_M\exp\left(O\left(\sqrt{H\tau(n)/\log H}\right)-u\right). \tag{3}
$$
Indeed $\sum I_p$ is the negative log probability of the transcript, at most $\log N$. The indicated paths therefore have cost at most $\log N-u+\log(2M)$, and (1) applies. The sum of the excesses has expectation $O_M(\sqrt{H\tau(n)/\log H})$.

In particular the expected sum of $I_p$ over answers with conditional probability at most $p^{-2}$ is at most twice this order, since $I_p\ge2\log p$ there. Equivalently, for this box
$$
 \log N=
 \mathbb E\sum_{\pi(v)>p^{-2}}I_p+
 O_M\left(\sqrt{H\tau(n)/\log H}\right).
$$
Here the full transcript entropy differs from $\log N$ by $O_M(1)$ by the same triangle estimate. This conclusion includes blanks and every choice of query order. To prove the unrestricted half it would suffice to control the information in the more frequent answers. A large number of extremely improbable individual residue choices alone cannot explain a violation.

## Which actual families are counted?

A simple version predicts one specific answer with certainty at each step. At a mistake the full price is just $\log p$, independently of depth. More generally the next $m_0$ primes to examine closely can be chosen one by one from the earlier answers, giving them uniform distributions over possible depths and directions. Each costs $O(\log H)$ since there are $O((1+n)^2 H)$ answers per prime. At other primes use any single predicted answer. Thus $m_0\le H^{1/2+o(1)}$ and average log product of mistaken primes at most $H^{1/2+o(1)}$ suffice. This permits moving prime lists with no bound on the product of correctly predicted entries.

The exponent in (1) at cost $O(\sqrt H)$ is attained by actual distinct quartic radicals and by the distinct progression products of [OrderMass](OrderMass.md#a-two-sided-count-of-distinct-products). Use the always-blank prediction and record the full powers in $ab$ alone. They give $m=ab\ge bX$, so the cost is at most $\log\operatorname{rad}(ab)$. For the [logistic pairs](Logistic.md#turning-the-mean-into-distinct-radicals) this is $O(\sqrt T)$ at input scale $T$. To ensure the root log height is comparable to $T$, replace each reduced quotient $b/a$ by its $d$th power for $d=\lfloor T/\log b\rfloor$. This loses at most $O(T)$ in multiplicity, preserves the odd prime list, places the new $\log b$ in $[T/2,T]$, and increases the relative gap by at most $O(T)$ by the geometric sum. This factor is absorbed by $e^w$ there. Select the shell after this replacement. At degree four the same [three-height proof](Logistic.md#turning-the-mean-into-distinct-radicals) applies, and at the growing degree use [the budget matching argument](OrderMass.md#match-the-growing-modulus-to-the-actual-budget), with $w$ decreased by $O(\log T)$. Both give the half exponent among points with this cheap transcript. No general bound on the cost of the more frequent answers in (3) has been proved here.
