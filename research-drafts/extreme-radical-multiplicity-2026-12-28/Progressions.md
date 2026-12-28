# Counting an occupied prime layer in one arithmetic progression

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Weighted count](Overlap.md) · [Growing substitutions](Growing.md)

## The count

Take $T=\log H$ and **all** positive primitive sums $A+B=C$, $A\le B$, $H\le C<2H$. For a prime $m$ put
$$
 F_m=\frac{C^m-A^m}{C-A},\qquad
 S_m=\prod_{p\ne m,\ v_p(F_m)=1}p .
$$
Each prime in $S_m$ is $1\pmod m$. Write $U=mT$. The following statements hold.

* For **any** $m=m(H)\to\infty$, uniformly on all inputs, $\log S_m=(1+o(1))U$. Each support has boundedly many witnesses, with an absolute bound even for arbitrarily fast growth of $m$.
* Fix $\alpha>0$. For a sufficiently small absolute $c>0$ put $j=\lfloor(\log\log\log T)^c\rfloor$. For $j\le m\le T^b$ with any fixed $b>0$, at most $\exp(T^{o(1)})$ inputs satisfy
$$
 \sum_{p\mid S_m,\ p\le \alpha^2 m^2 T j/256}\log p\ge\alpha U. \tag{1}
$$
The bound holds **even after taking the union** over these degrees. The small primes can be replaced by any preselected pool for each degree of total log weight at most $\alpha^2 Uj/16$. The pools can be chosen after seeing the data. A dictionary of $\exp(T^{1/2+o(1)})$ choices costs at most the half exponent.
* In particular, outside $\exp(T^{o(1)})$ inputs, **simultaneously** at every such prime degree, the primes
$$
 p\equiv1\pmod m,\qquad p>m^2T\sqrt j/256,\qquad v_p(F_m)=1
$$
carry $(1-o(1))mT$ log mass. Use $\alpha=j^{-1/4}$ in the proof. The mass claim also applies to every population exceeding the half scale after deleting a vanishing fraction.

## Why a single support suffices

Use the sum $A^m+(C^m-A^m)=C^m$. Its radical $q_m$ satisfies
$$
 q_m\le q F_m\le 2 C^{m+2},\qquad q=\operatorname{rad}(ABC).
$$
This is where growth helps. Even the trivial $q\le C^3$ costs only two units of input log height on the output scale. By [OpenAI, Theorem A on the marked line](Transport.md#a-conservation-law), $\log q_m\ge(1-o(1))m\log C$. Thus $\log\operatorname{rad}F_m\ge(1-o(1))U$, and $F_m\le2 C^{m-1}$ bounds the log weight of its repeated primes by $o(U)$. Removing $m$ costs at most $\log m$. A prime of $F_m$ other than $m$ misses $ABC$, since at a prime of $C-A$ the quotient is congruent to $mA^{m-1}$. Hence $A/C$ has order exactly $m$ at this prime. This proves the mass and progression assertions. All these primes in $S_m$ occur to order one in the output, so are part of the [cube support](Sharp.md#the-restricted-counting-problem).

For two distinct inputs the output ratios $(A/C)^m$ are distinct. Apply the [two-coordinate inequality](Separation.md#a-bounded-number-of-neighbours) at fixed tolerance $1/10$ to the outputs. Outside a fixed proper locus the log gcd of the two output radicals is at most
$$
 (m/10+2)(\log C+\log C')+O(1)<U/2
$$
for sufficiently large $H,m$. The bound uses only comparable **log** heights. No partition into $m$ output shells is necessary. A common $S_m$ would violate it. The fixed exceptional polynomial has bounded fibres except for finitely many first coordinates of bounded height. This proves the uniform multiplicity claim. The same proof applies to the support restricted to primes carrying more than $U/2$ log mass.

## A simultaneous estimate at growing precision

Apply the [quantitative square argument](Overlap.md#the-overlap-threshold-can-shrink) directly at tolerance $1/j$ on the outputs. With the same $c$ there are at most $D=\exp(T^{o(1)})$ color classes and within each,
$$
 \log\gcd(q_m,q'_m)
 \le (m/j+2)(\log C+\log C')+e_j+O(1)\le 8U/j .
$$
Here $m\ge j$ and $e_j=T^{o(1)}$. Removing the exceptional first coordinates costs at most the degree bound since the map is injective. Each $S_m$ has log weight at most $2U$. In a color with $N$ qualifying witnesses, sum the support indicators against the pool indicator using prime mass $\log p$. As in [the weighted calculation](Overlap.md#summing-the-supports-directly),
$$
 N^2\alpha^2 U^2\le (\alpha^2 Uj/16)(2NU+8N^2U/j).
$$
Thus $N\le j/4$ when positive. The conclusion is uniform in $\alpha$.

For $x=\alpha^2 m^2T j/256$ the Brun–Titchmarsh inequality gives
$$
 \sum_{p\le x,\ p\equiv1\bmod m}\log p
 \le \frac{2x\log x}{(m-1)\log(x/m)}\le 8x/m
$$
since $x\ge m^2$ eventually, also for $\alpha=j^{-1/4}$. This fits the pool allowance. Sum over at most $T^b$ degrees. This proves (1) and its simultaneous version.

## What the half bound still needs

For the [sharp tests](Shears.md#why-the-shears-suffice), group by input height and choose one growing prime degree per shell. Keep the inputs under the original budget. Projection to the large-prime part in the third assertion has bounded fibres on the surviving set. Thus it suffices to count the distinct projected supports there, with only $\exp(T^{o(1)})$ discarded sources per shell. In contrast to [three-support recovery](Growing.md#recovering-the-input-from-three-occupied-supports), this is a bounded list from a **single** growing layer. It does not reconstruct an input uniquely.

There is a precise failure of a relaxation. If we drop the original budget, the projected supports satisfying the same mass, simplicity and progression conditions number $\asymp H^2$, by the elementary coprime lattice count in the input triangle and the bounded fibres. Even imposing $q_m\le 2 C^{m+2}$ on the new triple keeps them all. Thus these strong restrictions alone cannot give the half exponent. The correlation with the original radical is indispensable.
