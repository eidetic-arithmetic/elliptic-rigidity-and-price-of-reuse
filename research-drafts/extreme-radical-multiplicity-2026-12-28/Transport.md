# Where the missing prime factors go

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Thread guide](README.md) · Original tail theorem

## A conservation law

Take the notation of the guide. Along any sequence with $h\to\infty$ and $q_D\le h^{d-2+o(1)}$, put
$$
\delta_i=1-\frac{\log\operatorname{rad}|L_i|}{\log h}
$$
for each marked form. These losses are in $[0,1]$ up to $o(1)$, and sum to $2+o(1)$. They include both small real values and repeated powers. In fact for **any** fixed squarefree rational binary form $G$ of degree $g$ prime to $F_D$, scaled integrally,
$$
\log\operatorname{rad}|G|=(g+o(1))\log h.
$$
Ignore the finitely many zeros. Apply [OpenAI, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) on the rational projective line to the reduced divisor of $F_D G$, degree bound one and big bundle $\mathcal O(1)$. The proper exception is finite for each tolerance. Its log canonical degree is $d+g-2$. Away from finitely many primes the truncated count is the logarithm of the radical of the product. Subtract the given bound and use $|G|\ll h^g$. The same argument with $G=1$ gives the original sum rule since common primes of different factors divide fixed resultants.

Let $f:\mathbb P^1\to\mathbb P^1$ be a fixed nonconstant rational map over $\mathbb Q$ of degree $n$. For any rational target mark $a$ put $r_a=\sum_{f(P)=a}(e_P-1)$, counted over geometric points with ramification indices $e_P$. At the image,
$$
\boxed{\displaystyle
\delta'_a=\frac{r_a+\sum_{i\in D:\ f(i)=a}\delta_i}{n}+o(1).}
$$
Indeed, use relatively prime homogeneous polynomials of degree $n$ to present the map. On primitive pairs their common divisor divides a fixed nonzero integer by the resultant, and their max norm is comparable to $h^n$ by compactness on the unit square boundary. Taking the squarefree part of the fiber equation leaves degree $n-r_a$. Remove its marked linear factors and apply the preceding statement to what remains. The bounded gcd and fixed bad primes cost $O(1)$ in logarithms. This proves the formula simultaneously on any fixed finite target list.

For a target set $D'$ the sum of the outgoing losses is at most $2+o(1)$ by Riemann–Hurwitz. Equality to first order holds precisely when every branch value is in $D'$ and the total loss on marks sent outside $D'$ is $o(1)$. For the stronger condition $f(D)\subset D'$ with every branch value in $D'$, there is an **exact one-sided comparison** for all points off the relevant fibers:
$$
\frac{q_{D'}(f(P))}{h(f(P))^{|D'|-2}}
\ll_{f,D,D'}\frac{q_D(P)}{h(P)^{d-2}}.
$$
The reduced pullback has degree $n(|D'|-2)+2$ and contains $D$. Bound the extra factors by their ordinary sizes. This last comparison is elementary and keeps a growing gain, even when its logarithm is $o(\log h)$.

## A separation lemma inside one logarithmic interval

Let $P$ be the product of the first $m$ primes. Consider any distinct positive integers supported there with logarithms in an interval of length at most $1/P$. Fix one as anchor. For every fixed $C>0$ at most $O_C(1)$ ratios to the anchor have reduced height $\le P^C$ as $m\to\infty$.

Indeed the quotient of any two such ratios, in lowest terms $s/t>1$, has height $s\le P^{2C}$ and $0<s-t\le s/P$. The rational ABC inequality (the three-mark case above) forces
$$
s^{1-o(1)}\le\operatorname{rad}(st(s-t))\le\operatorname{rad}(st)s/P .
$$
This is uniform because $s\ge P$. So the primes on which the two exponent vectors **agree** have total log weight $o(\log P)$. Use signed exponent vectors relative to the anchor. Each vector has weighted absolute sum at most $2C\log P$. Choose a random prime with probability $\log p/\log P$. Each vector has absolute entry at most $K=\lceil 4C+1\rceil$ with probability at least one half. If there were $N=4(2K+1)$ vectors, the expected number of entries in this alphabet would be at least $N/2$, yet with probability $1-o(1)$ no two agree by a union bound on these fixed $N$ vectors. The expectation is at most $2K+1+o(1)$, a contradiction.

## Balanced cubic

For a primitive positive sum represented by $u=x,v=x-y$, the map $[u:v]\mapsto[u^2(3v-2u):v^3]$ has $Z-X=(v-u)^2(v+2u)$. Its branch values are the three marks and it fixes them. Under the thin-gap inputs from Capacity, the three losses at the output are $2/3+o(1)$ by the conservation law above. A projectivity sends these three marks to any prescribed three of a larger configuration. The one-sided comparison above retains the growing improvement in the ratio of radical to the height power.
