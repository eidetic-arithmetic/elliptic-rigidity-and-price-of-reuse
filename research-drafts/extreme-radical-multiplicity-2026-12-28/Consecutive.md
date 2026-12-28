# Exact decoding from two consecutive power supports

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [One moving layer](Progressions.md) · [Growing Chebyshev tests](Growing.md)

## Keep the budget in the intersection

For every positive primitive sum $A+B=C$, $A\le B$, put
$$
 Q_i=\operatorname{rad}\big(A^i C^i(C^i-A^i)\big),\quad
 F_i=(C^i-A^i)/B,\quad q=Q_1.
$$
These are **full** radicals rather than the order-three exceptions $W_i$. For arbitrary positive $u,v$,
$$
 \gcd(Q_u,Q_v)=Q_{\gcd(u,v)}.
$$
Indeed primes of $AC$ persist, and at other primes membership means that the order of $C/A$ divides the index. In particular the sharp radical test becomes exactly $\gcd(Q_m,Q_{m+1})\le Y$.

Here is a two-sided count requiring no gap hypothesis. Use any subset of the input height range $H\le C<2H$, for example the height side of [a sharp test](Shears.md#the-height-of-the-largest-mark), **before** imposing any radical constraint. At any growing $m=m(H)$, form the bipartite graph of all occupied pairs $(Q_m,Q_{m+1})$ from this range, one edge per distinct pair. It has bounded maximum degree on both sides. The number of input points passing the budget is within an absolute factor of the number of edges whose endpoints have gcd at most $Y$.

To prove this, the bounded-fibre argument of [Progressions](Progressions.md#why-a-single-support-suffices) works for the full radical at **every** growing integer degree $i$, without primality. The output has height $C^i$ and radical $\le2C^{i+2}$. Equality of full radicals forces log overlap $(1-o(1))i\log H$ by the marked-line bound. The fixed exceptional polynomial on pairs of outputs therefore bounds each fibre as there. This gives both the degree and multiplicity conclusions. In particular, even if one counts only a matching of admissible edges of maximum size, the comparison still holds by greedy selection.

## When two supports actually determine both summands

Use the shell, cutoff $R$, fixed $K,\tau$ and discard exponent $(1+2\delta)\nu_\tau$ of [Growing](Growing.md#four-powers-of-the-cutoff). With this same discard allowance one may require, simultaneously for all $i\le R^2$ whose prime factors are at most $R$,
$$
 Q_i=q F_i. \tag{1}
$$
In fact $F_i$ misses $AC$ and at primes of $B$ reduces to $i A^{i-1}$. All primes of $i$ divide $A$, so $F_i$ is coprime to $ABC$ and all of its primes exceed $R$. If any occurs repeatedly then
$$
 Q_i/C^i=(q/C)\,\frac{1-t^i}{1-t}\,\frac{\operatorname{rad}F_i}{F_i}
 \le2K/R,\qquad t=A/C.
$$
This reaches $\tau$ for large $R$. The same polynomial sum of map degrees and output shells as in Growing covers the discarded points. This proves (1).

There are consecutive indices at the **quadratic** scale in (1). Put $k=R-1$, $m=k^2-1=(k-1)(k+1)$ and $m+1=k^2$. Given just the two squarefree integers $Q_m,Q_{m+1}$, first divide each by their gcd $q$. The results $F_m,F_{m+1}$ determine $A,C$ uniquely, with no choice of a partition of primes. Indeed write $S_i(t)=1+t+\cdots+t^{i-1}$. Then
$$
 \frac{F_{m+1}^{m-1}}{F_m^m}=\frac{S_{m+1}(t)^{m-1}}{S_m(t)^m}.
$$
The right side is strictly decreasing on $0<t<1$ for $m\ge2$. Put $x=-\log t>0$. The logarithmic derivative in $x$ is
$$
 (m-1)g(m+1)-m g(m)+g(1),\qquad g(y)=\frac y{e^{xy}-1}.
$$
This is positive by strict convexity since $m$ is the weighted mean of $m+1$ and $1$ with weights $m-1,1$. For $z=xy>0$ the sign of $g''(y)$ is the sign of $(z-2)e^z+z+2$, positive since it and its derivative vanish at zero and its second derivative is $ze^z$. Now $C=(F_m/S_m(t))^{1/(m-1)}$ and $A=tC$.

## A determinant test on longer strings

For $2\le i<R$, (1) also forces
$$
 Q_i^2-Q_{i-1}Q_{i+1}=q^2(AC)^{i-1},\qquad
 Q_{i+1}=(A+C)Q_i-AC Q_{i-1}.
$$
These follow by expanding the two geometric powers. Thus the successive determinants form an exact geometric progression even though every entry in the sequence is squarefree. Four consecutive supports give both recurrence coefficients by division. The two-support argument reaches the same uniqueness conclusion without intervening indices.

The graph statement distinguishes the actual count from a tempting relaxation. Arbitrarily matching the two sets of support integers discards the same-input condition. The bounded-degree graph can have order $H^2$ edges before the gcd test. It remains to bound the edges passing that test, or to bound the squarefree recurrence strings on the possible excess over the strict-margin population.
