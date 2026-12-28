# Mixing distinct cubic twists at the radical threshold

**Jason Gray and Nick Etz** · Research notes with OpenAI ChatGPT and Luna assistance

[Guide](README.md) · [The exact common budget](Shears.md) · [Sparse equations](TwoPowers.md)

## A radical law for moving equations

Take a sequence with $T\to\infty$, and at each stage $k$ primitive positive sums $A_i+B_i=C_i$, where $k$ is fixed. Write $v_i=(A_i,C_i)$, $x_i=A_i/C_i$, and assume
$$
 \log C_i=(1+o(1))T,\qquad
 W_i=\prod_{3\nmid v_p(A_iB_iC_i)}p,\qquad \log W_i=o(T).           \tag{1}
$$
Require the $A_iB_iC_i$ to be **pairwise distinct modulo rational cubes**. Distinct $W_i$ suffice. No independence of the whole list in the cube class group is needed. We use $h$ for absolute logarithmic height.

Let $F$ be a nonzero primitive squarefree integer form, multihomogeneous of bounded degrees $d_i$ in the pairs, with log maximum coefficient $o(T)$. Allow it to vary with the tuple. Write $b_i$ for the number of the factors $A_i,C_i,C_i-A_i$ dividing the form as a polynomial. Then eventually $F(v)\ne0$ and
$$
  \log\operatorname{rad}|F(v)|=
  \left(\sum_i(d_i-2b_i/3)+o(1)\right)T.                       \tag{2}
$$
The radical of the value of **every** such unmarked form has the full log size allowed by its degrees. This includes forms selected in response to the population, even differences of products. The error assertion is sequential, with no explicit rate.

## Why no small parameter family captures the lifts

Use the fixed elliptic curve $E:y^2=z^3+1$, the degree-three map $\pi=(y+1)/2$ and the points
$$
 P_i=(\sqrt[3]{-4x_i(1-x_i)},2x_i-1).
