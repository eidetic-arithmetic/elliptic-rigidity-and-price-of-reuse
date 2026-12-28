# Shared depth and the cost of dividing two hits

**Jason Gray and Nick Etz** · Research notes with OpenAI ChatGPT and Luna assistance

[Guide](README.md) · [Product collisions](Collisions.md) · [The cubic calculation](TwistRigidity.md)

## A formula on the original population

Work in **any** family of $N$ different sorted primitive sums at $q_i\le Y\le M C_i$, for fixed $M$. Put $T=\log Y$. At each vertex independently order $A_i,B_i,-C_i$ as $u_i,-v_i,w_i$, so that $w_i=v_i-u_i$. Use
$$
 x_i=u_i/v_i,\qquad r_i=\log\operatorname{rad}|u_i v_i|,\qquad
 a_i(L)=\log(C_i/|L_i|)\quad(L=u,v,w).
$$
For each label define the shared depth
$$
 I_L(i,j)=\log\gcd(|L_i|,|L_j|)+\min(a_i(L),a_j(L)).
$$
For a rational $x=m/n$ in lowest terms away from the three marks put $h(x)=\log\max(|m|,|n|)$ and $q(x)=\operatorname{rad}|mn(n-m)|$. Set $s(x)=\log q(x)-h(x)$.

**Theorem.** Given $\epsilon>0$, for all large $Y$ each vertex has at most $O_{M,\epsilon}(1)$ exceptional partners. Off those pairs, simultaneously for **every choice of orders**,
$$
 \left|s(x_i/x_j)-(r_i+r_j-I_w(i,j))\right|\le\epsilon T,
 \qquad s(x_i/x_j)\ge\max(r_i,r_j)-\epsilon T .                \tag{1}
$$
Inverting the second ratio permits multiplication too. No thinning, cube lift, antecedent test or separation of the input radicals is assumed.

In particular if even one ratio in a pair uses primes of log weight $\ge\alpha T$, $\alpha>0$ fixed, there are only $O_{M,\alpha}(N)$ such ordered pairs producing another hit at **any** budget with fixed height multiplier. This includes pairs forming a hit much smaller or much larger than $Y$. One may select a ratio with $r_i\ge(2/3-o(1))T$ at every vertex by leaving out a reading with least radical. Then every product and quotient outside boundedly many partners per row misses by a factor at least $Y^{2/3-\epsilon}$. One can make a positive choice with $1/2$ in place of $2/3$ by leaving out the cheaper of $A_i,B_i$.

## Blow up three points and charge one determinant

