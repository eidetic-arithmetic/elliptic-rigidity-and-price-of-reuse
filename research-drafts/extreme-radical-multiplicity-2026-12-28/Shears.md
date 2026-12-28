# A family of sharp tests for every rational configuration

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Sharp cube reduction](Sharp.md)

## The height of the largest mark

Let $D$ consist of three rational marks such that every pair of primitive vectors for them has determinant $\pm1$. Put $M=\max_{v\in D}h(v)$. Define $G_M(Y)$ to count positive primitive sums $A+B=C$, $A\le B$, $q=\operatorname{rad}(ABC)\le Y$ satisfying
$$
 Y\le H_M(A,C)=
 \begin{cases}
  C & M=1,\\
  2C-A & M=2,\\
  MC & M\ge3.
 \end{cases}
$$
Then the [original population](README.md) for $D$ and $G_M$ have exactly the same limsup exponent. In both cases this is also the exponent of the count of **distinct** $W$ with the [cube and support band conditions](Sharp.md#the-restricted-counting-problem) at the sharp budget for $G_M$. For $D$ one may demand that the witnessing presentation itself maps to a point of height at least $Y$ on $D$. Constants can depend on the fixed marks and band parameters.

In particular the unrestricted upper half for **every** finite rational configuration is equivalent to the sharp support tests for just
$$
 D_M=\{\infty,M-1,M\},\qquad M=3,4,5,\ldots .
$$
There is no uniformity requirement in $M$. This conclusion retains the budget inequality on each specified three-mark line.

## Coordinates and the upper comparison

Any two mark vectors form an integral basis and the third has both coefficients $\pm1$. Choose signs so the three vectors are $u,v,u+v$. In these coordinates the readings are the two coordinates and their difference, up to signs. Reordering the signed sum produces $A,B,C$ with bounded multiplicity and unchanged radical. Conversely each presentation can be chosen by permuting the three marks, since permutations of the standard marks are integral projectivities.

Each presentation up to sign is $Cw-Aw_1=B w+A w_2$ where $w=w_1+w_2$ and the three vectors are mark vectors with chosen signs. Hence height is at most $MC$. For $M=2$, any coordinate of $w$ of absolute value two splits into two ones of like sign, since a two and a zero would violate the unit determinant. In such a coordinate the result has size $2C-A$. For $|w_i|\le1$, the expression $B w_i+A(w_2)_i$ has size at most $B+2A\le2C-A$. This proves the upper comparison.

Choose $w$ of height $M$, and orient a maximizing coordinate positively. At that coordinate the two summands are nonnegative integers summing to $M$, coprime by the determinant. Choose the smaller one $s$ for $w_1$. The presented height is at least $C(M-st)$ with $t=A/C$. For $M=1,2$ this realizes $H_M$ exactly. For $M\ge3$ we have $s/M<1/2$.

## Paying for the change in the height

Repeat the proof of [the sharp reduction](Sharp.md#preserving-a-common-budget-near-equality), starting from $G_M(Y)$. For the part away from $6\mid A$, $t$ near zero, the preliminary unit step uses input ratio bound $M$ and buys an arbitrarily small fixed output ratio. After the fixed maps and reduction ordinary dyadic budgets work, since the presented height is at least $C$ and at most $MC$. Use the same simple cutoff $C\le Y^2$ for large $Y$ and now $C\ge Y/M$.

In the remaining branch use first the power of degree $m$ on $B,C$, then $k$ iterations of the degree-four map. Write $t_*$ for the final small fraction. For $M\ge3$ we must absorb the factor $1-(s/M)t_*$ in the presented height. At zero the power step sends $t$ to $mt+O(t^2)$ and multiplies the upper bound for $q/C$ by $1-(m-1)t/2+O(t^2)$. Each cube step sends $x$ to $8x+O(x^2)$ and its radical factor is $1-7x/2+O(x^2)$. The linear terms telescope. For $d=m8^k$ the resulting bounds are
$$
 t_*=dt+O(t^2),\qquad q_*/C_*\le(q/C)(1-(d-1)t/2+O(t^2)).
$$
Choose $m$ a sufficiently large fixed power of two such that $(d-1)/(2d)>s/M$ and $1/m<\theta$. Thus $q_*/[C_*(M-st_*)]\le(q/H_M)(1-c t)$ for some $c>0$ on a sufficiently small interval. The same boxes as in Sharp with $\log(H_M/Y)+t$ give common budgets using the minimum of $C_*(M-st_*)$. The case $M=1$ was already proved there.

## The quadratic boundary

For $M=2$ the first-order terms cancel. Use $H=2C-A=C+B$. One squaring gives $H'=C^2+B^2$ and $q'\le q(C+B)/2$. Hence
$$
 \frac{q'}{H'}\le\frac qH\left(1-\frac{A^2}{2(C^2+B^2)}\right).
$$
Repeat the squaring to obtain the desired $m$. For each cube step let $X,Z,L$ be as in Sharp, so the new height is $2L-X$. Direct expansion gives
$$
 2(2L-X)-(2C-A)^2(C-2A)(C+A)=27 A^2 B C .
$$
Since $q'\le q(2C-A)(C-2A)(C+A)/2$, the centered ratio never increases. In addition $H'/H^2$ for squaring and $(2L-X)/H^4$ for the cube step are smooth positive functions of $t$ with derivative zero at zero, by expansion. Thus for the composite the final height is $H^{mn}g(t)$ where $g>0$, $g'(0)=0$. As a function of $t^2$ its logarithm is Lipschitz on a small interval by the mean value theorem. Use the [same boxes](Sharp.md#preserving-a-common-budget-near-equality) with variables $\log(H/Y)$ and $t^2$. The margin from the first squaring is at least $t^2/4$ in log units, sufficient for $O(\log Y)$ boxes.

In all three cases the support band follows as in Sharp, since the input ratio is bounded by $M$ and the power step gives the same lower bound on $W_1$. The neighbour estimate applies with fixed slack $M$, using $C_*\ge Y_{\rm out}/M$ and $C_*\le Y_{\rm out}^2$ at each new budget. The budget sizes are between $Y$ and $Y^{O(1)}$ for large $Y$. This gives the same polynomial-log loss as (1) of Sharp and proves both comparisons.

## Why the shears suffice

The indicated $D_M$ have pairwise unit determinants and maximum height $M$. Given any fixed rational configuration, [Belyi transport](Concentration.md#moving-the-whole-shell) sends its extreme points to positive sums with $q\le KC$ for some fixed $K$ and bounded multiplicity, up to finitely many omissions. The log heights are comparable to $\log Y$ by the marked-line cutoff and fixed map degree. Pick an integer $M>2K+2$. In each dyadic shell $J\le C<2J$, budget $MJ$ works for $G_M$. Sum over $O(\log Y)$ shells. Conversely each shear is an allowed rational configuration. The reduction gives no numerical half bound on the remaining distinct supports.
