# More distinct ABC hits from the same short intervals

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Earlier logistic construction](Logistic.md) · [Sharp quartic test](Quartic.md)

## A larger unconditional lower bound

Put
$$
 d_0=\pi^{-1/2},\qquad h_0=\tfrac12\log(2\pi e),\qquad
 \lambda=e^{1-h_0}\sqrt{1-3/(2\pi)},\qquad
 C_*=\frac4{\sqrt{\lambda d_0}}=7.723069\ldots .
$$
For the distinct quartic radicals $N(Y)$ and the distinct marked-line radicals $E_D^{\rm rad}(Y)$ of [Logistic (1)](Logistic.md#two-improved-lower-bounds), with $b=|D|-2$,
$$
 \limsup_{Y\to\infty}\frac{\log(2+N(Y))\log\log Y}{\sqrt{\log Y}}
 \ge C_*/2,\qquad
 \limsup_{Y\to\infty}\frac{\log(2+E_D^{\rm rad}(Y))\log\log Y}{\sqrt{\log Y}}
 \ge C_*/\sqrt b. \tag{1}
$$
The previous numerator was $4\sqrt e=6.59488\ldots$, optimal for [one entropy score](Mean.md#a-sharp-count-even-with-cancellation). Here we keep the quotients across **all** occupied bins. The collision cost depends on their heights. The exponent remains one half.

## A random pair sharing a bin

For a large real $z$ use the $k$ odd primes up to $z$, their product $P$, and $\sigma=\lambda z\log z$. Independently round standard normal variables to the nearest multiples $X_p$ of $t_p=(\log p)/\sigma$. First condition each normal on absolute value at most $\log z$. Thus
$$
 u(X)=\exp(\sigma\sum X_p)
$$
is a positive rational with integer prime exponents. Write $H$ for entropy in nats. We have
$$
 H(X)=\sum_p(h_0-\log t_p)+o(k),\quad
 \mathbb E X_p^2=1+o(1)
$$
uniformly in the individual estimates. Indeed replacing the truncated density by its bin averages changes differential entropy by $o(1)$ uniformly. On interior bins the oscillation of log density is $O(t_p\log z)$, and the two end bins have vanishing entropy contribution by the Gaussian tail and $|\log t_p|=O(\log z)$. Truncation changes the unrounded entropy and second moment by $o(1)$.

Let $B$ index the interval of width $e^{-\sqrt k}/P$ containing $\log u(X)$ in a regular partition. Its entropy is at most $\log P+o(k)$ since the range is polynomial in $z$. Draw $X'$ independently from the same conditional law given $B$. Put
$$
 D'=X-X',\quad M=(X+X')/2,\qquad d=\frac1{2k}\sum_p\mathbb E|D'_p|.
$$
Then $0\le d\le d_0+o(1)$. Indeed conditional independent draws have mean absolute difference at most that of unconditional independent draws. Integrate $2F(1-F)$ for the conditional distribution function and use concavity. The independent normal difference has mean absolute value $2/\sqrt\pi$, and truncation and rounding cost $o(1)$ in mean absolute error.

## A collision reveals information about the midpoint

For independent copies $U,V$ with finite variance,
$$
 (\mathbb E|U-V|)^2\le\tfrac43\operatorname{Var}(U).
$$
Indeed for the quantile function $Q$ the mean absolute difference is $2\int_0^1(2s-1)Q(s)\,ds$. Subtract the mean and use Cauchy–Schwarz. Apply this inside each bin, then average and use Jensen across bins and coordinates. Since $\mathbb E((D'_p)^2\mid B)=2\operatorname{Var}(X_p\mid B)$,
$$
 \frac1k\sum_p \mathbb E M_p^2
 =\frac1k\sum_p\left(\mathbb E X_p^2-\tfrac14\mathbb E(D'_p)^2\right)
 \le 1-\tfrac32 d^2+o(1).
$$
Given $D'$, each midpoint coordinate lies on a translate of the **original** mesh $t_p$. Add independent uniform noise of width $t_p$ centered at zero in each coordinate. Conditional differential entropy is exactly $H(M\mid D')+\sum\log t_p$. Removing the conditioning and using the Gaussian entropy bound with the average second moment gives
$$
 H(M\mid D')\le\sum_p(h_0-\log t_p)+\tfrac k2\log(1-3d^2/2)+o(k).
$$
A half-mesh would lose $k\log2$ here. The difference specifies the parity.

The pair has entropy $2H(X)-H(B)$ because the bin is determined by either draw. Passing bijectively to difference and midpoint now gives
$$
 H(D')\ge k\left(1+\log\lambda+h_0-\tfrac12\log(1-3d^2/2)-o(1)\right). \tag{2}
$$
We used $k\sim z/\log z$, $\log P=k(\log z-1+o(1))$ and $\sum\log\log p=k(\log\log z+o(1))$ by the prime number theorem.

## Pay for the height actually used

Let $g(d)$ be the expression in parentheses without the error. On $0\le d\le d_0$,
$$
 g(d)\ge 2\sqrt{d/d_0}.
$$
Indeed $g(d_0)=2$, $d_0g'(d_0)=3/(2\pi-3)<1$, and $g(d)-2\sqrt{d/d_0}$ is convex and decreasing there. Continuity handles the $o(1)$ perturbation of the endpoint.

Write the quotient or its inverse as $s/r\ge1$ in lowest terms. Unique factorization loses at most one bit in this orientation. Its log height $L=\log s$ satisfies
$$
 \mathbb E L=\sigma k d+o(1),\qquad
 1-r/s\le e^{-\sqrt k}/P,\qquad \operatorname{rad}(rs)\mid P .
$$
The first identity follows by adding the absolute log quotient to the weighted absolute exponent sum and halving. Group by $j=\lfloor L\rfloor$, with $N_j$ different oriented quotients in a group. The number of groups is polynomial in $z$. Therefore
$$
 H(D')\le O(\log z)+\mathbb E\log N_j.
$$
For every fixed $\xi>0$ there must be groups with $j\to\infty$ and
$$
 \log N_j\ge(C_*-\xi)\frac{\sqrt j}{\log j}. \tag{3}
$$
Otherwise pass to a subsequence with $d\to d_*\in[0,d_0]$ along which every sufficiently large group violates (3). Groups below a fixed cutoff contribute $O(1)$. Those up to $z^2/\log^2 z$ then contribute $o(k)$ by monotonicity beyond $e^2$. Above that threshold $\log j\ge(2-o(1))\log z$. By Jensen the limsup of $H(D')/k$ is at most $(C_*-\xi)\sqrt{\lambda d_*}/2$. This contradicts (2) if $d_*>0$, and also at zero since $g(0)>0$. The argument works for every fixed lower cutoff and all sufficiently large $z$.

## A single budget of distinct radicals

In a group from (3) remove equality. For $Y=\lfloor e^{4j}/16\rfloor$ all three heights exceed $Y$ and
$$
 \operatorname{rad}(rs(s^4-r^4))\le4s^4 e^{-\sqrt k}\le Y
$$
eventually. The [three-witness theorem](Three.md#every-triple-and-a-large-supply) makes these radicals distinct. For general $D$ the input sum $r+(s-r)=s$ has radical at most $s e^{-\sqrt k}$. Use the fixed projectivity and bounded list argument of [Logistic](Logistic.md#turning-the-mean-into-distinct-radicals) with the shell factor $e$ in place of two and $Y=\lfloor c_D e^{bj}\rfloor$ for sufficiently small fixed $c_D>0$. This proves (1) by letting $\xi$ decrease to zero. The same substitution into [OrderMass](OrderMass.md#match-the-growing-modulus-to-the-actual-budget) gives $C_*$ in units $\sqrt U/\log U$ there. Indeed $j=O(z^2\log z)$, so $\sqrt k\gg\log j$ more than pays for the degree $j^{o(1)}$, and the narrow shell subdivision loses $O(\log j)$ in log count.