Write $h_i=\log C_i$. Uniformly $h_i=T+o(T)$ and $\log q_i=T+o(T)$ by the [marked-line inequality](Transport.md#a-conservation-law). Put $U=\log\operatorname{lcm}(q_i,q_j)$ and $g=\log\gcd(q_i,q_j)$. Blow up $(0,0),(1,1),(\infty,\infty)$ on the square of projective lines. Take the six coordinate marks, the three exceptional curves and the strict transform $D$ of the diagonal as reduced boundary. It has normal crossings, since at each original triple point the three tangent directions are different. Before adding $D$ the log canonical class is the pullback of $(1,1)$, since each blowup replaces an intersection of two boundary components by an exceptional component. The height of each exceptional curve is $I_L+O(1)$ by the local generators of its center ideal, using the sup norm at infinity. Hence
$$
 h_D=h_i+h_j-I_u-I_v-I_w+O(1).                               \tag{2}
$$
Define $P$ as the log product of primes dividing $u_i v_j-u_j v_i$ outside $q_iq_j$. All pairs here are distinct, since any of the six coordinates determines the sorted sum. The pullback of the diagonal equation is the strict transform plus the three exceptional curves. Thus $P\le h_D+O(1)$, by summing local heights and using nonnegativity outside the fixed bad places and boundedness below at the remaining places.

Apply [OpenAI, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) with the indicated boundary and big pullback of $(1,1)$. For arbitrary small fixed $\eta>0$ the truncated count gives
$$
 h_i+h_j+h_D\le U+P+\eta(h_i+h_j)+O_\eta(1).
$$
The image of the exceptional locus is contained in a fixed proper algebraic subset of the square. Only finitely many first or second coordinates can give full fibres and these have bounded height. Hence the number of excluded partners per vertex is bounded even after taking the union over all orders. Since $h_i+h_j-U\ge g-2\log M$, this one inequality gives **both**
$$
                g\ll\eta T+O_{M,\eta}(1),\qquad
                P=h_D+O(\eta T)+O_{M,\eta}(1).              \tag{3}
$$

The log height of $x_i/x_j$ is $h_i+h_j-I_u-I_v+O(1)$. At finite primes the common divisor of the two cross products is exactly the product of the two same-label gcds. At infinity, for each point at least one of $|u|,|v|$ is at least $C/2$. Taking the larger cross product therefore loses the sum of the two real minima up to $O(1)$, by replacing the smaller of the two log deficits at each point by zero.

The quotient radical has logarithm $r_i+r_j+P+O(g)$. Indeed outside the common support a prime in the numerator or denominator of either input survives, and a prime in its complementary reading alone cannot divide the determinant unless the other point also reduces to one. The primes outside both supports contribute exactly $P$. This proves the first formula by (2)–(3). Finally
$$
 I_w\le h_i-\log\operatorname{rad}|w_i|+g
      =r_i+h_i-\log q_i+g
$$
by charging only repeated copies to $i$, with the identical inequality for $j$. Taking $\eta$ sufficiently small proves (1).

## A collective inequality with no deleted rows

At each vertex form a vector $v_i^*$ on the disjoint union of the half-line with counting coordinates $(p,e)$ for primes and $e\ge1$. Its continuous part is the indicator of $[0,a_i(w)]$ in $L^2$ and its other entries are $\sqrt{\log p}$ for $p^e\mid w_i$, zero otherwise. Thus $\langle v_i^*,v_j^*\rangle=I_w(i,j)$ and $\|v_i^*\|^2=h_i$. Put $S_{ij}=s(x_i/x_j)$ off the diagonal, $S_{ii}=0$. For **all real** $c_i$ with $\sum c_i=0$,
$$
 \left|\sum_{i,j}c_i c_j S_{ij}+\left\|\sum_i c_i v_i^*\right\|^2\right|
 \le \epsilon T\|c\|_1^2+O_{M,\epsilon}(T)\|c\|_2^2.          \tag{4}
$$
Expand (1). The additive single-vertex terms cancel exactly. On the diagonal and the exceptional graph every error is $O_M(T)$ and $2|c_i c_j|\le c_i^2+c_j^2$. This proves (4) uniformly over coefficients selected **after** seeing every pair. For example, for two disjoint growing groups take the difference of their uniform probability vectors. Twice their cross mean of $S$ minus the two internal means equals the squared distance of their mean vectors up to $o(T)$. All three means include ordered pairs and the internal means use zero on the diagonal.

## A multiplier menu at each vertex

A change away from one removes the shared-depth subtraction. For every $\epsilon>0$ there is $\kappa>0$ with the following property. Give each vertex $i$ its **own** finite set $\Lambda_i$ of nonzero rationals different from one with $h(\lambda)\le\kappa T$. The sets may depend on every input and all proposed outputs. Then apart from $O_{M,\epsilon}(|\Lambda_i|)$ partners in row $i$,
$$
    |s(\lambda x_i/x_j)-r_i-r_j|\le\epsilon T
                   \quad(\lambda\in\Lambda_i) .               \tag{5}
$$
Exclude also the case of output one in this exceptional count. Again the assertion is simultaneous over all orders. Thus even $N^{1-\delta}$ possible multipliers per row, for any fixed $\delta>0$, give at most $O(N^{2-\delta})$ pairs producing hits when one support costs a fixed positive fraction. The menu bound applies to **products** by inversion and we can include one using (1) for this last conclusion. When $r_i+r_j$ is small there need be no such conclusion.

Here is the uniform argument. Over the parameter line with $0,1,\infty$ removed, blow up the two constant sections $(0,0),(\infty,\infty)$ in the square. Use the six coordinate marks with both exceptional divisors and the strict transform $D_\lambda$ of $\lambda x=y$. This boundary has normal crossings over the open. The third corner $(1,1)$ is missed. Compactify over the parameter line by the same two blowups, then resolve the boundary only over the three omitted parameters. Heights of all further exceptional divisors are $O(h(\lambda)+1)$, since such a divisor occurs in a pulled-back fibre and all the other effective components have heights bounded below off their support. This also bounds the discrepancy terms of either sign.

Up to these vertical costs, the log canonical height is
$$
 h_i+h_j-2h(\lambda)+h_{D_\lambda},\qquad
 h_{D_\lambda}=h_i+h_j+h(\lambda)-I_u-I_v+O(h(\lambda)+1)
              =h(\lambda x_i/x_j)+O(h(\lambda)+1).
$$
For $\lambda=a/b$ primitive, replace $P$ by the log product of primes of $a u_i v_j-b u_j v_i$ outside $ab q_i q_j$. Again $P\le h_{D_\lambda}+O(h(\lambda)+1)$, since outside any further vertical changes the determinant vanishes, and primes supporting the omitted parameter fibres cost $O(h(\lambda)+1)$ altogether. The truncated count is at most $U+P+O(h(\lambda)+1)$. OpenAI Theorem A with big pullback of $(1,1,1)$ gives
$$
 g+|P-h_{D_\lambda}|\ll \eta T+h(\lambda)+O_{M,\eta}(1)
$$
off one fixed proper algebraic set. A prime dividing just one complementary reading can now enter the output if the other point reduces to a value different from one. The bound on $h_{D_\lambda}-P$ already charges every such prime. At good primes away from $ab(a-b)$ and the two blown-up corners, reduction onto $D_\lambda$ contributes at least $\log p$ to its height, and the prime was omitted from $P$. These contributions are disjoint from the primes counted by $P$. At the two corners the primes belong to both input supports. Thus the output radical has log size $r_i+r_j+P+O(g+\eta T+h(\lambda)+O_{M,\eta}(1))$.

Finally, project the fixed exceptional equations back to the three lines, including the incidence equation itself. In the affine chart take one nonzero polynomial vanishing there. Only finitely many parameter values kill the whole polynomial in $x,y$. For all others, a full fibre in $y$ forces $x$ to satisfy a nonzero polynomial of bounded degree with coefficient log size $O_\eta(1+h(\lambda))$, by taking a nonzero coefficient polynomial in $x$. The rational root bound contradicts $h_i\ge T-\log M$ for small enough $\kappa$. For the finitely many exceptional parameters other than $0,1,\infty$ repeat the proof on their fixed surfaces, with the same two blowups and bounded fibres as in (1). Choose $\eta$ small first, then $\kappa$. Summing over the row's menu proves (5).

## What the violation test leaves

The three slack identities give precisely the upper bound on $I_w$ used in (1). After both [strategic discards](../../ops/repo-map-2026-12/research-opportunities/Tour-Handoff.md#start-with-the-survivors), every surviving coordinate has $r_i>T^{1/2+\delta'}$ for the chosen smaller gain $\delta'$. That can still be $o(T)$. Equation (1) excludes bounded-degree product generation in the stated two-input test with a positive fraction in either pair radical. It cannot exclude a product of two low-support ratios at that smaller scale. The group formula controls averages regardless of which case occurs.

On [balanced three-mark families](Certificates.md#two-expensive-families), all orders have $r_i=(2/3+o(1))T$, so the sparse exception conclusion applies in every order. On the [random support construction](RandomSupports.md), the close ratio can have $r_i=o(T)$ and the other two choices have $r_i=(1+o(1))T$. This distinguishes the actual multiplication operation from the mere existence of a good orientation. In the [almost-cube regime](TwistRigidity.md) the shared depths are $o(T)$ between distinct twists by (2) of that note applied to individual and combined marked factors, including the size argument there. This recovers the $4T/3$ excess. None of these estimates bounds the number of distinct vertices by itself. The unrestricted upper exponent remains one.