$$
The cover has index three above each mark and is étale elsewhere. Over $K=\mathbb Q(\zeta_3)$ the Galois group acts on $P_i$ by a cubic character with values in the automorphisms $[\zeta_3]:(z,y)\mapsto(\zeta_3 z,y)$. These characters are distinct. Indeed the radicands are $-4A_i B_i C_i/C_i^3$, and a rational noncube cannot become a cube over a quadratic field. The field of the tuple over $K$ has degree at most $3^k$ and is unramified outside primes over $6\prod W_i$. By the [bounded-degree different bound](Orders.md#a-counting-lemma-for-the-lifts) its log root discriminant is $o(T)$, still true after any **fixed** finite extension of the constants.

All endomorphisms of $E$ are defined over $K$ and commute with the automorphism (the CM ring is $\mathbb Z[\zeta_3]$). For any two different indices and any fixed endomorphisms the images are orthogonal in the canonical height pairing. Apply a Galois element distinguishing the characters and cancel the common isometry. The pairing then agrees with its two rotations in one entry. Their sum with the original pairing is zero by $1+\zeta_3+\zeta_3^2=0$. Since $\pi$ has pole divisor $3[O]$, $\widehat h(P_i)=h(x_i)/3+O(1)$. Thus for **every fixed nonzero row** $u:E^k\to E$,
$$
       \widehat h(u(P))=\sum_{u_i\ne0}\deg(u_i)\widehat h(P_i)\gg_u T.       \tag{3}
$$

Adjoin any fixed-length tuple $c$ of rational parameters of height $o(T)$. On any infinite subsequence choose a further one with irreducible closure of $(c,P)$ over $\overline{\mathbb Q}$ of minimum possible dimension. This sequence is generic, meaning every fixed proper closed subset of the closure contains only finitely many of its terms. Let $S$ be a smooth projective resolution of the parameter closure. Lifting on a dense open preserves the $o(T)$ bound for an ample height, by the rational map height bound. We claim the resulting closure is **all** of $S\times E^k$.

Otherwise take a geometric generic fibre component and its connected translation stabilizer $H\subsetneq E^k$. This is a constant abelian subvariety. Indeed Poincaré reducibility realizes it as the image of an endomorphism, and homomorphisms between constant abelian varieties are unchanged under algebraically closed field extension by rigidity. The conjugate components therefore have the same $H$. Take the image in $S\times(E^k/H)$ and a smooth projective resolution $p:Z\to S$ of this image. The geometric generic fibre components after quotient have finite stabilizer. Their smooth models have big canonical class by Ueno's theorem, including the zero-dimensional case. Compare the [stabilizer argument in dynamical critical points](../field-counts/dyn-critical.tex#L765-L780).

For very ample $J,I$ on $Z,S$ respectively, $aK_Z+b p^* I-J$ has a section for some positive integers $a,b$. On the generic fibre use bigness on the smooth components with a common sufficiently divisible $a$, then base change for sections and clearing base denominators, as in [the uniform height proof, Step 4](../../papers/28-Batyrev-Manin-Malle-Shafarevich-and-Uniform-Torsion/Batyrev-Manin-Malle-Shafarevich-and-Uniform-Torsion.tex#L1912-L1914). The points on $Z$ are generic by dominance and birational lifting. Everything here is fixed over one number field, after the choice of subsequence. Lifting on an open requires no further extension. Apply [OpenAI, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265) with empty boundary and tolerance $1/(2a)$. Off the fixed exceptions,
$$
 h_J\le a h_{K_Z}+b h_I+O(1)\le \tfrac12 h_J+o(T).
$$
A nonzero row killing $H$ exists by reducibility. It factors through this quotient and its value now has height $o(T)$, contradicting (3). This proves the claim.

## Count the primes on the whole product

Pass to a subsequence of fixed degrees and marked factors and use the projective coefficient vector of $F$ as $c$. On $X=S\times E^k$ pull the universal evaluation divisor back by the $k$ maps $\pi$ and the parameter map (resolve that map on $S$). Its height is $\sum d_i h(x_i)+o(T)$. Genericity gives nonvanishing. The generic form is geometrically squarefree, since the failure in fixed multidegree is closed by the projective factor maps in characteristic zero. It has exactly the prescribed marked factors. Away from the marks pullback is étale, and each marked component pulls back with multiplicity three. Vertical divisors are pulled back from the base and cost $o(T)$. The reduced horizontal divisor $D$ consequently has height
$$
               h_D=\sum_i(d_i-2b_i/3)T+o(T).
$$

Take an embedded resolution $f:X'\to X$ by smooth blowups and let $D'$ be the strict transform. First apply OpenAI Theorem A with **empty boundary** to the generic lifts on $X'$. Their ample height is $O(T)$ by the rational inverse on an open. Since $K_X$ comes from $S$, its height is $o(T)$. Every exceptional component occurs with **positive** coefficient in $K_{X'}-f^*K_X$. Heights of effective divisors are bounded below off them. Taking arbitrarily small fixed tolerances gives $h_{K_{X'}}=o(T)$ and every exceptional height is $o(T)$. Thus $h_{D'}=h_D+o(T)$. The order matters here. A log canonical calculation with the boundary already in place could give zero discrepancy.

Now use the same theorem with boundary $D'$. Outside a fixed finite set of primes, reduction into $D'$ implies vanishing of the original evaluation modulo the underlying rational prime. Indeed the maps and the incidence inclusion extend after spreading out, and both the coefficient vector and the argument pairs are primitive. Even if the field of the lifts splits that prime, the sum of the normalized truncated contributions over it is at most $\log p$. Consequently $h_D\le\log\operatorname{rad}|F(v)|+o(T)$. For the reverse inequality each marked factor $L_i$ has
$\log\operatorname{rad}|L_i(v_i)|\le (\log C_i)/3+\log W_i$ by (1). After division by the marked factors the remaining form has log coefficient size $o(T)$ and the elementary size bound suffices. This proves (2), since any sequence violating it admits the same subsequence argument.

## Every genuine mixture misses by a power

Let $k\ge2$ and let $f=P/Q$ be any rational function over $\mathbb Q$ using **all** $k$ inputs, in a coprime multihomogeneous presentation of common multidegree $(m_i)$ with bounded $m_i$. Take the integral coefficient pair primitive together and of height $o(T)$. Let $F$ be the primitive reduced product of $P,Q,P-Q$, so that $d_i,b_i$ refer to this product in (2). For a rational value $y=u/w$ in lowest terms away from the marks put $q(y)=\operatorname{rad}|uw(w-u)|$. Then
$$
 \begin{aligned}
 h(f(x))&=(\textstyle\sum_i m_i+o(1))T,\\
 \log q(f(x))&=(\textstyle\sum_i(d_i-2b_i/3)+o(1))T,\\
 \log q(f(x))-h(f(x))&\ge(2k/3-o(1))T.                           \tag{4}
 \end{aligned}
$$
This excludes even a fixed multiple of the output height in the radical test, after any permutation of the three marks.

**Cancellation.** Every primitive factor has log coefficient size $o(T)$. For instance encode the monomials by substituting powers of one variable with exponents successive powers of a radix larger than every component degree of the product. The encoding is injective on each factor and the product. Apply the univariate coefficient bound from multiplicativity of Mahler measure and the bound by the coefficient one-norm, with bounded encoded degree. Contents cost $o(T)$ too.

Apply (2) to each factor and their union. The predictions add, so the total log weight of primes shared by any two distinct factors is $o(T)$. At an unmarked irreducible factor the full log size and the log radical agree up to $o(T)$ by (2) and the size bound. At a marked factor the log radical is $T/3+o(T)$, so the primes outside $W_i$ already contribute at least $T-o(T)$ to the log size, counting just three copies of each. All extra depth and the entire contribution on $W_i$ cost $o(T)$. Hence even with multiplicities the common divisor of evaluated $P,Q$ costs $o(T)$ in log size. All factors have their full log sizes and normalization loses at most $o(T)$ from the log radical. This proves the two equalities.

**Ramification.** In variable $i$ over the function field of the others, $d_i$ counts the distinct geometric preimages of $0,1,\infty$ for the degree $m_i$ map. Indeed localization removes only factors of degree zero in that variable, with separability in characteristic zero. Riemann–Hurwitz gives $d_i\ge m_i+2$, with equality exactly when all branching is over the three marks. If $b_i\le2$ the excess $d_i-2b_i/3-m_i$ is at least $2/3$. If $b_i=3$ equality in Riemann–Hurwitz would force the map to be constant in the other inputs. In fact there are only finitely many such covers of fixed degree up to source projectivity by the permutation description of covers of the punctured sphere. Requiring three specified source points to belong to the three fibres fixes the projectivity up to finitely many choices. Thus on the open of good specializations the family is constant. This contradicts genuine dependence, so for $b_i=3$ the excess is at least one. Summation proves (4).

The gap is sharp. Even $f=\lambda\prod x_i$ for a nonzero rational $\lambda$ of height $o(T)$ has $d_i=3$, $b_i=2$ in each variable. With two inputs the three output readings have log radical together $10T/3+o(T)$ at log height $2T+o(T)$. For a single input the conclusion would fail already for the identity.

## Which populations does this test?

For **each fixed** $M$ the full exponent of $G_M$ occurs on sequences as in (1) with all $W_i$ distinct across the entire population. Use [Sharp (1)](Sharp.md#the-restricted-counting-problem) and [Shears](Shears.md#paying-for-the-change-in-the-height) with fixed $\theta=1/2$ and successively larger fixed $n=4^j$. For each $n$ take arbitrarily large budgets approaching the unrestricted limsup, then diagonalize. The log heights are uniformly $(1+o(1))T$ at $T=\log Y$ by the [marked-line inequality](Transport.md#a-conservation-law) and $C\ge Y/M$. The conclusions apply simultaneously to **every** fixed-size selection, since a failing selection along infinitely many stages would itself give a sequence.

* If the exponent exceeds a fixed $1/2+\delta$, choose the budgets with log count above $T^{1/2+\delta}$. Each pair of readings already has log radical $(2/3+o(1))T$. For $0<\epsilon<\delta$ the [moving antecedent count](Moving.md#counting-all-descriptions-together) at log cost $T^{1/2+\epsilon}$ removes a negligible fraction. The same slack identity holds in all three orientations. Equations (2) and (4) survive these deletions.
* Apply the maps in Sharp and Shears to the [random supports](RandomSupports.md) and the [balanced examples](Certificates.md#two-expensive-families) after the fixed transport to sums where needed. For each stage start far enough out to absorb its constant and polynomial-log losses. One gets the same half exponent on the transformed families and (4) applies. This does not assert that the original four-mark examples are cubical or that known half-size examples survive the cost deletion.
* In particular, even if given a large supply of individual twists, one cannot multiply the supply by taking all pairs and applying a genuine bounded-degree rational formula with small coefficients. The obstruction is uniform in the choice of the formula. It leaves open how many **different twists themselves** carry a hit, and gives no rate when degree or arity grows. The unrestricted upper exponent remains one.
