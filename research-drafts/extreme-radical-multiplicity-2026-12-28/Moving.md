# Charge for the map as well as the source

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Guide](README.md) · [Divisor test](Certificates.md) · [Escape from fixed covers](Escape.md)

## A larger class with the exact half exponent

Give each nonconstant rational map $f$ of the projective line a prefix-free binary description of length $l(f)$. For definiteness take a primitive pair of integral homogeneous coefficient lists of the same degree, without a common factor, with the first nonzero coefficient positive. Write the degree in unary with a zero terminator, then each coefficient by a sign bit, the unary length of its absolute binary digits with a zero terminator, and those digits (zero uses one digit). Thus $n=\deg f\le l(f)$, the max coefficient is at most $2^{l(f)}$, and $\sum_f2^{-l(f)}\le1$.

For any rational point $x$ define
$$
M(x)=\min_{x=f(u)}2^{l(f)}C_3(u),
$$
where $u$ avoids $0,1,\infty$ and $C_3$ is the [divisibility cost](Certificates.md#a-half-exponent-theorem-for-actual-sources) for those marks. The minimum exists: projectivities suffice for existence, each fiber is finite and length is bounded on any sublevel set. No extremality is required of the input. No ramification condition is imposed on the map. The price penalizes choosing a special map for each output.

**Theorem.** For every rational configuration $D$ as in the guide and **every** fixed $K>0$, the extreme sources with $M(x)\le\exp(K\sqrt{\log Y})$ have limsup exponent exactly $1/2$, also after identifying equal radicals. Even imposing all of the following restrictions simultaneously on the lower-bound sequence is possible:

- every fixed thin set eventually misses the entire selected population,
- any specified three marks have individual radical exponents tending to $1/3$, or any specified four have exponents tending to $1/2$,
- the direct cost $C_D(x)$ is respectively $h^{2/3+o(1)}$ or $h^{1+o(1)}$.

This separates a fixed list of covers, a changing map of bounded description cost, and an arbitrary extreme point. It is open here whether the third class can always be handled by the second even with slack in the exponent.

## Counting all descriptions together

Let $T=\log Y$ be large and $1\le R\le\exp(\sqrt T\log T)$. We have
$$
\#\{x:q_D(x)\le Y,\ M(x)\le R\}
\le R\exp(O_D(\sqrt{T/\log T})).
$$
Indeed $\log h(x)=O_D(T)$ by the marked-line bound. For any eligible map of length $l$, $\log h(u)=O_D(T+l)$ uniformly. To see this, the $2n$ products of the two forms by the $n$ monomials of degree $n-1$ form a basis over $\mathbb Q$ of the forms of degree $2n-1$, since coprimality excludes a syzygy of that degree. The integral matrix has determinant $\Delta\ne0$. Each cofactor has log absolute size at most $O(n(l+\log(2n)))$ when nonzero by the determinant expansion. On a primitive lift of $u$ the gcd of the two evaluations divides $\Delta$ by applying the adjugate to the two pure powers. Applying it also to the pure power of the larger coordinate gives
$$
|\Delta|h(u)^{2n-1}\le
\exp(O(n(l+\log(2n)))) h(u)^{n-1}|\Delta|h(x).
$$
Cancel and divide the log by $n$. Since $l\le\log_2 R$, the input log height is $O_D(T)$. By the [reciprocal sum](Certificates.md#count-by-reciprocal-cost), each map contributes at most $R2^{-l}\exp(O_D(\sqrt{T/\log T}))$ inputs. Sum by prefix freeness. In particular this bound takes no union loss for the number of possible degrees.

## Setting the height without falling back into a fixed cover

The issue in combining the previous constructions is that the [power adjustment](Certificates.md#matching-lower-exponent-by-rescaling-every-ratio) could send every input into the squares. Use a common prime exponent chosen **after** the input shell, and prepare for each possible residue of that exponent beforehand.

Fix for now a finite thin exclusion on the input line. Its power cosets in [Escape](Escape.md#the-only-covers-left-are-powers) are $c\,\mathbb Q^{\times m}$. Enlarge the list to include $c^j\mathbb Q^{\times m}$ for every invertible residue $j\bmod m$ for each coset. Apply the power-removal construction with parameter $U$ in place of $T$ and $\lambda=1$. We get at least $\exp(c_0\sqrt U/\log U)$ ratios $a/b'>1$ in a shell $J\le a<2J$ with $\log J\le U$, for an absolute $c_0>0$ and all sufficiently large $U$ depending on the fixed list. They avoid the enlarged cosets. They obey
$$
\operatorname{rad}(ab')\mid P,\quad 1-b'/a\le e^{-s}/P,\quad
\log P\sim\sqrt{2U},\quad s=\sqrt U/\log U.
$$

Fix $A>1$ larger than all those exponents $m$. By Bertrand's postulate take a prime $k$ between $\lceil AU/\log J\rceil$ and twice that number (allowing endpoints). Raise the whole shell to this power. The new log heights are between $AU$ and $O(AU)$, the ratios stay distinct, and the relative difference is at most $k e^{-s}/P$. They avoid every original power coset since $k$ is invertible modulo $m$. Both coordinate radicals are still at most $P$. The ABC radical is at most height times $k e^{-s}$, and $\log k=O_A(\log U)$.

Now no fixed rational map with a branch value outside zero and infinity can hit these powered ratios for large $U$: the proof in Escape applies directly since $\log P=o(AU)$ and the three-mark sum rule holds. Images from positive genus remove at most polynomially many points in $U$ for the fixed list and $A$. Group the rest into dyadic shells, losing another polynomial factor. Thus we can arrange the height and escape at once. The direct three-mark certificate at each remaining input costs $O(P)$ by taking both full coordinates, which are comparable in size.

## Transfer and order of choices

For a stage with finitely many forbidden target covers take the degree $n=\ell^2$ map of [the three- or four-mark construction](Certificates.md#two-expensive-families), including the input and output projectivities. Choose $\ell$ larger than the forbidden degrees. Their inverse images are thin by [coprime base change](Escape.md#why-a-forbidden-cover-cannot-reappear). Use that input exclusion in the preceding step. The additional branch value in the four-mark case causes no loss, since all branch values belong to the target set.

With fixed map $f$ and adjusted input shell $H\le h(u)<2H$, we have $h(x)\asymp_f H^n$ and $q_D(x)\ll_{D,f}H^{nb}k e^{-s}$. Use $Y=\lceil H^{nb} e^{-s/2}\rceil$, so all survivors are extreme for large $U$. We have
$$
(nbA-o(1))U\le\log Y\ll_{f,D,A}U,\qquad
\log M(x)\le l(f)\log2+(\sqrt2+o(1))\sqrt U .
$$
Choose $A$ also large enough that $K\sqrt{nbA}>\sqrt2$. It is fixed before sending $U$ to infinity. The full-radical and divisor estimates for the expensive families apply to these inputs because their two coordinate radicals are subpower and they are extreme at the three marks.

At stage $i$ exclude the first $i$ members of a countable list as in Escape, increase $\ell$ to infinity and choose $A$ as above. Only then choose $U$ sufficiently large to absorb the fixed description length, map multiplicity, bounded list constant and stage errors. We can retain at least $\exp((\log Y)^{1/2-1/i})$ distinct radicals at strictly increasing budgets, with all exponent errors from the fixed-map estimates at most $1/i$. This proves the theorem. It also explains why a uniform bound for every cover of a growing degree was unnecessary.
