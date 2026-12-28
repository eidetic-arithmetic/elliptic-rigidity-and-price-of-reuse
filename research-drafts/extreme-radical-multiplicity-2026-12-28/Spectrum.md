# The exact cost of a dense set of agreements

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Divisor records](Records.md) · [Earlier spectral bound](Adaptive.md#dense-sets-of-cheap-pairs)

## The optimal two-set bound

Write each integer $m\le e^R$ as a vector of prime depths. Label each positive depth at $p$ in one of $c_p$ ways. Zero has one symbol. Suppose $c_p$ are bounded positive integers constant on each reduced class of a fixed modulus apart from finitely many primes. Let $\bar c$ be the mean over those classes. On this entire finite universe $V$ put
$$
 w(x)=\log m(x),\quad d(x,y)=\sum_{p:x_p\ne y_p}\log p,\quad K_{xy}=e^{-d(x,y)}.
$$
Changing depth or label or both incurs one charge. With $A=\bar c\pi^2/6$,
$$
 \log\|K\|_{2\to2}=
 \log\max_{B,C,u}
 \frac{e^{-u}\#\{(x,y)\in B\times C:d(x,y)\le u\}}{\sqrt{|B||C|}}
 +O(\log R)
 =(4\sqrt A+o(1))\frac{\sqrt R}{\log R}. \tag{1}
$$
Use nonempty subsets and $u\ge0$. The same asymptotic holds if positive depths start at two or finitely many primes have bounded depth-dependent label counts. For ordinary integers the constant is $4\pi/\sqrt6$. Sharpness concerns the full universe.

## Prime calculation

Allow all products over primes through $e^R$ with individual depths at most $\lceil R^2\rceil$. Call the enlarged matrix $K_0$. Multiply rows and columns by $e^{-\sigma w/2}$ and denote the resulting norm by $Z(\sigma)$. For $z\asymp\sqrt R$, $\sigma=1/(z\log z)$, we have
$$
 \log Z(\sigma)=(A+o(1))z/\log z. \tag{2}
$$
Indeed the matrix factors over primes. With $t=\sigma\log p$ the local matrix is $(1-1/p)\operatorname{diag}(v_i^2)+vv^\top/p$, $v_i=e^{-tj/2}$ for each symbol of depth $j$. Solving the eigenvector equation against $v$ gives its top eigenvalue $L>1$ by
$$
 1=\frac1{1+p(L-1)}+\frac{c_p}p\sum_{j=1}^{\lceil R^2\rceil}\frac1{Le^{tj}-1+1/p}.
$$
For $p/z\to x\in(0,\infty)$ and $c_p=c$ the right side at fixed $L>1$ tends to
$$
 \frac c{x}\int_0^\infty\frac{du}{Le^u-1}=-\frac c{x}\log(1-1/L)
$$
since $pt\to x$ and $R^2t\to\infty$. Monotonicity gives $\log L\to-\log(1-e^{-x/c})$, uniformly on compact scaled intervals by subsequences. Omitting depth one gives the same limit.

The rank-one formula gives $L\le1+c_p/(pt)$, using maximum label counts at exceptional primes. Through $\sqrt z$ this costs $O(\sqrt z\log z)$ in log norm. From there to $\epsilon z$ sum $\log(1+O(z/p))$ dyadically for a cost $O(\epsilon(1+|\log\epsilon|)z/\log z)$ for fixed small $\epsilon$. For $p>Bz$, $B>1$, either $L-1\le1/p$ or the blank term is below half. In the latter case bound the decreasing sum by the integral above divided by $t$, obtaining
$$
 L-1\le(\exp(pt/(2c_p))-1)^{-1}.
$$
The first case costs $O(\log R)$ by the prime harmonic sum, the second $O(e^{-bB}z/\log z)$ by dyadic summation for some $b>0$. Apply the prime number theorem in fixed progressions on the compact range and pass to both limits. The integral of $-\log(1-e^{-x/c})$ from zero to infinity is $c\sum_{k\ge1}k^{-2}$ by positive expansion. This proves (2).

## Hard cutoff and actual sets

Undoing the tilt on $V$ costs at most $e^{\sigma R}$. Taking $z=\sqrt{R/A}$ gives the upper constant. For the reverse take $0<\epsilon<1/3$, $z=\sqrt{(1-\epsilon)R/A}$ and a positive unit top eigenvector $f$ of the tilted matrix on the large box. Give a pair probability
$$
 f_x f_y (K_0)_{xy}e^{-\sigma(w(x)+w(y))/2}/Z(\sigma).
$$
Both weights concentrate at $Az^2$. Indeed Cauchy–Schwarz for the positive semidefinite form $K_0$ gives for $|h|<1/2$
$$
 \mathbb E e^{h\sigma w(x)/2}\le \sqrt{Z((1-h)\sigma)/Z(\sigma)}.
$$
Use vectors $f_x e^{-(1-h)\sigma w(x)/2}$ and $f_x e^{-\sigma w(x)/2}$. By (2) the log bound is $(Az/(2\log z))(h/(1-h)+o(1))$ for fixed $h$, since the new scale is asymptotic to $z/(1-h)$. Exponential Markov with small fixed positive and negative $h$ places both weights in $[(1-2\epsilon)R,R]$ with probability tending to one. Restrict $f$ to that interval. Its norm is at most one and its untilted quadratic form is at least
$$
 (1-o(1))e^{\sigma(1-2\epsilon)R}Z(\sigma).
$$
Let $\epsilon$ decrease to zero.

Finally the maximum in (1) is bounded by the norm. Conversely discard entries below $e^{-2R}$ of a positive unit top eigenvector on $V$. Since $|V|\le e^{(1+o(1))R}$ by $\omega(m)=O(R/\log R)$, this loses a vanishing fraction of the quadratic form by the norm inequality. Split remaining entries into $O(R)$ dyadic classes. Some pair of classes contributes $\gg\|K\|/R^2$. Each entry in a class $B$ is at most $2/\sqrt{|B|}$. Split $0\le d\le2R$ into unit intervals and take the best contribution using its upper endpoint as $u$. This costs a further factor $O(R)$ and proves (1).

## A free last prime for quartics and sparse products

Use $a,b,n,F,X,H,M$ of [Records](Records.md#an-unweighted-upper-half), in particular $Q\le M b^n$. For each point take repeated primes in any order, keeping their full powers through the first time the product reaches $bX$, or all if it never does. Keep depth and projective residue. The order can differ arbitrarily between points. Put $R=2H$. For two nonempty populations $B,C$ with these choices let $\delta$ be the fraction of cross pairs at distance at most $u$. Then for fixed $n$
$$
 \log(\delta\sqrt{|B||C|})\le u+
 (4\pi\sqrt{(2+\tau(n))/6}+o(1))\sqrt R/\log R. \tag{3}
$$
For quartics this gives $4\pi\sqrt{5/3}$ in units $\sqrt H/\log H$. For the sparse progression $n=H^{o(1)}$ the error after $u$ is $H^{1/2+o(1)}$. Thus a fraction as small as $\exp(-H^{1/2+o(1)})$ of pairs at half-scale distance suffices for the upper half in a single population. The pairs may be selected after inspection.

The product before the last prime is at most $e^R$. Its labelled matrix satisfies (1) as an upper bound, since away from $2n$ the number of labels is $2+\gcd(n,p-1)$, of mean $2+\tau(n)$ by expanding over divisors and counting reduced classes. For growing $n$ use $2+2n$ labels throughout and $\sigma=H^{-1/2}$. The rank-one bound gives total log norm at most
$$
 \sigma R+(2+2n)\sigma^{-1}\sum_p 1/(p\log p)=H^{1/2+o(1)}.
$$

Here is why even a last prime power of enormous size is harmless. Color each prime independently red with probability $1/(2+2R)$ and blue otherwise. Retain records whose last prime is red and whose preceding primes are blue, retaining empty records always. There are at most $R/\log 2$ preceding primes, so every record survives with probability $\gg1/R$. Some $O(R^2)$ colorings cover all records in the population by the union bound over at most $e^{2H}$ points. Assign each record to one successful coloring.

Within a class the matrix is a restriction of the tensor product of the blue matrix with a red matrix for a single prime power or blank. The red norm is polynomial in $H$. Indeed its same-prime diagonal blocks have polynomial size by the depth and label bounds in Records. Off those blocks the entries are $v_i v_j$ with $v_i=1/p$ for prime $p$ and $1$ for blank. Thus $\|v\|^2$ is polynomial by $\sum_p p^{-2}<\infty$. Repetition of complete records costs only a polynomial factor by the [triangle bound](Records.md#proof-by-a-sum-over-the-decision-tree) over $O(H^2)$ boxes, since the product is at least $bX/(2M)$.

Across classes the full matrix is positive semidefinite by its local factors, even with duplicate rows and columns. Its norm is at most the sum of the diagonal block norms by Cauchy–Schwarz on the Gram vectors grouped by class. This avoids charging a prime twice if it ends one record and lies inside another. The polynomial factors add only $O_M(\log H)$ to the log bound. Testing on the two indicator vectors proves (3), using separate copies if the two choices differ.

This also bounds the corresponding distinct products by choosing one witness per product. The unresolved arithmetic step is to force enough close pairs or find a different count for families with few such pairs. The radical inequality alone in this argument only guarantees sufficient product for the triangle estimate.

## Uniform sparse progression estimate

For $n=H^{o(1)}$ we can replace the error after $u$ in (3) by
$$
 (4\pi/\sqrt3+o(1))\frac{\sqrt{(2+\tau(n))R}}{\log R}. \tag{4}
$$
This uses the average number of labels, even when the modulus grows faster than every power of $\log H$. It loses a factor $\sqrt2$ compared with the fixed-modulus formula. When $n\le(\log H)^D$ for fixed $D$, the fixed-modulus coefficient in (3) itself works uniformly by Siegel–Walfisz.

Indeed put $A=(2+\tau(n))\pi^2/6$, $z=\sqrt{R/(2A)}$ and use the previous tilt. Primes through $P=R^{1/3}$ cost $O(P\log R)$ by the crude rank-one bound. For each reduced residue $a\bmod n$ put $c=2+\gcd(n,a-1)$. Above $P$ set $x=p/(cz)$. This scaling is important because even a very rare class with many labels can contribute at its own scale.

On $\epsilon\le x\le B$ the eigenvalue limit is now $\log L=-\log(1-e^{-x})+o(1)$ uniformly in the classes. Indeed $pt/c=x\log p/\log z=x(1+o(1))$, $t=o(1)$ and $R^2t\to\infty$ uniformly. On any fixed subinterval $[s,t']$ therein Brun–Titchmarsh bounds the number of primes by
$$
 (2+o(1))(t'-s)cz/(\varphi(n)\log z),
$$
since $\log((t'-s)cz/n)\sim\log z$. Integrate by upper sums. On $P<p<\epsilon cz$ use $\log(1+O(1/x))$ and dyadic intervals ending at $\epsilon cz$, down to the first interval crossing $P$. Their lengths have log comparable to $\log z$ even after division by $n$. This costs $O(\epsilon(1+|\log\epsilon|)cz/(\varphi(n)\log z))$. Above $Bcz$ use the same exponential tail as before with $pt/c\ge x$, summing dyadically in that progression. The $1/p$ alternative still costs just $O(\log R)$ over all classes together. Summing the bounds uses $\sum_a c=\varphi(n)(2+\tau(n))$ over reduced classes. Thus $\log Z\le(2+o(1))Az/\log z$. Adding $\sigma R$ proves (4). With Siegel–Walfisz the compact interval factor is one, so take $z=\sqrt{R/A}$ instead.

In [OrderMass (5)](OrderMass.md#a-two-sided-count-of-distinct-products) one can take $H=(1+o(1))U$ uniformly. Thus for any choice of one witness per surviving product, with $N$ products and two independent uniform witnesses,
$$
 \Pr(d\le u)\le N^{-1}\exp\left(u+(4\pi\sqrt{2/3}+o(1))
 \frac{\sqrt{(2+\tau(n))U}}{\log U}\right).
$$
In particular a violation by a fixed exponent forces almost every pair to disagree on primes of product at least $N^{1-o(1)}$ along that sequence. This is a necessary separation result. It gives no converse from the order distribution.
