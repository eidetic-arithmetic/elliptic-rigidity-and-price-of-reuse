# A growing family with an exact radical formula

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [The fixed-map obstruction](Pencil.md#an-obstruction-for-every-fixed-rational-substitution)

## Four powers of the cutoff

Use [Pencil's shell](Pencil.md#the-comparison-population), $q\le KC$, $T=\log H$, $R=\lfloor T^\delta\rfloor$ with $0<\delta<1/2$, and $0<\tau<1$. At the same discard exponent $(1+2\delta)\nu_\tau$ we can require
$$
 \boxed{A/C < 1/(16 R^4).}
$$
More generally replace 16 by any fixed positive constant. The [old comparison](Cusp.md#a-stronger-simultaneous-condition) required $A/C<1/(16R)$ and $P_R^R\mid A$. Keep the divisibility and all the squarefree tests of Pencil.

A new simultaneous test holds for every positive $m\le R^2$ all of whose prime factors are at most $R$. Write $U_i$ for the Chebyshev polynomial of the second kind, with $U_0=1,U_1=2x$ and $U_{i+1}=2xU_i-U_{i-1}$. Then
$$
 D_m=\frac{C^{m-1}}{m}\,U_{m-1}(1-2A/C)
$$
is a positive squarefree integer coprime to $ABC$. For any two such indices
$$
 \gcd(D_m,D_n)=D_{\gcd(m,n)}.
$$
Thus the tests go through degrees of order $R^2$, including all products of two integers up to $R$. The normalization by the index is essential.

## Exact transport at growing degree

Write $t=A/C$, $\theta=\arcsin\sqrt t$. Use the integer polynomial
$$
 f_m(t)=\sin^2(m\theta)=\tfrac12(1-T_m(1-2t)),
$$
with $T_m$ the first-kind Chebyshev polynomial. Its leading coefficient is $(-4)^{m-1}$ and integrality follows from the recurrence for $T_m$ reduced modulo two after substituting $1-2t$. Since $C$ is odd the triple $X=C^m f_m(t),Y=C^m-X,C^m$ is primitive. The identity
$$
 XY=AB\left(C^{m-1}U_{m-1}(1-2t)\right)^2
$$
also shows neither summand vanishes, by primitivity and $C>1$.

Write $E_m=mD_m$. At every $p\le R$, $E_m\equiv mC^{m-1}\pmod{p^R}$ by $U_{m-1}(1)=m$. For large $R$, $v_p(m)<R$ throughout the range, so $D_m$ is integral and misses these primes. At any larger prime dividing $AB$, use $U_{m-1}(\pm1)=(\pm1)^{m-1}m$. At a prime of $C$ use $E_m\equiv(-4A)^{m-1}\pmod p$ by the leading coefficient. Thus $D_m$ is coprime to $ABC$, and the new radical $q_m$ satisfies the exact identities
$$
 q_m=q\operatorname{rad}|D_m|,\qquad
 \frac{q_m}{C^m}=\frac qC
 \frac{|\sin(2m\theta)|}{m\sin(2\theta)}
 \frac{\operatorname{rad}|D_m|}{|D_m|}. \tag{1}
$$
The proof also works for larger smooth $m$ whenever $\max_p v_p(m)<R$.

The middle factor is at most one by the geometric sum, and at most $1/(m\sqrt{2t})$ since $t\le1/2$. Hence a single power of two $m$ between $4(K/\tau)R^2$ and $8(K/\tau)R^2$ sends every $t\ge1/(16 R^4)$ to ratio at most $\tau$. For any other fixed constant in the statement enlarge the multiplier accordingly. Among the indices through $R^2$, a repeated prime in $D_m$ is greater than $R$ and gives ratio at most $K/R$. Each test uses a map of degree $m$, with at most $2m$ preimages after ordering and output log height $O_{K,\tau}(R^2 T)$. Summing over polynomially many tests and dyadic shells proves the discard bound, exactly as in Pencil. On the retained small interval $2m\theta<\pi$ for $m\le R^2$, giving positivity.

For $p\mid D_m$ we have $p>R$ and $p\nmid ABC$. In the quadratic splitting field over $\mathbb F_p$ choose $z$ with $z+z^{-1}=2(1-2t)$. Then $z\ne\pm1$ and $p\mid D_m$ precisely when $z^{2m}=1$. The order of $z^2$ divides both indices exactly when it divides their gcd. Squarefreeness proves the stated identity.

## Recovering the input from three occupied supports

Take $m$ a power of two with $4m\le R^2$. For the triple at index $i$ write $W_i$ for the product of primes with valuation in the product of the three readings not divisible by three. Let $W_i^*$ denote its odd part. On the retained set
$$
 W_i^*=W_1^* D_i\quad(i=m,2m,4m).
$$
Indeed $XY C^i=AB C^i i^2 D_i^2$ at index $i$. The odd original valuations on $A,B$ persist and those on $C$ are multiplied by a unit modulo three. Every new prime has order two.

The three support integers alone determine the source. Put
$$
 d=W_{2m}^*/W_m^*,\qquad e=W_{4m}^*/W_{2m}^*.
$$
By double angles $d=C^m\cos(2m\theta)$ and $e=2d^2-C^{2m}$. Hence $C=(2d^2-e)^{1/(2m)}$ and $t$ is unique by monotonicity of cosine on the indicated interval. Both quotients are squarefree and relatively prime by the divisibility identity and squarefreeness of $D_{4m}$. This construction uses only prime supports, without the exponents or the assignment of their primes to the three readings.

Taking $m$ comparable to $R^2/4$ gives a growing family even on the surviving points. For a subpopulation of exponent $\lambda>(1+2\delta)\nu_\tau$ the number of these distinct triples of supports still has exponent $\lambda$ in input height. The forward count uses the original shell, not a common budget for all three outputs. The unresolved step is counting which pairs $(d,e)$ can occur, subject in particular to the high perfect power $2d^2-e$ and the original radical constraint.
