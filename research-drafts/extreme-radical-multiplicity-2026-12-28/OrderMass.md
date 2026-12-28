# The cost of sending prime weight to one progression

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Projection](Projection.md) · [Mean-distance construction](Logistic.md)

## The order distribution

Let $0<a<b$ be coprime integers, $F_n=b^n-a^n$ and $n,b\to\infty$ at any relative rates. For **every** subset $I$ of the divisors of $n$,
$$
 \boxed{\frac1{n\log b}
 \sum_{\substack{v_p(F_n)=1\\ \mathrm{ord}_p(b/a)\in I}}\log p
 =\frac1n\sum_{d\in I}\varphi(d)+o(1).} \tag{1}
$$
The error is uniform over $I$ and the inputs. Thus even a selection made after seeing the prime factors has the same limiting mass as the corresponding orders in a uniform cyclic group.

Indeed [OpenAI, Theorem A on the marked line](Transport.md#a-conservation-law) applied to $a^n+F_n=b^n$ gives $\log\operatorname{rad}(F_n)=(1+o(1))n\log b$ since $\log\operatorname{rad}(ab)\le2\log b$. Repeated primes therefore have total log weight $o(n\log b)$. Each prime of order $d$ divides the homogeneous cyclotomic factor $\Phi_d(b,a)$ by factoring $b^d-a^d$ and excluding smaller divisors. Its absolute value is at most $(2b)^{\varphi(d)}$ by the complex product formula. Sum first over $I$, then over the complement, and use $\sum_{d\mid n}\varphi(d)=n$. This proves (1) even when $n$ has arbitrarily many prime factors.

## The optimal degree for a prescribed fraction

Write $K_k=\operatorname{lcm}(1,\ldots,k)$. Count only primes whose **order** is divisible by $K_k$, so that $p\equiv1\bmod K_k$. The main term in (1) is zero unless $K_k\mid n$. Otherwise it is
$$
 B_k(n)=\prod_{\ell\le k,\ \ell\ {\rm prime}}
       (1-\ell^{-1-v_\ell(n/K_k)}). \tag{2}
$$
In the $\ell$-primary cyclic group this is the probability that the order contains the required power of $\ell$, and the different primary parts are independent.

For fixed $0<\rho<1$,
$$
 \boxed{\min_{n:\ B_k(n)\ge\rho}\log(n/K_k)=(1+o(1))k^\rho.} \tag{3}
$$
Set $B_k(n)=0$ for nonmultiples. The optimization concerns the exact cyclic mass. Equation (1) transfers it with additive $o(1)$ in the fraction. Primes can accidentally be $1\bmod K_k$ even with smaller order, so (3) does not assert necessity for the congruence alone.

For the lower bound mark the primes dividing $n/K_k$ up to $k$. Replacing their factors by one only increases (2). For a fixed number of marked primes the largest resulting product and the smallest log cost both use the initial primes. If the last such initial prime is $y$, the product over $y<p\le k$ must therefore be at least $\rho$. It follows first that $y\to\infty$ and $\log y\ge(\rho-o(1))\log k$ by Mertens' theorem. Now use its precision form
$$
 \prod_{p\le x}(1-1/p)=\frac{e^{-\gamma}}{\log x}
       (1+O((\log x)^{-4})),
$$
which follows by partial summation from the classical prime number theorem with de la Vallée Poussin error. We get $\log y\ge\rho\log k-o(1)$, hence log cost at least $\sum_{p\le y}\log p\ge(1-o(1))k^\rho$.

For an explicit nondecreasing choice at large $k$, put
$$
 y=k^\rho(1+1/\log k),\qquad l=\lceil 5\log\log k/\log 2\rceil,\qquad
 n(k)=K_k\prod_{p\le y}p\prod_{p\le\sqrt y}p^l . \tag{4}
$$
The product over $y<p\le k$ is $\rho+(1+o(1))/(\log k)^2$. The additional loss through $\sqrt y$ is $O(2^{-l})$ by summing the reciprocal powers. From $\sqrt y$ to $y$ it is $O(y^{-1/2})$. Thus $B_k(n(k))\ge\rho$ eventually. The extra log cost is $(1+o(1))y$, proving (3).

## A two-sided count of distinct products

Use fixed $M,L,\eta$ and any admissible pool sequence $\mathcal P_Y$ from [Projection](Projection.md#what-information-can-be-erased). Choose $1-\eta<\rho<1$. At each sufficiently large budget set
$$
 R=\log Y,\quad k=\lfloor \log R/\log\log R\rfloor,\quad n=n(k),\qquad U=R/n .
$$
In [the three-witness test](Quartic.md#a-single-integer-per-triple), equation (3), take only $r=a^{n/4},s=b^{n/4}$ with $0<a<b$ odd coprime. Here $4\mid n$. Count distinct products
$$
 W=\prod_{\substack{p\notin\mathcal P_Y,\ v_p(b^n-a^n)=1\\ K_k\mid\mathrm{ord}_p(b/a)}}p,
 \qquad \log W\ge(1-\eta)R.
$$
Write $J_\rho(Y)$ for this count. Then
$$
 \log(2+J_\rho(Y))\le(2+o(1))U,\qquad
 \limsup_{Y\to\infty}\frac{\log(2+J_\rho(Y))\log U}{\sqrt U}\ge4\sqrt e. \tag{5}
$$
Moreover **the limsup double-log exponent with denominator $\log\log Y$ is exactly the unrestricted exponent of $G_M$**. The products use a subset of the primes in Projection. The restriction to power parameters matters for the upper bound. Since $\log n\sim k$, this bound on log count saves a factor growing faster than every fixed power of $\log R$ compared with $R$. It still has exponent one.

For the upper estimate $b^n\ge Y/M$ while $\operatorname{rad}(ab(b^n-a^n))\le Y$, so the marked-line inequality gives $n\log b=(1+o(1))R$. Hence $b$ tends to infinity and counting the root pairs costs at most $\exp((2+o(1))U)$. By (1) and (2) the product before deletion has log weight $(\rho+o(1))R$. At most $\exp(R^{o(1)})$ root pairs lose more than $(\rho-1+\eta)R/2$ by [the adaptive pool estimate](Projection.md#deleting-a-pool-after-seeing-the-inputs). Each of the other products uniquely determines the entire pair even among the original quartic witnesses, by [the three-sum gap](Three.md#the-sharp-list-size-and-a-gap). It divides the corresponding product in Projection, and distinct qualifying pairs also give distinct products there.

To check the full exponent, use [the large degree construction](Projection.md#build-a-degree-with-many-prescribed-divisors) with its input budget $Y_0$ and output budget $Y$. It produces $r,s$ which are both $N$th powers. The construction gives $k\le k_*$ and $\log R\sim\log\log Y_0$ in its notation. For every prime through $k$ the extra exponent in (4) is at most $1+l=O(\log\log k)$, less than $h-1$ there for large inputs. Thus $n(k)\mid 4N$, so the required root pair exists. The previous paragraph applies to these roots directly, independently of the larger degree that produced them. The same group and fibre counts in Projection give the claimed equality of exponents, since the discarded population has exponent zero. In particular this restriction can be made at **every fixed** $M$ required by the universal upper-half test.

## Match the growing modulus to the actual budget

For the lower bound in (5), take the [logistic construction](Logistic.md#turning-the-mean-into-distinct-radicals) at input log height $T$, with its $w$ and odd coprime quotients $b/a$. Before powering we have
$$
 \log b\le T,\qquad \operatorname{rad}(ab)(b-a)\le b e^{-w},
 \qquad w\gg T^{1/4}/\sqrt{\log T}.
$$
Select one interval $J\le b<Je^{1/T^2}$ at a factor $O(T^3)$ loss. We still have at least $\exp((4\sqrt e-o(1))\sqrt T/\log T)$ distinct pairs, and $J\to\infty$. This narrow interval allows the degree to change after selection.

Let $c_0=(1-2^{-1/L})/32$ and define $Y_i=\lfloor c_0 J^{n(i)}\rfloor$ for $i$ beyond a fixed starting index on which (4) is nondecreasing and integral. Find the first such $i$ with $k(Y_i)\le i$, using the function $k$ of Projection. It exists by $i=\lceil2\log T/\log\log T\rceil$ since up to that point $\log n(i)=O(\log T/\log\log T)$ and $\log J\le T$. The starting index fails for large $T$. By monotonicity $k(Y_i)\ge k(Y_{i-1})>i-1$, so **$k(Y_i)=i$**. This avoids assuming in advance that the selected shell is near the top of the input range.

Take $Y=Y_i$ and $n=n(i)=T^{o(1)}$. Then $b^n/J^n=1+o(1)$ uniformly. With $r=a^{n/4},s=b^{n/4}$,
$$
 Q(r,s)\le \operatorname{rad}(ab)(b-a)n b^{n-1}
 \le n b^n e^{-w}< Y,\qquad
 H_*\ge(1-2^{-1/L}) b^n/16\ge Y.
$$
Here $H_*$ is the simultaneous height in Quartic (3). Discarding $\exp(R^{o(1)})=\exp(T^{o(1)})$ pairs for the specified pool leaves the same lower coefficient. Since $U=\log J+O(1/n)\le T+O(1)$ and $U\to\infty$, monotonicity of $\sqrt U/\log U$ proves (5).

Equations (3) and (5) answer different questions. The first optimizes the arithmetic progression forced by order. The second counts actual products under the original radical budget. Closing its gap from $U$ to $U^{1/2+o(1)}$ would give the unrestricted half.
