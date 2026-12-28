# The same leading constant in two counts

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Guide](README.md) · [Direct cost](Certificates.md) · [Original independent model](../../research/relational-possibility/Arithmetic-Geometry-of-Independently-Dilated-Polytopes/Arithmetic-Renormalization/foundations/platonic-epistemic-foundations/rescue-through-turn-50/companions/hc250-five-mark-audit/Averaged-Lattice-Errors.md)

## Statement

Fix $d\ge3$ distinct rational marks as in the guide. Write $T=\log H$, $b=d-2$ and $S_T=\sqrt{T/\log T}$. Compare

* the independent model's mass $I_*(H)$ of all heights at least $H$ at radical budget $H^b$,
* the actual reciprocal cost $W_*(H)=\sum_{H\le h<2H}1/C(v)$ over primitive sources up to sign off the marks, **without a radical restriction**.

Then
$$
\boxed{\log I_*(H)\sim\log W_*(H)\sim4\sqrt d\, S_T.}
$$
This is logarithmic equivalence. Neither a ratio asymptotic nor a comparison of the two unweighted tails follows. For the five marks the coefficient is $4\sqrt5$ in height units, or $4\sqrt{5/3}$ in units $\sqrt{\log Y/\log\log Y}$ at $Y=H^3$.

For the model use independent Haar vectors conditioned on primitivity at each prime. Write $K=\prod_p p^{(v_p(F_D)-1)_+}$ on these vectors, almost surely finite by summability of the repeat probabilities. Integrate $\Pr(0<|F_D(u)|\le H^bK)$ over real vectors of sup norm at least $H$ and multiply by $\prod_p(1-p^{-2})/2$.

## A supply of balanced records

A record assigns each selected prime to one mark $i$ with positive exponent $e$, contributing $p^e$ to $m_i$. Write $m=\prod m_i$. Put
$$
Z(s)=\prod_p\left(1+\frac{d}{p(p^s-1)}\right),\qquad L=\log(1/s).
$$
This sums $m^{-s}/\operatorname{rad}m$ with all assignments. As $s\downarrow0$,
$$
\log Z(s)\sim d/(sL).
$$
Indeed, for $p\ge 1/s$ use $p^s-1\ge s\log p$ and $\sum_{p\ge x}1/(p\log p)\sim1/\log x$ by the prime number theorem. Below $1/(sL^2)$ even $O_d(L)$ per prime gives $o(1/(sL))$. Between these two cutoffs the linear majorant costs $O_d(\log L/(sL^2))$ by partial summation. For the matching lower bound restrict to
$$
s^{-1-\eta}<p\le s^{-A},\qquad A>1+\eta,\quad \eta>0
$$
with fixed parameters. Here $p^s-1\sim s\log p$ uniformly, and each local excess tends uniformly to zero. The restricted log product is asymptotic to $d c/(sL)$ where $c=1/(1+\eta)-1/A$. Let $c$ approach one.

For the lower bounds fix $0<\delta<1/4$ and take
$$
s=\sqrt{\frac{dc}{(1-\delta)T\log T}} .
$$
On the restricted primes give records probability proportional to $m^{-s}/\operatorname{rad}m$. Choices are independent. Each prime is selected with probability asymptotic uniformly to $d/(sp\log p)$, then colored uniformly and assigned a geometric exponent on the positive integers with ratio $p^{-s}$. Conditional on selection the mean of $e\log p$ is $(1+o(1))/s$ and its second moment is $O(1/s^2)$. Hence
$$
\mathbb E\log m_i\sim c/(s^2 L)\sim 2(1-\delta)T/d,\qquad
\operatorname{Var}(\log m_i)\ll_d 1/(s^3 L)=o(T^2).
$$
The expected number of primes is $O_{d,\eta,A}(S_T)$. By Chebyshev and Markov, with probability bounded below all log sizes equal their stated main terms up to $o(T)$, and the number of selected primes is $O_{d,\eta,A}(S_T)$ with a sufficiently large constant. One may take deviations from the means of size $T$ times the fourth root of the maximum normalized variance. Call these records balanced. They have $\log\operatorname{rad}m=O(S_T\log T)=o(T)$ and $\sum_{p\mid m}1/p=o(1)$. Undo the tilt by multiplying each weight by $m^s$. This gives
$$
\log\sum_{\rm balanced}\frac1{\operatorname{rad}m}
\ge (4\sqrt{dc(1-\delta)}-o(1)) S_T .
\tag{1}
$$

## Independent mass

At good primes the probability of valuation at least $j\ge1$ is $d p^{1-j}/(p+1)$ by counting the primitive projective classes at level $p^j$. Thus
$$
\mathbb E K^{1-s}\le O_D(s^{-O_D(1)}) Z(s).
$$
Indeed at a given mark a positive correction exponent $e$ has probability $(p-1)p^{-e}/(p(p+1))$. The finitely many bad primes cost only geometric sums since on primitive vectors at most one valuation can exceed the fixed pair determinant bounds.

On the real annulus $1\le\|u\|_\infty<2$, the integral of $|F_D(u)|^{-1+s}$ is $O_D(1/s)$ by the simple roots. Apply the moment bound and homogeneity on successive dyadic shells starting at $H$. The scale factor of shell $2^jH$ is $H^{2s}2^{j(2-d(1-s))}$. For small $s$ this sums geometrically. Taking $s=\sqrt{d/(T\log T)}$ gives $\log I_*(H)\le(4\sqrt d+o(1)) S_T$.

