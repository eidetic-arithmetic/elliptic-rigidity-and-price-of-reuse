# A cube reduction at the sharp common budget

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [The earlier fixed-slack reduction](Concentration.md#a-single-diagonal-equation-for-the-remaining-upper-bound)

## The restricted counting problem

For positive primitive sums $A+B=C$, $A\le B$, write $q=\operatorname{rad}(ABC)$ and $W=\prod_{3\nmid v_p(ABC)}p$. Let $E(Y)$ count $q\le Y\le C$. Its limsup double-log exponent $\gamma$ is the original exponent for three standard marks. Indeed the other sign presentations have sup height at most $C$ and bounded multiplicity, and $(A,C)$ realizes height $C$.

Fix $\epsilon>0$, $0<\theta<1$, and any sufficiently large fixed $n=4^k$. Count only **distinct integers** $W$ occurring at this same sharp budget with
$$
 C^{(1-\theta)/n}\le W\le C^{(1+\theta)/n},
 \qquad D=a_D u_D^3,\quad a_D\le C^\epsilon,\quad
 C^{1/3-\epsilon}\le u_D\le C^{1/3+\epsilon}\quad(D=A,B,C),
$$
where $u_D$ is the product of the primes of exact order three in $D$. Denote this count by $F(Y)$. Then for a fixed constant $c$ and all large $Y$,
$$
 F(Y)\le E(Y)\ll (1+\log Y)^3\left(1+\max_{Y\le Z\le Y^c}F(Z)\right). \tag{1}
$$
In particular $F$ has exponent exactly $\gamma$. The upper half for these integers alone is **necessary and sufficient** for the sharp three-mark upper half. No fixed enlargement of the radical budget is needed. One can additionally require pairwise gcd below $Z^\rho$ for any fixed $\rho>0$, taking the maximum size of such a family in defining $F$.

## A map that pays for its own change in height

For $t=A/C$ use the identity
$$
 X=A(2C-A)^3,\qquad Z=C(C-2A)^3,\qquad X+Z=B(C+A)^3=L.
$$
When $6\mid A$ this triple is primitive. Any prime dividing both terms would have to divide both $2C-A,C-2A$, hence divide three, impossible. Moreover $2C-A$ is even and two already divides $q$. Thus for $0<t<1/2$ the output radical satisfies
$$
 \frac{q'}L\le\frac qC\,
 \frac{(2-t)(1-2t)}{2(1-t)(1+t)^2}\le\frac qC.
$$
The new fraction $X/L=t(2-t)^3/((1-t)(1+t)^3)$ tends to zero with $t$. Its numerator is again divisible by six. Any fixed number of iterations is valid with $X$ always smaller than $Z$ if we start sufficiently close to zero.

As a rational function this has degree four. Each marked fibre has one simple marked preimage and one triple unmarked preimage, by the identity. The six units of ramification exhaust Riemann–Hurwitz. Iteration therefore gives one simple preimage and $(n-1)/3$ triple preimages per mark, since a critical point goes immediately into the invariant set of marks. Heights are comparable to the input height to power $n$. The [squarefree-form argument using OpenAI Theorem A](Concentration.md#forcing-the-full-valuation-pattern-including-on-ordinary-inputs) now gives all the asserted cube conditions for large enough $n$. The three simple factors also show that $W$ changes only at fixed primes. These last facts apply to arbitrary inputs, with reduction and reordering, omitting the finitely many points mapping to marks. In detail, on any primitive signed pair $(A,C)$ the common factor of $X,Z$ divides $27$ since $\gcd(2C-A,C-2A)\mid3$ and $\gcd(A,C-2A)=\gcd(C,2C-A)=1$. Divide by it and keep the signed projective coordinates through the iterations. The branch $6\mid A$ needs primitivity without division for its exact inequality. In the other branch bounded factors suffice and are absorbed by the preliminary margin.

## Preserving a common budget near equality

Choose a fixed $m=2^j$ with $j\ge1$ and $1/m<\theta$. First use the [odd pair power map](Separation.md#a-power-map-that-spends-no-radical-allowance), then the $k$ iterations above. The power step gives $W_1\ge C_1^{1-1/m-o(1)}$ and $W_1\le q_1\le C_1$ for input $q\le C$. Thus after the iterations the asserted band holds.

First suppose $6\mid A$ and $0<t<t_0$, with $t_0$ sufficiently small depending on $m,k$. The power step has height $C^m$ and new small fraction $1-(1-t)^m$. Its radical ratio is at most
$$
 \frac qC\cdot\frac1m\sum_{i=0}^{m-1}(1-t)^i\le\frac qC(1-t/2).
$$
The new small term is divisible by six. Thus for the composite map, writing $L_*$ for output height and $Q_*$ for output radical,
$$
 L_*=C^{mn}g(t),\qquad Q_*/L_*\le(Y/C)(1-t/2)
$$
with $g$ positive smooth on $[0,t_0]$ and $g(0)=1$. This margin depends on $t$ and can be exponentially small in log height.

Take $Y$ integral by rounding down. By the [marked-line bound](Transport.md#a-conservation-law), $Y\le C\le Y^2$ for large $Y$ (use tolerance less than $1/2$). Set $s=\log(C/Y)$ and $w=s+t$. Then $Y^{-2}\le w\le1+\log Y$. In each dyadic range $u\le w<2u$, subdivide the square $0\le s,t\le2u$ into a fixed number of boxes of side at most $a u$. Choose $a$ so small that $mn s+\log g(t)$ varies by at most $u/4$ per box, using the bounded derivative. Yet $\log(L_*/Q_*)\ge s+t/2\ge u/2$. Therefore the **minimum output height in the box** is one integer budget valid for every output there. There are $O(\log Y)$ boxes in total. All budgets lie between $Y$ and $Y^c$ for large $Y$.

## All other inputs

For the complement we first buy any required fixed margin. If $t\ge t_0$ use the two odd terms with $D=1/t_0$ in the [unit pair step](Cusp.md#buying-a-strict-margin). Otherwise some $p\in\{2,3\}$ misses $A$ and we use $A$ and another unit with $D=2$. Increase the saving there to obtain $q_0/C_0\le\xi$ for an arbitrarily small fixed $\xi>0$. These are finitely many fixed power maps with $C_0\gg C^2$, since the larger of the two terms is at least $C/2$.

Now use the same odd pair power and $k$ iterations. The power step still gives the required $W_1$ bounds, and the iterations cost a fixed factor in the radical ratio by [transport](Transport.md#a-conservation-law). Choose $\xi$ first to make the final ratio at most $1/2$. Ordinary dyadic grouping now gives common budgets in the asserted range.

All maps have bounded multiplicity. In each budget group, sort the outputs by dyadic height again, losing at most $O(\log Y)$ groups. The [bounded neighbour theorem](Separation.md#a-bounded-number-of-neighbours) gives bounded multiplicity per $W$ and greedy separation at $Z^\rho$, since output heights are at most $Z^2$ for large $Z$. This proves (1), with room in the logarithmic power. It bounds the original population by a support count. The number of different supports is still open.
