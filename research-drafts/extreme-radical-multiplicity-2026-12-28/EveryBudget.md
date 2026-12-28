# Distinct quartic radicals at every large budget

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [The three heights](Quartic.md#a-single-integer-per-triple) · [Larger peaks](RandomSupports.md)

## A uniform law with moving prime lists

Put $T=\log Y$ and $L(T)=(\log T)^2/\log\log T$. Among odd coprime $0<r<s$ count **distinct** integers
$$
 Q=\operatorname{rad}(rs(s^4-r^4))\le Y\le ((s+r)/2)^4,\qquad
 \operatorname{rad}(rs)\le T .
$$
The log count is $(1+o(1))L(T)$ as $Y\to\infty$, **without taking a subsequence**. The same holds for distinct radicals of positive primitive sums $r+(s-r)=s$ with $q\le Y\le s$ and $\operatorname{rad}(rs)\le T$. For any fixed rational configuration $D$ the unrestricted log count of distinct radicals is at least $(1-o(1))L(T)$ at every sufficiently large budget.

This gives more than any fixed power of $\log Y$ even between peaks. It is smaller than the known half-scale lower bound along a sequence. The input pair rather than the transformed output carries the prime-list condition in the general construction.

## Fix the large term first

Let $X$ be a desired large size and $U=\log X$. Use the product $P$ of the longest initial segment of odd primes with $P\le U/(\log U)^3$. By the prime number theorem the number of primes is $(1+o(1))\log U/\log\log U$, and the last is $O(\log U)$. Fix
$$
 s=3^{\lceil \log X/\log 3\rceil},\qquad X\le s<3X.
$$
Take the smallest $2^j\ge P\log U$. Build $r$ from every prime of $P$ except three. At each prime other than five and seven choose an exponent independently from zero to $\lfloor U/(\log U)^3\rfloor$. Their log contribution is $o(U)$.

Now choose exponents zero or one at seven and in $[0,2^{j-2})$ at five to make $r\equiv s\bmod 2^j$. Indeed seven switches the two odd classes modulo four and five generates the subgroup congruent to one modulo four, by $v_2(5^{2^i}-1)=i+2$ for $i\ge0$. These corrections cost $O(2^j)=o(U)$ in log height. Thus $r\le X^{o(1)}$, $(r,s)=1$, and all choices are distinct. Their log count is $(1+o(1))L(U)$.

The large power of two now pays for the entire moving prime list. For $n=1,4$,
$$
 \operatorname{rad}(rs(s^n-r^n))\le 2P(s^n-r^n)/2^j\le 2s^n/\log U .
$$
Take $X=2Y^{1/4}$ for quartics and $X=Y$ for ordinary sums. Both tests hold for all sufficiently large $Y$, including the smallest quartic height. The [sharp list theorem](Three.md#the-sharp-list-size-and-a-gap) gives uniqueness in the quartic case by [recovery from the three heights](Three.md#every-triple-and-a-large-supply), and at most three sorted sums per radical in the ordinary case. For $D$ use the fixed projectivity of [Logistic](Logistic.md#turning-the-mean-into-distinct-radicals), $X=c_D Y^{1/(|D|-2)}$ for sufficiently large fixed $c_D$, and $n=1$. The image height is comparable to $s$ and the image radical is $O_D(s^{|D|-2}/\log U)$. Apply the [bounded list theorem](../../ops/repo-map-2026-12/research-opportunities/Extreme-Height.md#how-many-different-radicals-survive).

## Matching upper bound throughout the support range stated

In both restricted counts $\log s=O(T)$ by the [marked-line bound](Transport.md#a-conservation-law) applied to the primitive sum $r^n+(s^n-r^n)=s^n$. There are at most $T$ possible squarefree products $\operatorname{rad}(rs)$, each with at most $(1+o(1))\log T/\log\log T$ primes by the primorial bound. Each prime has $O(T)$ possible signed exponents in $s/r$, which determines the reduced pair. This gives the matching upper bound even allowing a separate list for each hit.

## Correcting a modulus larger than the height in logarithmic units

There is an absolute $\delta>0$ such that for **each** fixed $0<\alpha\le1+\delta$, replacing $T$ in the prime-list constraint by $T^\alpha$ gives log count
$$
 (\alpha+o(1))L(T)
$$
at every large budget, in both restricted tests. In particular one may impose the input-list bound at the full coefficient $1+\delta$ for the unrestricted lower bound, also after mapping to $D$. The key is that two adjustment exponents can both be substantially smaller than the modulus. A single exponent would have to range over a full period to correct all residues.

Use [Kunrui Yu, *P-adic logarithmic forms and group varieties III*](https://doi.org/10.1515/FORUM.2007.009), the bound for a product of fixed algebraic numbers to integer powers minus one, over the rationals at two. Since $5,13$ are multiplicatively independent units there, for some absolute $C\ge4$ and every nonzero integer pair
$$
 v_2(5^i13^l-1)\le C\log_2(2+\max(|i|,|l|)).
$$
Here $\log_2$ denotes logarithm to base two. The lattice of pairs with $5^i13^l\equiv1\bmod M$, $M=2^j$, $j\ge3$, has determinant $M/4$ since five alone generates the group of units equal to one modulo four. Its shortest nonzero length is $\gg M^{1/C}$. By Minkowski's second theorem two independent vectors therefore have lengths $O(M^{1-1/C})$. Each translate has an integer point with both coordinates between zero and $O(M^{1-1/C})$. Indeed round the coordinates of a target in the real basis of these vectors, starting from any representative of the translate. This comes within the sum of the two lengths, so take the target to have both coordinates equal to that sum. A basis of the whole lattice is unnecessary.

Choose $\delta=1/(2C)$, $P$ the longest odd primorial through the bound $U^\alpha/(\log U)^3$, and $M$ the same next power of two above $P\log U$ as before. Reserve thirteen as well as five and seven. After choosing the exponent at seven the desired residue belongs to the generated subgroup, so use the translate estimate for five and thirteen. Their log cost is $O(M^{1-1/C})=o(U)$, while the free choices now give $(\alpha+o(1))L(U)$ in log count. All radical and budget inequalities are unchanged, including $P\le T^\alpha$ eventually. The primorial upper bound with $T^\alpha$ in place of $T$ gives the same coefficient. This argument makes no claim of uniformity for $\alpha$ growing with $T$.
