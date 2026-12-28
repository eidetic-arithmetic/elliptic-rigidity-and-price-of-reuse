# Removing constant slack except at simultaneous congruences

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Support separation](Separation.md)

## From a shell to a common budget

Write $A+B=C$, $0<A\le B$, $\gcd(A,B)=1$, $q=\operatorname{rad}(ABC)$, $H\le C<2H$, $T=\log H\ge3$, $q\le KC$ for fixed $K\ge1$. Let $R\ge2$ be an integer. Discard for now only the simultaneous conditions
$$
 A/C<1/R,\qquad \operatorname{lcm}(1,\ldots,R)\mid A. \tag{1}
$$
Write $E_3(Y)$ for the [original population](README.md) on the three standard marks. The count outside (1) is at most
$$
 O_K(R^7T)\left(1+\max_{2\le Y\le\exp(c_K R^3 T)} E_3(Y)\right). \tag{2}
$$
In particular assuming the original upper half for three marks, the log count outside (1) is $\le T^{1/2+o(1)}$ for **any** $R=T^{o(1)}$. No assumption on populations with slack enters the right side.

## Buying a strict margin

Take a signed sum $s+t+u=0$ from a primitive triple of height $L$ and radical $Q$. If $p\nmid st$ and $|u|\ge L/D$, take $k$ minimal with $p^{k-1}\ge 2D Q_*$ where $Q_*\ge1$ is a known upper bound for $Q/L$. Set $m=\varphi(p^k)$. This is even and $m\le 2p^2 D Q_*$. Form the new triple from $s^m,t^m$ and their absolute difference. Exclude equal absolute values, which here imply the unit triple. Its height is $L'=\max(|s|,|t|)^m$. The integer $J=(s^m-t^m)/(s+t)$ satisfies
$$
 Q'\le Q |J|/p^{k-1},\qquad Q'/L'\le D Q_*/p^{k-1}\le1/2.
$$
If $p\nmid u$, Euler gives $p^k\mid J$, saving at least $k-1$ powers after taking radicals. Otherwise $p$ is already paid and $p^{k-1}\mid J$ by lifting the exponent for $s,-t$ (for two, the even-exponent formula gives at least $v_2(m)$). Finally $|J|\le L'/|u|$.

If $A/C\ge1/R$ use the two odd terms, $p=2,D=R,Q_*=K$. If any $p\le R$ misses $A$, choose $A$ and one other unit at $p$, leaving a term of size at least $C/2$. Use $D=2,Q_*=K$.

## Converting an exact power into a unit

Otherwise failure of the divisibility in (1) gives a prime $p$ with $a=p^{v_p(A)}\ge2$ and $pa\le R$. Write $x=A/a$, $n=a+1$. Use
$$
 U=n^n x^a B,\qquad V=C^n,\qquad V-U=(C-nx)^2 G(C,x).
$$
Here $G$ is integral by monic division since $C^n-n^nx^a(C-ax)$ and its derivative in $C$ vanish at $nx$. We have $C-nx\ge C/4$ and $0<U<V$ by strict convexity of $C^n$ above its tangent at $nx$. Thus $0<G\le16 C^{n-2}$. After reducing the triple the height is $L=V/g$, $g=\gcd(U,V)$. Since $\gcd(C,xB)=1$, every prime of $g$ divides $n$. Also $\gcd(C,C-nx)\mid n$. We need to account for $g$ before using the radical estimate.

Put $d=\gcd(n,C)$, so $g=d^n$. In fact
$$
 (V-U)/g=((C-nx)/d)^2 G_0,\qquad 0<G_0\le16(C/d)^{n-2}
$$
with $G_0$ integral. To see this put $y=C/d$, $z=nx/d$. The left hand side is
$y^n-nz^{n-1}y+(n-1)z^n$, divisible by $(y-z)^2$. Thus the reduced radical satisfies
$$
 Q\le n q\,(C/d)\,16(C/d)^{n-2},\qquad Q/L\le16Knd.
$$
Both $U/g,V/g$ are units at $p$. The remaining term is at least $L/8$ since
$$
 U/V\le (a+1)(1+1/a)^a/2^{a+1}\le7/8.
$$
Indeed $t^a(1-t)$ increases up to $1/2$ on that interval, and the last estimate follows directly for $a=2$ and from $(1+1/a)^a<e$ for $a\ge3$. Apply the strict margin step with $D=8,Q_*=16Kn^2$. The total degree is $nm\ll_K n^3 p^2\ll_K R^3$ since $pa\le R$.

In all cases $\log L'\ll_K R^3T$. There are $O(R)$ choices of prime and exact power together, since the power determines its prime, and boundedly many sign and ordering choices. The exponents are fixed by these choices and the indicated uniform bounds. Each resulting rational map has degree $O_K(R^3)$, hence at most that many preimages of an ordered ratio. This also accounts for any discarded unit outputs before powering. For $2^i\le L'<2^{i+1}$ use the common budget $Y=2^i$ since $Q'\le L'/2$. Summing proves (2).

