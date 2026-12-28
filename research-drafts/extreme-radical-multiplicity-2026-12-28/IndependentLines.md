# One starting line per hit, even through unbounded chains

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance, Astra and Sol proof work and Luna searches

[Guide](README.md) · [Moving groups](MovingGroups.md) · [Sharp reduction](Sharp.md) · [Earlier tree bound](Generations.md)

## Exact separation at the full exponent

Use sorted primitive $A+B=C$, $x=A/C$, $h(x)=\log C$,
$$
 q(x)=\operatorname{rad}(ABC),\qquad W(x)=\prod_{3\nmid v_p(ABC)}p .
$$
Call $q(x)\le C$ a hit. We allow different budgets along a chain. Fix a group size bound $k\ge2$, pair degree bound $d$, height ratio bound $K\ge1$ and $\alpha>0$. Use [the connections in Moving groups](MovingGroups.md#a-count-with-moving-equations) for ABC, measuring all thresholds at $U=\max h(x_i)$ in a group, with $\min h(x_i)\ge U/K$. Keep the determinant test on ternary connections. Each group can choose its own auxiliary hits, operations and rational coefficients of log height at most $B$.

There are constants $\eta>0$, $M,U_0$ depending only on these fixed data with the following property. Join two distinct hits $x,y$ whenever they belong to such a connected group of at most $k$ hits and
$$
 U\ge U_0,\qquad M(1+B)\le \max(\log W(x),\log W(y))\le\eta U.        \tag{1}
$$
There is **no cube condition on the auxiliary hits**. Take components using arbitrarily long finite paths of these joins, without global height comparison. Then for every fixed $\beta>0$ and all sufficiently large $Y$, each component contains **at most one** sorted sum at
$$
             q\le Y\le C,\qquad \log W\ge\beta\log Y.             \tag{2}
$$
One may even admit all the elliptic dependencies of nontorsion lifts defined below as additional joins.

For the application take any sufficiently large fixed $n=4^j$ and the entire population
$$
 q\le Y\le C,\qquad C^{1/(2n)}\le W\le C^{3/(2n)}.                \tag{3}
$$
Choose $3/(2n)<\eta$ and use $\beta=1/(2n)$. For two band members at comparable scales (1) allows $B$ up to a sufficiently small fixed positive fraction of $U$. At the same budget every two different band members lie in different components. For instance every irreducible trilinear relation touching this band passes the determinant test if we fix $\alpha<1/(3K)$ first and take $n$ sufficiently large. Indeed each individual log radical is at most $h/3+\log W$, hence at least $h/3-2\log W-o(h)$ by subtracting the other two bounds from $\log q=h+o(h)$.

The [sharp comparison (1)](Sharp.md#the-restricted-counting-problem) with $\theta=1/2$ counts distinct $W$ in a subset of (3) and retains the unrestricted limsup exponent. Thus the number of components meeting (3) has **exactly the unrestricted exponent**. There is no thinning of (3) and paths can leave the budget. Any supply reaching these hits by walking along the joins needs a different starting component for each. This is a necessary number of starts. The upper bound on their total remains open.

## Why a moving group becomes fixed

We prove the stronger local assertion that under (1) the indicated real elliptic lifts are nontorsion and rationally dependent modulo torsion. Suppose this fails for $\eta=1/j$, $M=U_0=j$ with $j\to\infty$. Orient the pair so $x$ has larger $W$. Then $B=o(U)$ and $\log W(x)/(1+B)\to\infty$.

Apply the [moving determinant and curve proof](MovingGroups.md#why-a-moving-determinant-has-to-be-paid-for) with individual log heights $h_i\asymp U$ and $\log q_i=h_i+o(U)$ by the marked-line inequality. In its pair estimate (2) replace $2T$ by $h_i+h_j$. In the relative curve step use $h_i=a_i t+o(U)$ with $a_i=\deg f_i$ and $t\asymp U$ on the chosen subsequence. Each reduced marking $D_i$ has degree $a_i+2-2g$ by the same Riemann–Hurwitz comparison. Every union of markings has truncated count equal to its height plus $(2g-2)t+o(U)$, using one member to start the upper bound. In particular **each horizontal point of a marking absent from some other marking pays its full truncated height**. Subtract the count of the other marking from that of their union and use the height upper bound on each remaining orbit. We count whole horizontal prime divisors with their geometric degrees.

For either indicated coordinate write $v_p=v_p(ABC)$. Then
$$
 \sum_{\substack{p\mid ABC\\v_p\ne3}}v_p\log p=o(U).                 \tag{4}
$$
Indeed subtract $3(\log q-\log W)$ from $\log(ABC)\le3h$. The remainder consists of all depths on $W$ and the excess above three elsewhere. For multiples of three greater than three, full depth costs at most twice that excess. Thus even with depths the omitted model primes of log product $O(1+B)$ cost $o(U)$.

For a horizontal prime $E$ in $D_x$ of degree $e$ and multiplicity $m$ in the full pullback, the depth in $ABC$ at good contacts is $m$ times the contact depth. The ordinary finite contact sum on $E$ is at most $et+o(U)$ by relative height comparison. All bounds saturate, since the sum with multiplicities is $\log(ABC)+o(U)=3a_x t+o(U)$ and $\sum me=3a_x$. By (4) necessarily $m=1$ or $3$, and the truncated count on $E$ is
$$
                       (m/3)et+o(U).                              \tag{5}
$$
Only depths three in $ABC$ matter and these have contact depth $3/m$. The same argument applies to $y$.

In genus one all $m=3$ since $\deg D_x=a_x$. At every good prime all depths are then divisible by three. This forces $\log W(x)=O(1+B)$, a contradiction. Here the good primes come from the fixed model in the subsequence argument, with primes of reduction outside its good base open charged as in [Moving groups (2)](MovingGroups.md#why-a-moving-determinant-has-to-be-paid-for).

In genus zero $\deg D_x=a_x+2$, so exactly three geometric points have $m=1$. By (5) all three belong to **every** marking. The simple triple for $y$ is identical, since the intrinsic truncated count on each common component is independent of the projection. Over the algebraic closure of the parameter function field put the three points at $0,1,\infty$. Every projection is now constant in the parameters. Indeed it is a cover of fixed degree branched only over the three marks, with finitely many possibilities up to source isomorphism by the permutation description of such covers. Three specified preimages fix that isomorphism up to finitely many choices. Compare [All multipliers](AllMultipliers.md#rigidity-on-the-generic-fibre).

Thus the joint image is a fixed geometric curve. Its defining equations hold on our tuples. The parametrization is birational onto this joint image since the coordinates generate the function field over the parameters, also on a geometric generic fibre component by restricting the birational model to its isomorphism open. Infinitely many rational tuples force the fixed image to descend to $\mathbb Q$. Its normalization is a rational line with rational projections. Some two projections alone might generate a smaller field.

## The elliptic line

Use the fixed curve and real lift of [Twist rigidity](TwistRigidity.md#why-no-small-parameter-family-captures-the-lifts)
$$
 E:\ v^2=u^3+1,\qquad \pi=(v+1)/2,\qquad
 P_x=(\sqrt[3]{-4x(1-x)},\,2x-1).
$$
Write $\zeta$ for a primitive cube root of unity and $[\zeta](u,v)=(\zeta u,v)$. On the fixed source line the divisors of $-4f_i(1-f_i)$ for $i=x,y$ agree modulo three. Their only nonzero orders modulo three are one at the same simple triple, since $-2\equiv1$ there as well. Over $\overline{\mathbb Q}$ their ratio is a cube by degree-zero principality on the line. Adjoin one cube root to the source function field. The smooth cover is connected, cyclic of degree three and has genus one by Riemann–Hurwitz. It carries both maps to $E$, intertwining the same deck generator with $[\zeta]$.

With a ramification point as origin the two maps are isogenies followed by translations by $[\zeta]$-fixed torsion points. The isogenies are proportional over $\operatorname{End}^0(E)=\mathbb Q(\zeta)$ by composition with a dual. Evaluate on a lift of a tuple and absorb independent rotations into the scalars. This gives
$$
                 P_x=\lambda P_y \quad\text{in }
 E(\overline{\mathbb Q})\otimes_{\mathbb Z}\mathbb Q,\qquad
                 0\ne\lambda\in\mathbb Q(\zeta).
$$
The points are nontorsion at these heights by Northcott in bounded degree. Complex conjugation fixes both real lifts. Thus $\lambda=\bar\lambda$, since a nonzero endomorphism is invertible up to isogeny. This proves rational dependence and contradicts the failures. The sequential choice supplies fixed constants in (1).

## Spacing along the entire line

Rational dependence modulo torsion of nontorsion lifts is an equivalence relation. Over $K_0=\mathbb Q(\zeta)$ the Galois action on a lift is by a cubic character. Rational dependence forces the characters to coincide, since distinct rotations cannot agree on a nontorsion point even modulo torsion. Thus all the points on the line lie over the same extension of $K_0$ of degree at most three. Their $W$ agree away from two by $u(P_x)^3=-4AB/C^2$. Indeed quotients of the nonzero $u$-coordinates are fixed over $K_0$, and a rational cube in this quadratic extension is already a rational cube over $\mathbb Q$.

Choose signs so two lifts point the same way in the real canonical height space modulo torsion. Their signed difference $R$ transforms by the same character. If $R$ is the origin or $u(R)=0$, the sorted sums are identical. Indeed these three points are exactly the fixed points of $[\zeta]$. Translation by any of them and negation descend through $\pi$ to projectivities permuting the three marks. Otherwise $u(R)^3$ is rational since it is real and belongs to $K_0$, and its ratio to $u(P_x)^3$ is again a rational cube. Consequently
$$
 \log W(x)-\log 2\le 2h(u(R)^3)=12\widehat h(R)+O(1)
$$
by the degree-two coordinate height formula. This includes torsion when the coordinate is nonzero. For distinct sorted sums on one line we obtain
$$
 \left|\sqrt{\widehat h(P_x)}-\sqrt{\widehat h(P_y)}\right|^2
 \ge (\log W(x)-O(1))/12 .                                      \tag{6}
$$
Now $\widehat h(P_x)=h(x)/3+O(1)$. At (2) all log heights are $T+o(T)$ for $T=\log Y$, so (6) is impossible for distinct members. This proves the component assertion with no charge for path length.

More generally the line supplies $O(1+\sqrt{H/(1+\log W)})$ sorted hits of log height at most $H\ge1$, using any one member's $W$. For bounded $W$ use uniform bounded-degree torsion and uniform separation of nontorsion differences by Northcott on the fixed curve. No generator or common list of multipliers is needed.

In particular the [degree-four step in Sharp](Sharp.md#a-map-that-pays-for-its-own-change-in-height) actually walks along such a line. Duplication gives $\pi(2P_x)=(x-1)(x+1)^3/(2x-1)^3$. Translation by $(0,1)$ then acts on the quotient by $t\mapsto(t-1)/t$, giving precisely $x(2-x)^3/((1-x)(1+x)^3)$. Use these identities off the poles. Sorting changes the lift at most by sign and translation by a deck-fixed point on the real locus.

## A second check at equal degrees

If $h(x)/h(y)\to1$ in the local proof, the fixed projections have equal degree. Put $\Omega=(dt)^3/(t^2(1-t)^2)$. Both pullbacks have poles of order two at the common simple triple and no other zeros or poles. Their quotient is a rational constant of modulus one by integrating the finite area density $|\Omega|^{2/3}$ and using equality of degrees, hence a sign. The transpositions $t\mapsto1-t$ and $t\mapsto1/t$ negate $\Omega$. Permute marks to match the sign and the images at one simple point, and send that common value to zero in both maps. Equality of pullbacks gives equal linear terms $Au$ there in a local coordinate $u$. A first difference $cu^l$, $l\ge2$, would give relative change $(3l-2)c u^{l-1}/A$ to first order, impossible. The maps agree up to the mark permutations.

## What is left to count

The cubic lifts serve a different purpose from the Legendre curves in [Three](Three.md). The latter give the exact multiplicity at one radical. Here the [quartic comparison](Quartic.md#a-single-integer-per-triple) and (3) transfer the **exponent**, with a change of budget, to a count of distinct starting lines. They do not identify individual quartic parameters with lines at the original budget. Applying the sharp maps to the random-support or balanced examples already gives half-exponent families requiring separate starts. Even an unlimited chain argument of the stated kind cannot supply the missing count. An upper bound on the number of different lines meeting (3), or a construction above the half exponent on those lines, remains open.
