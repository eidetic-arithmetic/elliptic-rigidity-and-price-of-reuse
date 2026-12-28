# The unrestricted exponent lives on radicals with three witnesses

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [The exact list of three](Three.md) · [Sharp tests](Shears.md) · Signed pencil

## A single integer per triple

For fixed integer $M\ge1$ let $G_M(Y)$ count sorted positive primitive sums with
$$
 q\le Y\le H_M(A,C),\qquad
 H_1=C,\quad H_2=2C-A,\quad H_M=MC\quad(M\ge3).
$$
Let $N_M(Y)$ count distinct radicals with **three** witnesses in this very test. By [the sharp list theorem](Three.md#the-sharp-list-size-and-a-gap) there are at most three for large $Y$, since each height is at least $Y/M$. Then
$$
 \boxed{\limsup\frac{\log\log(2+G_M(Y))}{\log\log Y}
 =\limsup\frac{\log\log(2+N_M(Y))}{\log\log Y}.} \tag{1}
$$
In particular the three-mark upper half is equivalent to counting the distinct integers
$$
 Q(r,s)=\operatorname{rad}\big(rs(s^4-r^4)\big)
 \ \le Y\le \left(\frac{s+r}{2}\right)^4,
 \qquad 0<r<s,\quad (r,s)=1,\quad r,s\ \text{odd}. \tag{2}
$$
For large $Y$ each such integer identifies its pair uniquely. This is the **smallest** of the three heights. The other two heights are $((s^2+r^2)/2)^2$ and $s^4$. The [classification and converse](Three.md#every-triple-and-a-large-supply) give these assertions about (2) directly.

More strongly use the three sorted sums from [formula (1) of Three](Three.md#every-triple-and-a-large-supply). Put $\tau=\max_i A_i/C_i$ over them. For any fixed positive integer $L$, count only the integers $Q(r,s)$ with
$$
 Q(r,s)\le Y\le H_*:=M\left(\frac{s+r}{2}\right)^4(1-\tau^{1/L}). \tag{3}
$$
Write $F_{M,L}(Y)$ for this count. There is a constant $c=c(M,L)$ such that for large $Y$
$$
 F_{M,L}(Y)\le N_M(Y)\le G_M(Y)/3,\qquad
 G_M(Y)\ll_{M,L} (1+\log Y)\left(1+\max_{Y\le Z\le Y^c}F_{M,L}(Z)\right). \tag{4}
$$
The first inequality includes $M=2$ since $1-\tau^{1/L}\le1-A_i/(2C_i)$. Thus even (3) has the full exponent. For **all** rational configurations the upper half is equivalent by [the consecutive-integer reduction](Shears.md#why-the-shears-suffice) to the upper half for (3) with each fixed integer $M\ge3$. One can use any one fixed $L$. The budgets in (4) are common to all the triples counted at that budget.

## Why a fourth power alone is awkward

Suppose $A$ is even and $t=A/C$ is small. Try $s=C,r=C-A$. Two already divides $q$ and both $s+r,s^2+r^2$ are even, so
$$
 Q(r,s)\le q\,(s+r)(s^2+r^2)/4.
$$
Dividing by the smallest height introduces the factor
$$
 R(t)=\frac{4(1+(1-t)^2)}{(2-t)^3}=1+t/2+O(t^2)
$$
relative to $q/C$. The linear term goes the wrong way for a sharp comparison when $q$ is close to $C$.

## A negative slope earns a linear saving

Choose an even integer $j>L$ and first suppose $2j\operatorname{rad}(j+1)\mid A$ with $0<t<t_0$ for sufficiently small fixed $t_0$. Use slope $i=-1$ in the signed pencil. Set
$$
 z=A/j,\qquad U=(j+1)^{j+1}z^j C,\qquad V=B^{j+1}.
$$
These are coprime since all primes of $j+1$ divide $A$. The numerator is even, the denominator odd, and $u=U/V=O_j(t^j)$ is positive and less than $1/2$. The polynomial $V-U$ in $C,z$ vanishes to order at least two at $C=-z$, by substitution and differentiation using even $j$. Thus
$$
 V-U=(C+z)^2 G,\qquad G\in\mathbb Z_{>0},\qquad
 q_0=\operatorname{rad}(UV(V-U))\le q(C+z)G\le\frac{qV}{C+z}.
$$
At $j=2$ the entire identity is $(C-2z)^3-27z^2 C=(C+z)^2(C-8z)$. The sign of the double root gives the **larger** divisor $C+z$.

Now take $s=V,r=V-U$, both odd. The three smaller fractions after sorting, in descending order of height, are for small $u$
$$
 1-(1-u)^4,\quad
 \left(\frac{1-(1-u)^2}{1+(1-u)^2}\right)^2,\quad
 \left(\frac{u}{2-u}\right)^4 .
$$
In particular $\tau=1-(1-u)^4$ near zero. Apply the fourth-power estimate with $q_0,V,u$ in place of $q,C,t$ to get
$$
 \frac{Q(r,s)}{H_*}
 \le\frac{q}{MC}\frac{R(u)}{(1+t/j)(1-\tau^{1/L})}
 \le \frac{Y}{H_M(A,C)}(1-t/(2j)). \tag{5}
$$
Indeed $R(u)=1+O(t^j)$ and $\tau^{1/L}=O(t^{j/L})=o(t)$. This is why a preliminary map ramified at zero helps. The saving is first order in the original fraction, while the price of requiring all three heights is of higher order.

## Keep one common budget

Use [the boxes of the sharp reduction](Sharp.md#preserving-a-common-budget-near-equality). The original heights have $Y/M\le C\le Y^2$ eventually by the marked-line bound. Write $h=\log(H_M/Y)$ and $w=h+t$, so $Y^{-2}\le w\le O_M(\log Y)$. Here
$$
 H_*=H_M^{4(j+1)}\,g(t)
$$
with $g$ positive and $\log g$ Lipschitz on the small interval including zero. In fact $V=C^{j+1}(1-t)^{j+1}$, the smallest height is $V^4(1-u/2)^4$, and $\tau^{1/L}$ is $t^{j/L}$ times a smooth positive function there.

On each dyadic range $v\le w<2v$, divide $0\le h,t\le2v$ into a fixed number of squares small enough that $\log H_*$ varies by at most $v/(4j)$ per square. By (5), $\log(H_*/Q)\ge v/(2j)$. Hence the floor of the minimum $H_*$ in each occupied box works for everyone since the radicals are integers. These budgets lie in $[Y,Y^c]$ for sufficiently large $c$. There are $O_{M,L}(\log Y)$ boxes. Each output radical identifies the odd pair since all three witnesses qualify, and $r/s=1-u$ is a nonconstant rational function of $t$ of fixed degree. This bounds all fibres.

## Away from this cusp

Fix $0<\xi<(1-2^{-1/L})/128$. Outside the small interval with the prescribed divisibility, the [unit and exact-power constructions](Cusp.md#buying-a-strict-margin) first give a positive primitive sum of height $C_0$ and radical $q_0\le\xi C_0$. Indeed take a fixed cutoff at least $1/t_0$ and $2j\operatorname{rad}(j+1)$ so the simultaneous conditions of Cusp imply ours. In the final unit step there increase the required prime power to obtain $\xi$ in place of $1/2$. These are finitely many nonconstant fixed maps. Their degrees may be taken at least two, so $C_0\gg C^2$ and $C_0\le C^{O_{M,L}(1)}$ for large heights, by rational map height comparison.

Take the two odd entries of the new sum, in increasing order $r,s$. They are coprime and $s\le C_0\le2s$. Either $s-r$ or $s+r$ is the third entry. The other factor and $s^2+r^2$ are even with two already paid. Thus
$$
 Q(r,s)\le q_0(2s)(2s^2)/4\le2\xi s^4,\qquad
 H_*\ge(1-2^{-1/L})s^4/16.
$$
Therefore $Q/H_*\le1/2$. Grouping by dyadic $H_*$ gives common integer budgets in the same range, with bounded fibres since $r,s$ determine at most two intermediate sums. This proves (4).

The reduction isolates the remaining count. Even if each of the three sums is required and each radical has a unique pair of parameters, there is no upper half here for the number of **different** integers in (2) or (3).
