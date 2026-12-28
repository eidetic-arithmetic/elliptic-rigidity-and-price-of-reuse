# Simultaneous squarefree values beyond the three marks

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [The simultaneous condition](Cusp.md#a-stronger-simultaneous-condition)

## The comparison population

Write $A+B=C$, $0<A\le B$, $\gcd(A,B)=1$, $q=\operatorname{rad}(ABC)$. For a fixed $0<\tau<1$ let $N_\tau(H)$ count these sums with $H\le C<2H$ and $q\le\tau C$, and let $\nu_\tau$ be its limsup exponent, using $\log\log(2+N)/\log\log H$. This is a genuine common-budget subproblem. Partition the shell into boundedly many intervals $[Y,Y/\tau)$ and use budget $Y$ in each. Thus $\nu_\tau\le\gamma$, the exponent for the original three marks. The [lower construction](Capacity.md#consequences-for-actual-populations) gives $\nu_\tau\ge1/2$.

Fix $K\ge1$. In a shell $q\le KC$, $T=\log H$, let $R=\lfloor T^\delta\rfloor$ for fixed $0<\delta<1/2$. We can discard a set of exponent at most $(1+2\delta)\nu_\tau$ and require **all** the following conditions. Write $P_R=\prod_{p\le R}p$.

1. $P_R^R\mid A$ and $A/C<1/(16R)$.
2. The normalized differences $J_m=(C^m-B^m)/(mA)$ for $1\le m\le R$ are squarefree and coprime to $ABC$.
3. For every reduced $i/j$ with $0<|i|\le R/2$, $1\le j\le R/2$, $i\ne j$, the integer
$$
 M_{i,j}=C-iA/j
$$
is positive, squarefree and coprime to $ABC$. Two such integers are coprime whenever all prime factors of $ij'-i'j$ are at most $R$, for distinct slopes. In particular the product over the entire box $|i|,j\le\sqrt{R/2}$ is squarefree.

The same statement holds within any subpopulation. If its exponent exceeds the discard exponent the surviving part retains its entire exponent.

## Proof for the differences

Repeat [the stronger comparison](Cusp.md#a-stronger-simultaneous-condition) with output ratio at most $\tau$ in place of $1/2$. Replace the required saving $2D Q_*$ by $D Q_*/\tau$ in the unit step and $4K$ by $2K/\tau$ in the reversed polynomial step. A difference with $J_m/\operatorname{rad}J_m\ge K/\tau$ also reaches that target. The maps have degree $O_{K,\tau}(R^2)$ and output log height $O_{K,\tau}(R^2T)$. Summing over polynomially many maps, preimages and dyadic shells gives the asserted exponent by the definition of $\nu_\tau$. Every prime of $J_m$ exceeds $R$ by coprimality with $A$, so bounded repeated part forces squarefreeness for large $T$.

More precisely the blocks $D_d=\Phi_d(C,B)/\Phi_d(1,1)$ for $2\le d\le R$, using homogeneous cyclotomic polynomials, are pairwise coprime squarefree integers with
$$
 J_m=\prod_{d\mid m,\ d>1}D_d,\qquad p\mid D_d\Longrightarrow p\equiv1\pmod d .
$$
Indeed the denominators multiply to $m$ by evaluating the geometric sum at one. At every prime through $R$ the valuation of every $J_m$ vanishes, so induction over divisors gives valuation zero on each block. At larger primes the denominators are units and the polynomials split into disjoint exact orders of $C/B$ modulo the prime. This proves the assertions, including $\gcd(J_m,J_n)=J_{\gcd(m,n)}$.

## Moving the double root

Put $t=A/C$, $k=i-j$ and form the signed rational value
$$
 f(t)=\frac{i^i}{j^j k^k}t^j(1-t)^k=U/V
$$
in lowest terms with $V>0$, allowing negative exponents. Its derivative vanishes at $j/i$ and its value there is one. We have $|f(t)|<1/2$. Indeed $|i^i/k^k|\le(eR)^j$ by integrating $1+\log|x|$ from $k$ to $i$, also across zero. Thus $|f(t)|\le(eRt/j)^j(1-t)^{-R}<1/2$.

All primes of $UV$ divide $ABC$. The integer $M=M_{i,j}$ lies between $C/2$ and $2C$. Every prime at most $R$ divides $A/j$ for large $R$, so misses $M$. A larger prime dividing $M$ cannot divide $ABC$ by primitivity and the exclusions $i\ne0,j$. At each such prime the coefficients and denominators in the double-root identity are integral with unit denominators, and $t-j/i=-jM/(iC)$. Consequently $M^2\mid V-U$. Write $V-U=M^2 G$ with positive integral $G$. For the positive triple obtained by rearrangement, height $L\ge V$, radical $Q$, we get
$$
 \frac QL\le\frac{q\operatorname{rad}(M)G}{L}
 \le \frac{3K}{M/\operatorname{rad}M}.
$$
A repeated prime therefore gives $Q/L<\tau$ for large $R$. There are $O(R^2)$ maps, of degree $O(R)$ and output log height $O(R(T+\log R))$ by clearing powers. Their cost fits the discard bound. A common prime of two distinct readings divides the cross determinant by elimination, proving the final claim.

## Every fixed reduced polynomial

One may also require, for any fixed finite family of squarefree homogeneous integral forms coprime to $XY(X-Y)$, that their values at $(A,C)$ be squarefree outside a fixed finite set of primes. More precisely the **reduced product** of the forms has squarefree value off that set and no common prime there with $ABC$. To see this, let $G$ be the primitive reduced product. By Belyi's theorem choose a rational function over $\mathbb Q$ with branch values in the standard triple sending all roots and the standard triple there. For clarity, one first maps the nonrational points to zero with their monic product, adjoining the critical values and the images of rational points. The number of nonrational points decreases by the derivative degree bound. Iterate and then use the [rational construction](Concentration.md#moving-the-whole-shell), retaining all previous branch images.

For degree $n$ the reduced preimage has degree $n+2$ by Riemann–Hurwitz. Remove the three standard factors to obtain a degree $n-1$ form $F$ divisible by $G$, scaled primitively. Outside fixed bad primes every new prime divides $F(A,C)$. Thus the output radical divided by height is
$$
 \ll_f (q/C)\,\operatorname{rad}|F(A,C)|/|F(A,C)|.
$$
Here $|F(A,C)|\ll_f C^{n-1}$ and height is comparable to $C^n$. Omit the finitely many zeros. Any repeated prime beyond a constant depending on the map, $K$ and $\tau$ gives an output counted by the comparison population. Common primes with $ABC$ divide fixed resultants. In fact as $A$ tends to zero at every fixed prime, $v_p(G(A,C))=v_p(G(0,1))$ eventually for each fixed $p$. Thus $|G(A,C)/G(0,1)|$ is a squarefree integer coprime to $ABC$ on the retained set for sufficiently large shells, enlarging the finite set before this last step to include primes dividing $G(0,1)$.

The degree in the last argument depends on the chosen forms. It gives no uniform growing degree for arbitrary polynomials. The explicit pencil above provides that uniformity for rational slopes.

## An obstruction for every fixed rational substitution

Consider a subpopulation in the fixed-slack shells with exponent $\lambda>\nu_\tau$. There are shells going to infinity and subfamilies of size $\exp(T^{\lambda+o(1)})$ on which **every fixed nonconstant rational function** $f\in\mathbb Q(t)$ satisfies
$$
 \liminf \frac{q_f/C_f}{q/C}\ge1
$$
uniformly over each subfamily. Here the output uses the primitive positive sum attached to $f(A/C)$, so $C_f$ is the maximum absolute value of the three signed terms. Omit the finitely many inputs sent to marks. The subfamilies can be chosen once for all fixed maps. The assertion is pointwise in the map, with no uniform threshold over maps.

Choose $\delta>0$ sufficiently small in the first theorem. Enumerate the primitive reduced forms off the three marks and impose the first $j$ tests at stage $j$, choosing successively larger shells realizing the exponent up to $o(1)$. This works because at each fixed stage the discard exponent is strictly smaller. Thus $t=A/C\to0$ at the real place and at every fixed prime, and every fixed reduced form eventually satisfies the normalized squarefree and coprimality conclusions.

Write $n=\deg f$, let $e$ be total ramification over values **outside** the three marks, and let $I$ be the subset of the three input readings $A,B,C$ whose marks are **dropped**, meaning that their images are unmarked. Take $F$ to be the primitive product of the unmarked points in the reduced inverse image of the three marks, using $1$ for an empty product. Riemann–Hurwitz gives
$$
 \deg F=n-1+e+|I|.
$$
Present $f$ by coprime homogeneous integral forms $U,V$ of degree $n$. The gcd of their values divides a fixed resultant. At each prime dividing that resultant its valuation eventually equals the valuation of $\gcd(U(0,1),V(0,1))$, since $C$ is a unit there and $A$ tends to zero. Consequently
$$
 C_f=(h_0+o(1))C^n,
$$
where $h_0$ is the maximum of the absolute primitive coordinates of $f(0)$ and their absolute difference. In particular $h_0=1$ if the cusp is retained.

Outside fixed bad primes the output radical counts exactly the retained readings and the support of $F$. At the bad primes, all input contact is eventually at $A$. If the cusp is retained these primes all occur in the output by local continuity. If dropped they give at worst extra factors beyond the retained readings. The normalized $|F(A,C)/F(0,1)|$ is squarefree, coprime to $ABC$ and free of every fixed bad prime eventually. We obtain
$$
 \frac{q_f/C_f}{q/C}\ \ge \frac{1+o(1)}{h_0}\ C^e\prod_{D\in I}\frac C{\operatorname{rad}D}.
$$
Each factor is at least one. Dropping the cusp gives divergence since $C/A\to\infty$, and so does any $e>0$. If all marks are retained and $e=0$, the radical comparison is an equality before the asymptotic estimates and the ratio tends to **one**.

Thus even a finite menu of arbitrary rational substitutions, selected separately for each input, cannot extract a uniform percentage improvement on these families. This permits the vanishing margins used in [Sharp](Sharp.md#preserving-a-common-budget-near-equality). The premise is an exponent gap. It does not assert that such a gap exists.
