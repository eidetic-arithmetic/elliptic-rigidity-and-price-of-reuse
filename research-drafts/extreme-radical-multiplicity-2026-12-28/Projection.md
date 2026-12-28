# Recovering the full exponent from one sparse progression

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Three witnesses at the sharp budget](Quartic.md) · [Weighted overlap](Overlap.md)

## What information can be erased?

Use fixed $M,L$ from [the quartic test (3)](Quartic.md#a-single-integer-per-triple). Write $T=\log Y$ and $\log_i$ for iterated natural logarithms. For large $Y$ set
$$
 k(Y)=\left\lfloor\frac{\log T}{\log_2 T}\right\rfloor,\qquad
 K(Y)=\operatorname{lcm}(1,\ldots,k(Y)).
$$
Fix $0<\eta<\delta$, with $\delta$ from [the sharp list gap](Three.md#the-sharp-list-size-and-a-gap). There is an absolute $c>0$ such that we can delete **any** pool $\mathcal P_Y$ with
$$
 \sum_{p\in\mathcal P_Y}\log p\le T(\log_3 T)^c.
$$
It may depend on the budget and the entire population. Among the coprime odd pairs $0<r<s$ with
$$
 Q(r,s)=\operatorname{rad}\big(rs(s^4-r^4)\big)\le Y\le M((s+r)/2)^4(1-\tau^{1/L})
$$
where $\tau$ is the largest smaller fraction in [the three sums](Three.md#every-triple-and-a-large-supply), retain only the prime product
$$
 W_Y(r,s)=\prod_{\substack{p\notin\mathcal P_Y,\quad p\equiv1\bmod K(Y)\\ v_p(s^4-r^4)=1}} p .
$$
Let $J(Y)$ count **distinct** such integers with $\log W_Y\ge(1-\eta)T$. Then
$$
 \boxed{\limsup_{Y\to\infty}\frac{\log\log(2+J(Y))}{\log\log Y}
 =\limsup_{Y\to\infty}\frac{\log\log(2+G_M(Y))}{\log\log Y}.} \tag{1}
$$
In fact each counted integer uniquely specifies $r,s$ and all three sums. If two pairs share such a divisor, the lcm of their full radicals is at most $Y^{1+\eta}$, while all six heights are at least $Y/M$. The list gap permits only three distinct sums, and their largest and smallest heights recover the pair.

For example we may erase all the progression primes through
$$
 \varphi(K(Y))\,T(\log_3 T)^{c/2}
$$
by Brun–Titchmarsh, since the logarithm of this cutoff and the logarithm after division by $K(Y)$ are both asymptotic to $\log T$. The modulus grows faster than any fixed power of $\log T$. This strengthens the earlier progression count by retaining the three simultaneous budget inequalities and identifying the witnesses uniquely. The number of different products remains to be bounded.

## Build a degree with many prescribed divisors

Start at input budget $Y$ as above. We will land at common budgets $Z$ with $Y\le Z$ and $\log Z\le T^{1+o(1)}$. Put
$$
 k_*=\lceil 2\log T/\log_2 T\rceil,\quad
 D=\operatorname{lcm}(1,\ldots,k_*),\quad
 h=\lceil\sqrt{\log_2 T}\rceil,\quad N=D^h.
$$
Then $N=T^{o(1)}$ by the prime number theorem and $K(Z)\mid D$ throughout this range. We will arrange $r=a^N,s=b^N$ with $0<a<b$ odd coprime and $b\to\infty$ uniformly.

First check the output prime mass for **any** such pair with the required budget. Write $W^0_Z$ for the product before erasing the pool. Then
$$
 \log W^0_Z=(1+o(1))\log Z.
$$
Indeed the largest height is $b^{4N}\ge Z/M$ and the radical is at most $Z$. By [OpenAI, Theorem A on the three-mark line](Transport.md#a-conservation-law), both log height and log radical are $(1+o(1))\log Z$. Removing the primes of $ab$ costs at most $2\log b=o(\log Z)$. The remaining product is the radical of $F=b^{4N}-a^{4N}$, so $\log(F/\operatorname{rad}F)=o(\log Z)$, which bounds the loss from deleting repeated primes.

For $p\mid F$ the order of $b/a$ divides $4N$ modulo $p$. If it is not divisible by $D$, for some prime $\ell\mid D$ it divides $4N/\ell^h$. Indeed $v_\ell(4N)-v_\ell(D)+1\ge h$. Such a prime $p$ divides $b^{4N/\ell^h}-a^{4N/\ell^h}$. All failures together cost at most
$$
 4N\log b\sum_{\ell\mid D,\ \ell\ {\rm prime}}\ell^{-h}=o(\log Z).
$$
The remaining orders are multiples of $K(Z)$, proving the assertion.

## How to pay for the degree

Choose a fixed power of two $j>L$. For $t=A/C\le N^{-2}$, first suppose $2j\operatorname{rad}(j+1)\mid A$ and every prime through $k_*$ divides $A$. Use [the negative slope](Quartic.md#a-negative-slope-earns-a-linear-saving) with this $j$ and take $a=V-U,\ b=V$. In its notation $q_0/b\le q/(C+A/j)$ and $u=U/V=O_j(t^j)$. Every prime of $4N$ divides $U$ since $j$ is a power of two and $A/j$ is even. Thus
$$
 4N\mid\frac{b^{4N}-a^{4N}}{b-a}
$$
by lifting the exponent, including the even-exponent formula at two. Every prime of $4N$ is already in $q_0$. The quotient divided by $4N$ is at most $b^{4N-1}$ by the geometric sum. Consequently $Q(r,s)/s^4\le q_0/b$.

Put $v=1-(1-u)^N=O(Nt^j)$. Then $H_*=Ms^4(1-v/2)^4(1-\tau^{1/L})$ and $\tau=1-(1-u)^{4N}$. Since $(Nt^j)^{1/L}=o(t)$ uniformly on this interval, we retain
$$
 Q/H_*\le(Y/H_M)(1-t/(2j)).
$$
For the [common-budget boxes](Quartic.md#keep-one-common-budget), $\log H_* - 4N(j+1)\log H_M$ is Lipschitz in $t$ with constant $O_{M,L}(N)$. Indeed $\tau\asymp Nt^j$, $\tau'=O(Nt^{j-1})$, so $(\tau^{1/L})'=O(N^{1/L}t^{j/L-1})$, and the remaining log factors have derivatives $O(N)$. Use boxes of side a sufficiently small constant times the dyadic scale divided by $N$. This costs $O_{M,L}(N^2 T)$ budgets with $\log Z=O_{M,L}(NT)$. Taking the floor of the minimum still works. The lower bound $Z\ge Y$ follows from $b=(C-A)^{j+1}$. Positive roots and the fixed rational function $u(t)$ give bounded fibres.

For all other inputs first obtain an intermediate sum with $q_0/C_0\le\xi/N$, where $0<\xi<(1-2^{-1/L})/256$ is fixed. Use [the unit step](Cusp.md#buying-a-strict-margin) with the saving threshold increased by $O_\xi(N)$ as a multiplicative factor.

* If $t>N^{-2}$, the two odd entries leave an entry of size at least $C/N^2$.
* If a prime through $k_*$ misses $A$, use $A$ and a second unit there, leaving an entry at least $C/2$.
* Otherwise failure of the fixed divisibility condition gives a prime of bounded exact valuation. Use [the exact-power step](Cusp.md#converting-an-exact-power-into-a-unit) before the enlarged unit step. Here $p^{v_p(A)+1}$ is bounded in terms of $j$ alone and $t$ tends to zero, as required there.

In every case the unit exponent, number of maps and degrees are $N^{O_{M,L}(1)}$, by the displayed exponent bound in Cusp. The only maps before powering come from a fixed finite list. Thus $\log C_0\ll N^{O_{M,L}(1)}T$ and $C_0\gg C^2$, since the larger of the powered terms is at least half the preceding height. Take the two odd entries $a<b$ of this intermediate sum. Then $C_0\le2b$ and $b-a$ or $b+a$ is the third entry. Dividing $b^{4N}-a^{4N}$ by that entry gives at most $4N b^{4N-1}$ in either case. Hence
$$
 Q(r,s)\le 8\xi b^{4N},\qquad H_*\ge(1-2^{-1/L})b^{4N}/16.
$$
Dyadic grouping of $H_*$ suffices. There are $T^{1+o(1)}$ groups or fewer and $\log Z\le T^{1+o(1)}$. The degree bound controls the input fibres since $a,b$ specify at most two intermediate sums. All budgets use the same $N$ in this construction from $Y$.

## Deleting a pool after seeing the inputs

Fix one resulting budget $Z$, write $R=\log Z$, and use only the largest height $s^4$ of each triple. It lies between $Z/M$ and $Z^2$ for large $Z$. Split it into $O_M(R)$ dyadic shells. Apply [the weighted overlap theorem](Overlap.md#a-direct-count-with-arbitrary-prime-weights) in each shell to the full radicals, with fixed slack $M$ and the indicator of the chosen pool. The shell log height is comparable with $R$. Choose $c$ strictly below the exponent in that theorem. Then $R(\log_3 R)^c$ fits its pool bound with any fixed positive fraction for large $R$. At most $\exp(R^{o(1)})$ witnesses in total lose at least $\eta R/2$. Every other output contributes to $J(Z)$ by the mass estimate. No two different pairs can give the same surviving product.

Summing groups and allowing for fibres gives
$$
 G_M(Y)\le\exp(T^{o(1)})+T^{O_{M,L}(1)}
 \max_{Y\le Z,\ \log Z\le T^{1+o(1)}} J(Z).
$$
The reverse comparison at each budget is $3J(Y)\le G_M(Y)$. The additive term has double-log exponent zero, while the [lower construction](Capacity.md#consequences-for-actual-populations) gives at least one half for $G_M$. This proves (1). The unprojected budget test on $Q$ is essential throughout.
