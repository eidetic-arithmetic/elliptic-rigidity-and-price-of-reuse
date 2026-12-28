# How often can prime supports cancel?

**Jason Gray and Nick Etz** · Research notes with OpenAI ChatGPT and Luna assistance

[Guide](README.md) · [Three sums](Three.md#the-sharp-list-size-and-a-gap) · [Earlier product bound](Collisions.md)

## A fourth moment with a linear remainder

Fix $M\ge1$ and take **any** population of sorted primitive sums at
$q=\operatorname{rad}(ABC)\le Y\le MC$. Write $T=\log Y$. Choose one witness per distinct radical in the population, arbitrarily. Write $N$ for the number chosen. Attach to each witness either its radical or the rational number
$$
 z=\frac{AB}{C^2}=x(1-x),\qquad x=A/C .
$$
The last operation keeps the primes of all three entries in one multiplicative coordinate. In fact one may use **any** positive rational $z$ with support exactly the primes of $q$, without a height bound on $z$. For a nonzero rational $u$ let $w(u)=\sum_{v_p(u)\ne0}\log p$.

There is an absolute $c>0$ such that, for all sufficiently large $Y$ depending on $M$,
$$
 \#\{(i,j,k,l):w(z_i z_j/(z_k z_l))\le cT\}
     =2N^2-N+O_M(N).                                      \tag{1}
$$
The main term counts equality of index multisets. Even with the allowed errors, **each fixed witness occurs in only boundedly many other quadruples**. This applies to every subfamily. Apart from $O_M(N)$ pairs, the unordered pairs give products separated from every other product by more than $cT$ in this distance. The witnesses may use entirely different primes.

For example suppose that on a simple bipartite graph the distinct radicals on its edges have readings of the form $z_{ij}=u_i v_j e_{ij}$ with $w(e_{ij})\le cT/4$. The two lists may have arbitrary heights and supports. Each edge then lies in $O_M(1)$ rectangles. A complete $a$ by $b$ array has $(a-1)(b-1)=O_M(1)$, so if both sides vary the array is bounded. More generally there are $O_M(a\sqrt b+b)$ edges. Indeed two vertices on the side of size $a$ have boundedly many common neighbours, so $\sum_{j=1}^b\binom{\deg j}2\ll_M a^2$. Apply Cauchy–Schwarz. This excludes dense independent choices even with cancellation between the lists and an individual error on each output. It does not require the lists to be drawn from the population.

## A graph for all short relations at once

By [the gap for distinct radicals](Three.md#the-sharp-list-size-and-a-gap), for some absolute $0<\delta<1$,
$$
 \log\operatorname{lcm}(q_i,q_j)>(1+\delta)T\quad(i\ne j).
$$
Indeed $Y/M\ge Y^{1-\delta}$ eventually. Each support therefore has weight greater than $\delta T$ **outside any one other support**. For a singleton use $\log q_i\ge T/2$ eventually by the [marked-line bound](Transport.md#a-conservation-law). Decrease $\delta$ below $1/2$.

For fixed $r\ge2$ join two vertices if $\log\gcd(q_i,q_j)\ge\delta T/(4r)$. This graph has bounded degree depending on $r,M$. To see this across the whole budget, use [the square argument](Separation.md#a-bounded-number-of-neighbours) with fixed tolerance $\eta<\delta/(8r)$. Outside a fixed proper locus the lower bound $(1-\eta)2(T-\log M)$ for the height term exceeds the upper bound $(2-\delta/(4r))T+O(1)$ for an edge. A fixed nonzero equation for the locus has bounded fibres except at finitely many first coordinates, excluded by $C\ge Y/M$.

Take $c=\delta/2$. On $s\le r$ **distinct** vertices allow any nonzero integer powers $a_i$ and require
$$
                 w\left(\prod z_i^{a_i}\right)\le cT.          \tag{2}
$$
Every component of their induced graph has at least three vertices. For a component of size one or two choose one of its vertices. Remove the support of its possible partner, leaving at least $\delta T$. All other vertices together can remove at most $r\cdot\delta T/(4r)$. Every remaining prime has a nonzero valuation in the product, a contradiction.

The number of ordered $s$-tuples admitting **some** such powers is $O_{r,M}(N^{\lfloor s/3\rfloor})$. There are boundedly many spanning forest shapes. Choose a root per component and follow the edges, with bounded choice at each step. For $s\le5$ a nonempty relation must be connected, so specifying one vertex leaves bounded choice. In (1) first cancel equal indices across the two sides. One or two remaining distinct indices are impossible. With three or four there was no cancellation across the sides, so all indices are in one component. This proves (1).

The argument also works on square classes of the **radicals** for relations with distinct indices and odd exponents, measuring only primes of odd output order. More generally an independent set of the graph has a private prime of total available log weight at least $3\delta T/4$ per vertex in every selection of at most $r$. Thus a fixed positive fraction can be retained with no such short relations at all. No claim about a prime private against the entire population is needed.

## A rectangle at the exact budget

Zero error in (1) does not force the two unordered pairs to agree. Let
$$
 k=100+900m,\quad t=2^k,\quad Y=t^2/4,\qquad m=0,1,2,\ldots .
$$
For $n=t,t-1,t+1,t/2$ respectively take the primitive reduction of
$$
                    4n+(n-1)^2=(n+1)^2.
$$
Divide all entries by four when $n$ is odd. These are primitive because $\gcd(n,n-1)=1$ and for even $n$ the squares are odd. Sorting does not affect any test. The heights are $(t+1)^2,t^2/4,(t+2)^2/4,(t/2+1)^2$, all at least $Y$.

Write $a,b,d,e$ for the radicals of $t-1,t+1,t/2-1,t/2+1$, respectively. They are odd. The four radicals are
$$
               2ab,\qquad 2ad,\qquad 2be,\qquad 2de .       \tag{3}
$$
Here each displayed pair of odd factors is coprime. The first times the last equals the product of the middle two. Since $100\mid k$ and $k\equiv1\pmod9$ is even, $125\mid t-1$ and $27\mid 2^{k-1}+1$ by Euler's theorem and $2^9\equiv-1\pmod{27}$. Hence $a\le(t-1)/25$ and $e\le(t/2+1)/9$. These two savings put **all four** entries of (3) below $Y$.

For distinctness, the only possible common odd factors among different letters are threes in $a,e$ or $b,d$, by subtraction. The latter pair has none since $t\equiv1\pmod3$. Every letter has log weight $(1+o(1))\log t$ by applying the marked-line inequality to consecutive integers adjacent to a power of two. Thus each has a private prime eventually. Also at least two of the three entries in each primitive sum have individual log radicals $(1+o(1))\log t$. All three pair tests in the [reset](../../ops/repo-map-2026-12/research-opportunities/Tour-Handoff.md#start-with-the-survivors) pass for every fixed $0<\epsilon<1/2$. But the input $t$ has [divisor cost](Certificates.md#a-half-exponent-theorem-for-actual-sources) at most two using the readings $1,t$. Four fixed maps of $t$ suffice, so the [moving-map discard](Moving.md#counting-all-descriptions-together) removes them. This is a counterexample to exact uniqueness before that discard, not to the population conjecture.

## What the test sees

The proof applies unchanged after the pair and antecedent discards and to the [balanced images](Certificates.md#two-expensive-families) and [random lists](RandomSupports.md). In the random-list construction it matters that the output includes the primes of the difference. Products of the smooth input ratios alone can reuse an entire list. For balanced images one need not recognize the covering map. For either family the test is on products of readings belonging to distinct radicals, and the [three-sum bound](Three.md) costs at most a factor of three to select them. The unweighted upper exponent before and after (1) is still one. A population can be large and have few product coincidences.
