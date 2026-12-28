# Let the quotient tell us which primes were chosen

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [All-bin construction and transfer](Midpoints.md)

## A further increase in the population

For $0\le a\le1$ set
$$
 t(a)=a e^{a-a^2/2},\quad r(t(a))=\frac1{1+a(e^a-1)},\qquad
 A=\int_0^{\sqrt e} r(t)\,dt .
$$
Extend $r$ by zero beyond $\sqrt e$. In [both lower bounds of Midpoints](Midpoints.md#a-larger-unconditional-lower-bound), and for the [sparse progression](OrderMass.md#match-the-growing-modulus-to-the-actual-budget), we can replace $C_*$ by
$$
 \boxed{C_{\rm mix}=4\cdot3^{1/4}\sqrt{A\sqrt{4\pi e}/e}=8.33578\ldots .} \tag{1}
$$
Thus the coefficient for distinct quartic radicals is at least $4.16789\ldots$. Decimal values here are numerical evaluations. The proof uses the integral.

## Randomize the list before choosing a pair

Set $\rho(x)=r(Ax)$, so $\int\rho=1$. Let $z\to\infty$, $k=z/\log z$, $\sigma=\lambda z\log z$, now with $\lambda=e/(A\sqrt{4\pi e})$. Include each odd prime through $\sqrt e\,z/A$ independently with probability $\rho_p=\rho(p/z)$. Call the random list $S$, its product $P$ and its expected size $m\sim k$.

Conditional on $S$, perform the [Gaussian experiment](Midpoints.md#a-random-pair-sharing-a-bin) on its coordinates, with bin width $e^{-\sqrt k}/P$. Put zero in unselected coordinates. Keep $D'=X-X'$ and the midpoint $M$. Use the following averages, each over selected coordinates only:
$$
 v=m^{-1}\mathbb E\sum_{p\in S}\operatorname{Var}(X_p\mid S,B),\qquad
 d=(2m)^{-1}\mathbb E\sum_{p\in S}|D'_p|,\qquad
 a_p=\Pr(D'_p=0\mid p\in S),\qquad
 u=m^{-1}\sum_p\rho_p a_p^2.
$$
In particular $v\le1+o(1)$. The noisy midpoint bound now uses average second moment $1-v/2+o(1)$ by conditional independence. Apply the Gaussian bound conditionally on $S$, using Jensen with weights proportional to $|S|$ to combine the log variances. Subtract the actual bin cost at most $\log P+o(k)$ before averaging. This gives
$$
 \frac{H(D'\mid S)}m\ge h_0+\log\lambda
 -\int\rho(x)\log x\,dx-\tfrac12\log(1-v/2)-o(1), \tag{2}
$$
where $h_0=\tfrac12\log(2\pi e)$. Indeed the prime sum per selected coordinate is the mean of $\log(\sigma/\log p)-\log p=\log\lambda-\log(p/z)+\log(\log z/\log p)$. This cancels the large terms before using $m\sim k$. The prime number theorem applies away from zero, and the small range follows by dyadic summation above $\sqrt z$ and a trivial $O(\sqrt z\log z)$ bound below it.

## A tie has two effects

For a discrete law with masses $b_i$ and variance $V$, the quantile proof in Midpoints improves to
$$
 (\mathbb E|U-U'|)^2\le(4V/3)(1-\sum b_i^3).
$$
In the integral against the quantile replace $2s-1$ by its average on each constant interval. The squared norm falls by $b_i^3/3$ there. Also $\sum b_i^3\ge(\sum b_i^2)^2$. Apply this conditionally on $S,B$ and use Cauchy–Schwarz over the selected coordinates and draws, then Jensen for the tie probabilities. It gives
$$
 d\le\sqrt{v(1-u)/3}. \tag{3}
$$

A nonzero answer reveals selection. By independence of the prior list indicators and subadditivity of their conditional entropy, the information $I(S;D')$ is at least
$$
 \sum_p\{h(\rho_p(1-a_p))-\rho_p h(a_p)\},
$$
where $h$ is binary entropy in nats. This uses only the indicator of a nonzero difference at each prime.

Put $F(r)=\min_{0\le a\le1}\{h(r(1-a))-r h(a)+ra^2/2\}$. Adding $u/2$ to the information per selected coordinate thus gives at least $\int F(\rho(x))\,dx-o(1)$. Use the tangent bounds
$$
 -\tfrac12\log(1-v/2)\ge\tfrac12\log2+(v-1)/2,\qquad
 2[v(1-u)]^{1/4}\le 2+(v-1)/2-u/2
$$
(the second is arithmetic-geometric mean on $v,1-u,1,1$). Consequently
$$
 \frac{H(D')}m\ge h_0+\log\lambda+\tfrac12\log2+
 \int [F(\rho(x))-\rho(x)\log x]\,dx+(v-1-u)/2-o(1).
$$

## Computing the support gain

For $0<r<1$ the derivative in $a$ divided by $r$ is $a+\log(ra/(1-r+ra))$, strictly increasing. Thus the minimizer is one for $r\le e^{-1}$ and otherwise solves $r=1/(1+a(e^a-1))$. In the former region $F(r)=r/2$, and in the latter differentiation gives $F'(r)=\log a+a-a^2/2$. The endpoint values follow by continuity. Hence $r(t)$ maximizes $F(r)-r\log t$ on $[0,1]$ for each $t>0$.

Write $G(t)$ for that maximum. It vanishes past $\sqrt e$, grows at most logarithmically at zero and has $G'(t)=-r(t)/t$ in the open interval. Integration by parts gives $\int G=A$. Changing variables $t=Ax$ now gives
$$
 \int [F(\rho(x))-\rho(x)\log x]\,dx=1+\log A.
$$
This profile optimizes this particular integral among profiles of mass one by the pointwise maximum. With our $\lambda$ the first four terms of the entropy bound sum to two. Therefore
$$
 H(D')/m\ge2\cdot3^{1/4}\sqrt d-o(1),\qquad H(D')/m\ge1-o(1).
$$
The second bound uses $v\ge0,u\le1$. As before $\mathbb E\log s=\sigma m d+o(1)$ and the oriented quotient determines $D'$ up to sign, even though the list itself can be ambiguous. Apply [the height extraction](Midpoints.md#pay-for-the-height-actually-used) with $m\sim k$ to obtain (1). The [single-budget transfer](Midpoints.md#a-single-budget-of-distinct-radicals) is pointwise because each pair uses its own $P$ for both the bin width and the radical estimate.