For the lower bound restrict the local model on the prime window to a balanced record. At selected primes prescribe those exact correction exponents and labels, and at the remaining window primes prescribe zero correction. These disjoint events have probabilities $\gg1/(m\operatorname{rad}m)$ uniformly by the formula above and the reciprocal-prime bounds. The unselected window factors have product bounded below since their failure probabilities are $O_D(p^{-2})$. Outside the window leave everything free. Then $K\ge m$. In the first real shell a strip near one simple mark of relative width a sufficiently small constant times $m/H^2$ supplies area $\gg_D m$ satisfying the budget, since $m<H^2$ and $b=d-2$. Sum (1) and let $c\to1,\delta\to0$.

## Upper bound on actual reciprocal cost

Use the [primitive lattice count](Certificates.md#count-by-reciprocal-cost) in each strip. Take a minimizing tuple. If its product exceeds $hX$, where $X$ is the smallest absolute mark value, multiply its labeled prime factors one at a time and stop when the product first reaches $hX$. This cannot increase the charge, since the area factor stays one and the radical factors can only decrease. Thus the truncated tuple is also minimizing. Its product before the last prime is $\ll_D H^2$. For tuples originally below the threshold use them unchanged.

The strip count cancels the area factor as before. Summing the possible last primes and labels costs $O_D(1+T)$ per prefix: repeated primes already in the prefix have $O_D(1+T)$ choices, and new primes cost a harmonic sum of reciprocals through $O_D(H)$. Bound the remaining sum over products $\ll_D H^2$ by Rankin with $s=\sqrt{d/(T\log T)}$. At good primes only one label may occur by primitivity, and the finitely many bad primes cost at most a polynomial in $1/s$ even allowing all labels. This gives $O_D((1+T)^{O_D(1)}H^{2s}Z(s))$ including the dyadic choices of $X$, as required.

## Realizing the records on actual primitive points

For each balanced record take the lattice $\Lambda$ given by $m_i\mid L_i$. It has determinant $m$ by coprimality across the labels. We show that its shortest nonzero length is at least $m^{1/2-o(1)}$ uniformly for fixed window parameters and $\delta$.

Write a lattice vector as $gu$ with $u$ primitive. On the $i$th marked line all the other forms are units at the selected good primes when evaluated on $u$. Thus $m/m_i\mid g$, enough by balance since $1-1/d>1/2$. Off the lines,
$$
m\mid g|F_D(u)|,\qquad
\frac{m}{\operatorname{rad}m}\le g\frac{|F_D(u)|}{q_D(u)} .
$$
The first follows because the $m_i$ are pairwise coprime. The second follows prime by prime. The [marked-line inequality](Transport.md#a-conservation-law) gives $|F_D(u)|/q_D(u)\ll_{\epsilon,D} h(u)^{2+\epsilon}$ for each fixed positive tolerance. Since $\log\operatorname{rad}m=o(T)$ and $\log m\sim2(1-\delta)T$, this proves the minimum bound by taking the tolerance arbitrarily small.

In a fixed positive-area rectangle scaled by $H$ inside the shell and disjoint from all marks, write $V$ for its area. For a sublattice of index $j$ in $\Lambda$ the usual planar reduced-basis count gives
$$
\frac{V}{jm}+O_D(1+H/m^{1/2-o(1)}).
$$
In particular $V/m\asymp H^{2\delta+o(1)}$ dominates the error $O(H^{\delta+o(1)})$ even after polynomially many tests in $T$.

To make the contributions disjoint, use the following slight change **before** forming the lattices. Increase each selected exponent by one. This is injective, leaves the weight $1/\operatorname{rad}m$ unchanged, and changes all log sizes by $o(T)$, so the preceding estimates still apply with $m_i,m$ now denoting these enlarged moduli. Every selected prime now occurs at least twice.

Impose exact valuations for all selected primes and no **square** divisibility of any mark at any unselected window prime. For a selected prime exclude also points with both coordinates divisible by it. Each forbidden upgrade of an existing power, or imprimitive reduction at a selected prime, has index $p$ in $\Lambda$ by the primitive linear coordinate at that prime. At an unselected prime each forbidden square has index $p^2$. Their combined main-term losses are at most
$$
(V/m)\left(2\sum_{p\mid m}1/p+d\sum_{p>s^{-1-\eta}}1/p^2\right)=o(V/m).
$$
The window contains only polynomially many primes in $T$.

For primitivity at every $p\nmid m$ subtract the counts in $p\Lambda$, exactly the imprimitive sublattices there. These are empty in the rectangle for $p\gg H/\lambda_1(\Lambda)$, and their errors sum to $O_D((1+H/\lambda_1(\Lambda))\log(2H))$ by applying the planar estimate with minimum $p\lambda_1(\Lambda)$. Their main terms sum to at most $(V/m)\sum_{n\ge2}1/n^2$ with coefficient strictly below one. This leaves $\gg_D V/m$ primitive points. One can choose the rectangle disjoint from its negative.

The surviving points determine the entire modified record from square divisibilities in the window and exact valuations. For each,
$$
1/C(v)\gg_D \frac{m}{H^2\operatorname{rad}m}
$$
by testing this tuple, since $m<H^2$. Consequently each record contributes $\gg_D1/\operatorname{rad}m$ on disjoint sets of sources. Equation (1) completes the proof.

## The missing comparison

One exact inequality explains the difficulty. For any divisor tuple, $\prod m_i/\prod\operatorname{rad}m_i\le |F_D|/q_D$ and $|F_D|\ll_D Xh^{d-1}$. Hence
$$
1/C(v)\ll_D \min(1,h^b/q_D(v)).
$$
The right side equals one throughout the extreme population. The left can be polynomially small there, as [the expensive families](Certificates.md#two-expensive-families) show. An upper half bound for the sum of the right side on every shell would suffice for the unrestricted conjecture by the one-line height bound and dyadic summation. The comparison proved here runs in the other direction.
