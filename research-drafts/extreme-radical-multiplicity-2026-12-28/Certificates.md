# How much divisibility identifies one source?

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Thread guide](README.md) · [Shell argument that prompted the test](../../ops/repo-map-2026-12/research-opportunities/Stopping-the-Record.md#a-shell-lemma)

## A half-exponent theorem for actual sources

Use the guide's rational configuration $D$ and $b=d-2$. For a source $v$ put $X=\min_i |L_i(v)|$ and define
$$
C(v)=\min_{m_i\mid |L_i(v)|}
  \left(\prod_i\operatorname{rad} m_i\right)
  \max\left(1,\frac{h X}{\prod_i m_i}\right)
$$
with positive divisors, including one. The first factor charges the different primes named at each mark. The second estimates the number of primitive candidates left in a strip of area comparable to $hX$. This tests divisors of the given numbers and does not refer to other points in the population.

**Theorem.** Put $T=\log Y$. For every fixed $K>0$, count only the extreme sources with $C(v)\le\exp(K\sqrt T)$. Denote their number by $E_{D,K}(Y)$. Then
$$
\limsup_{Y\to\infty}
\frac{\log\log(2+E_{D,K}(Y))}{\log\log Y}=\frac12 .
$$
This also holds counting distinct radicals. The upper bound extends to $\log C\le T^{1/2+o(1)}$ with the corresponding little-oh in the conclusion. Below we also build extreme populations with $C=h^{2/3+o(1)}$, and for $d\ge4$ with $C=h^{1+o(1)}$.

## Count by reciprocal cost

In fact, for $T\ge3$,
$$
\sum_{v:\ h\le e^T}\frac{1}{C(v)}
\le \exp\big(O_D(\sqrt{T/\log T})\big).
$$
Group $h,X$ in dyadic intervals of scales $H,U$ and fix a minimizing mark. These points lie in a centered parallelogram of area $O_D(HU)$ using that mark and another as coordinates. For a fixed tuple $m_i$, the congruences give a lattice of index $\gg_D \prod m_i$ whenever a primitive solution exists. Indeed, at a prime the largest modulus alone gives its full index and all the others divide fixed pair determinants by primitivity. Multiply local indices. The triangle argument in the linked shell lemma bounds the number of primitive points by $O_D(1+HU/\prod m_i)$. Charge every point to one minimizing tuple. Its reciprocal weight cancels this count up to a constant and leaves $1/\prod\operatorname{rad} m_i$.

The sum over all choices in a group is therefore at most a constant times
$$
\left(\sum_{m\ll_D e^T}\frac1{\operatorname{rad}m}\right)^d.
$$
For $0<\sigma<1/4$ the inner sum is at most
$$
O_D(e^{\sigma T})\prod_p\left(1+\frac1{p(p^\sigma-1)}\right).
$$
Put $z=1/\sigma$. For $p\le z$ the logarithms cost $O(z/\log z)$ by bounding with $\log(1+z/(p\log p))$, splitting at $\sqrt z$ and summing dyadically as in the [matrix estimate](Adaptive.md#dense-sets-of-cheap-pairs). Above $z$ use $z\sum_{p>z}1/(p\log p)\ll z/\log z$ by partial summation. Take $\sigma=1/\sqrt{T\log T}$ for large $T$. The $O_D(T^2)$ groups are absorbed. This proof is elementary and does not impose a radical budget.

Now $q_D\le Y$ implies $\log h=O_D(1+\log Y)$ by the [marked-line inequality](Transport.md#a-conservation-law) with tolerance $b/2$. Hence for any $R\ge1$ the extreme count with $C\le R$ is at most
$$
R\exp(O_D(\sqrt{T/\log T})).
$$
Alternatively remove heights above $Y^{2/b}$ by the bounded-occupancy conclusion of the [threefold argument](../../ops/repo-map-2026-12/research-opportunities/Extreme-Height.md#why-even-a-single-cell-cannot-overflow).

## Matching lower exponent by rescaling every ratio

Use parameter $U$ in place of $T$ in [Capacity](Capacity.md#consequences-for-actual-populations), with $s=\sqrt U/\log U$, full primorial $P$ through $\sqrt{2U}$, and the one-bin ratios $x/y>1$. We have $\log x\le U$, $x-y\le xe^{-s}/P$ and $\operatorname{rad}(xy)\mid P$. Their log count is $\gg\sqrt U/\log U$. Their actual heights could be much smaller than $e^U$.

Fix $A>\max(1,4/(bK^2))$. Raise each ratio individually to the integer power $k=\lfloor AU/\log x\rfloor$. Write $a=x^k,c=y^k$. Then
$$
AU/2\le\log a\le AU,\qquad a-c\le k a e^{-s}/P,\qquad \operatorname{rad}(ac)\mid P .
$$
The lower bound uses $\lfloor t\rfloor\ge t/2$ for every $t\ge1$. The middle inequality follows from $1-r^k\le k(1-r)$ for $0<r<1$. At most $O_A(U)$ originals give one result, since the power determines its positive root. Group once more to retain $J\le a<2J$ at another polynomial loss.

Apply a fixed rational projectivity sending $0,\infty,1$ to three marks. At the image $h\asymp_D J$ and $q_D\ll_{A,D} Ue^{-s}J^b$ by [transport](Transport.md#a-conservation-law). Choose $Y=\lceil J^b e^{-s/2}\rceil$. Thus $T\ge (Ab/2-o(1))U$. At the first two marks use the entire two values as divisors, and one elsewhere. Those values have sizes comparable to $J$ and radical product $O_D(P)$ because the projectivity changes the pair by fixed factors and a bounded gcd. Therefore $\log C\le(\sqrt2+o(1))\sqrt U$. This fits any stated $K$, and $T\le AbU+O(1)$. The count proves the lower half, with the same exponent for distinct radicals by [bounded lists](../../ops/repo-map-2026-12/research-opportunities/Extreme-Height.md#how-many-different-radicals-survive).

## Two expensive families

For any three prescribed marks there are populations of size $\exp((\log Y)^{1/2-o(1)})$ with $C=h^{2/3+o(1)}$. For any four prescribed marks there are such populations with $C=h^{1+o(1)}$. In both cases they can escape every fixed thin set eventually as in [Escape](Escape.md). Here we start anew from the unpowered ratios in Escape. The point-dependent powers in the preceding section play no role. [Moving maps](Moving.md) explains how to adjust height while also preserving escape.

Write $r=3$ for the three-mark construction and $r=2$ for four marks. In the first case use the elliptic quotient and prime multiplication of [Escape](Escape.md#a-map-of-coprime-degree-with-three-almost-equal-losses). In the second case take the double cover of the line branched at the four chosen rational marks. In coordinates with one mark at infinity its equation is $y^2=\prod_{i=1}^3(x-a_i)$ for distinct rational $a_i$. This is an elliptic curve with the rational point at infinity as origin. The quotient by negation is the $x$ coordinate. Multiplication by an odd prime $\ell$ fixes the four points of order dividing two. It descends to a rational map of degree $n=\ell^2$ with one unramified preimage and $(n-1)/2$ double preimages over each mark, unramified elsewhere, by the same local-degree calculation.

In both cases begin with the three-mark smooth crowd, sending its marks to three of the branch values. The map sends the chosen input marks into the branch set and all branch values are among the targets. For fixed $\ell$ the one-sided comparison therefore carries the crowd to the required budget. Use the coprime-degree argument and diagonal choice of stages in Escape, increasing $\ell$ arbitrarily slowly. At each branch reading its radical exponent is $1/r+O(1/n)+o(1)$ by the loss formula. All remaining fixed readings have exponent one. To see exactly how much of each value can be covered by divisors of small radical, keep the following factorization information.

At a branch reading the pullback is a constant times a linear form times $G^{r}$, where $G$ is a squarefree form of degree $(n-1)/r$ with no zero at the three input marks. This follows from the fiber multiplicities, since the unique simple preimage is a branch-set point and every branch-set point maps unramified to a branch-set point. At any other target reading the pullback is squarefree of degree $n$ disjoint from the three input marks. For these squarefree extra factors the full-radical statement of [Transport](Transport.md#a-conservation-law) applies. Using $h$ for output height, they satisfy $|G|/\operatorname{rad}|G|=h^{o(1)}$ at each fixed stage. Fixed denominators and the normalization gcd are bounded for a fixed map.

Consequently each reading has size at least $h^{1-1/n-o(1)}$ and any divisor $m_i$ of it satisfies
$$
m_i\le h^{1/n+o(1)}(\operatorname{rad}m_i)^r .
$$
Indeed the linear part costs at most a constant times $h^{1/n}$, and the part of $G^r$ supported at the chosen primes is bounded by $(\operatorname{rad}m_i)^r(|G|/\operatorname{rad}|G|)^r$. The same estimate holds for the other readings with no linear part. Choose each stage large enough for every fixed-map loss to tend to zero along the diagonal sequence. Thus $hX=h^{2+o(1)}$ and $\prod m_i\le h^{o(1)}(\prod\operatorname{rad}m_i)^r$. The definition now forces $C\ge h^{2/r-o(1)}$, whether or not $\prod m_i$ reaches $hX$. Conversely use the entire values at any two branch readings and one elsewhere to get $C\le h^{2/r+o(1)}$.

These examples place populations of the conjectured logarithmic exponent far outside the small-cost theorem. For four marks even an optimal choice of divisors pays essentially a full height in this accounting.
