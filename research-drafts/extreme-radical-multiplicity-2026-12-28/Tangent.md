# Tangent coordinates remain independent after adjoining other hits

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance, Astra and Sol proof checks and Luna searches

[Guide](README.md) · [Distinct twists](TwistRigidity.md) · [Sharp comparison](Sharp.md) · [Quartic radicals](Quartic.md)

## An extra rational coordinate per start

For a primitive positive sum $A+B=C$ write
$$
 x=A/C,\qquad r_i=\operatorname{rad}(i),\qquad q=r_A r_B r_C,\qquad
 W=\prod_{3\nmid v_p(ABC)}p .
$$
There is exactly one triple of rationals with reduced denominators $r_A,r_B,r_C$ satisfying
$$
 0\le t_C<1,\qquad t_A=t_C+B/q,\qquad t_B=t_C-A/q.                 \tag{1}
$$
Use $t_C=p_C/r_C$ with $p_C r_A r_B\equiv A\bmod r_C$. This is necessary, and gives integral $p_i=r_i t_i$ since the other required factors divide $A$ or $B$. The two differences in (1) and $t_A-t_B=C/q$ already have the full products of the respective denominators, proving reduction. With $V_i=(p_i,r_i)$ we obtain
$$
 \det(V_A,V_C)=B/r_B,\qquad
 \det(V_C,V_B)=A/r_A,\qquad
 \det(V_A,V_B)=C/r_C.                                           \tag{2}
$$
In particular $r=(r_i)$ and $p=(p_i)$ are an integral basis of the plane perpendicular to $(A/r_A,B/r_B,-C/r_C)$ in the integer lattice, since the minors are coprime. This is the tangent plane at $r$ of the cone
$$
 (A/r_A^3)X_A^3+(B/r_B^3)X_B^3=(C/r_C^3)X_C^3.
$$

Take a sequence with $T\to\infty$ and any fixed number $k$ of these starts, with
$$
 \log C_i=T+o(T),\qquad \log W_i=o(T),\qquad
 A_iB_iC_i\ \text{pairwise distinct modulo rational cubes}.
$$
Add any fixed number of other rationals $y_j$ off $0,1,\infty$ with logarithmic height $O(T)$ and
$$
 \log q(y_j)\le h(y_j)+o(T),
 \qquad q(a/b)=\operatorname{rad}|ab(b-a)|\quad\text{in lowest terms}.       \tag{3}
$$
They may be chosen after seeing the starts, may have unrelated valuation patterns and may satisfy equations amongst themselves or with the $x_i$.

**Theorem.** No nonzero polynomial in the $k$ coordinates $t_{C_i}$ of bounded total degree can vanish along an infinite subsequence if its coefficients are bounded-degree polynomials in the $x_i,y_j$ with rational coefficients of log height $o(T)$. Nonzero means **after** evaluating all the $x_i,y_j$. The equations and their coefficients may change at every step.

In particular no rational operation of bounded degree and small coefficients that actually depends on a tangent coordinate after specializing the other data can produce another hit of height $O(T)$, even with auxiliary hits. The same obstruction holds for an implicit equation if a nonzero polynomial in the tangent coordinates survives on fixing the proposed answer. With no auxiliary hits we get $2k$ coordinates $x_i,t_{C_i}$ avoiding every nonzero polynomial of bounded degree and small coefficients, by [the independence of the base points](TwistRigidity.md#why-no-small-parameter-family-captures-the-lifts).

By [Sharp](Sharp.md#the-restricted-counting-problem) and [the diagonal selection](TwistRigidity.md#which-populations-does-this-test) these assertions apply simultaneously to all fixed-size selections from populations retaining the unrestricted exponent. Equivalently, for any fixed arities, degrees and height comparison bound, one can take $\log W_i$, coefficient heights and the allowances in (3) at most $cT$ for some sufficiently small fixed $c>0$ and take $|\log C_i-T|\le cT$. Otherwise take failures with $c\to0$. This gives a fixed sufficiently narrow band in the sharp comparison for each such test.

## Two differential forms

Write
$$
 E:\ z^3=-4x(1-x),\qquad w=\sqrt[3]{-4ABC}/q,\qquad z=\sqrt[3]{-4ABC}/C ,
$$
with real cube roots. Use the smooth projective model, with $O$ above infinity. By the marked-line inequality and $ABC\le C^3$,
$$
 \log C-o(T)\le\log q\le \tfrac13\log(ABC)+\log W\le\log C+o(T).
$$
In fact the entire depth of primes of order different from three costs $o(T)$ by [the depth calculation](IndependentLines.md#why-a-moving-group-becomes-fixed). Hence $h(w)=o(T)$ and each $\log r_i=T/3+o(T)$. The compositum of the fields of the $z$'s has bounded degree and logarithmic root discriminant $o(T)$ by the [different estimate](TwistRigidity.md#why-no-small-parameter-family-captures-the-lifts). It contains the $w$'s, and any one fixed extension of constants is harmless.

Over $E$ glue two affine lines with coordinates
$$
 u=t_C/w\quad\text{off }O,\qquad v=u-x/z=t_B/w\quad\text{near }O .
$$
For the second open remove the two finite branch points. The displayed translation is regular on the overlap. Write $G$ for the resulting surface and $\bar G$ for its projective line bundle with infinity section $I$. The point just constructed satisfies
$$
                   h_I=o(T),\qquad h_{\rm ample}=O(T).          \tag{4}
$$
Indeed at places over $p\nmid C$ use $u$, at places over $p\mid C$ use $v$. The chosen numerator $t_C$ or $t_B$ is integral there. These charts work integrally outside a fixed set by reduction to the indicated opens, or directly by using the inverse images of the two opens on the marked line. At a fixed bad finite place the two regions $|x|\le1$ and $|x|>1$ stay away respectively from $O$ and the finite branch points, so the same Weil functions work up to bounded errors (one may include $|x|=1$ in the first region). At infinity use $u$, since $0<x<1$ and $|t_C|\le1$ at every embedding. The total upper bound is $h(1/w)+O(1)$. The second estimate follows from the explicit coordinates on the first chart and the rational map height bound.

The following forms give a basis everywhere on $G$:
$$
                 \omega=dx/z^2,\qquad \eta=du-dx/(3z).
$$
The first is a nowhere vanishing form on $E$. The second is regular even above $O$, since
$$
 d(x/z)-dx/(3z)=-dx/(3z(x-1)).
$$
Both have poles at most along $I$ on the compactification.

Here is the key geometric fact over any algebraically closed field of characteristic zero. **No nonzero constant linear combination of the $2k$ forms on $G^k$ vanishes on a subvariety dominating $E^k$.** Indeed such vanishing would make
$$
                 \sum_i(a_i\,dx_i/z_i^2-b_i\,dx_i/(3z_i))
$$
exact in the function field of the subvariety, with primitive $-\sum b_i u_i$. It would then be exact on $E^k$. To see this take a closed point on the generic fibre where the primitive is regular and restrict the differential identity there, then take normalized trace from the finite separable extension. Equivalently restrict to a generically finite multisection through the smooth open and trace. Restrict further to each factor at general constant values of the others. On $E$ the differential $dx/z$ has a double pole at $O$ and no other poles. A primitive with $b_i\ne0$ would have a single simple pole, impossible in genus one. A regular exact differential on a projective curve is zero, giving $a_i=0$ too.

## Charge the auxiliary hits jointly

Suppose a relation survives. Put the small coefficients and the $w_i$ in a parameter tuple $s$. Allow arbitrary finite enlargements by parameters of height $o(T)$ in the same bounded-degree fields, with any fixed extension of constants. Pass to a generic subsequence on the irreducible closure of
$$
                  (s,\ (P_i,u_i)_{i=1}^k,\ (y_j)_j),\qquad P_i=(x_i,z_i).
$$
Minimize its dimension **relative to the closure of $s$** over all such enlargements and infinite subsequences. This minimum exists since dimensions are integers. One gets a generic subsequence by taking a minimal closed locus containing infinitely many terms. Work over algebraically closed constants, descending the finitely many models and maps to a fixed number field.

On the geometric generic fibre over the parameter closure the projection to $E^k$ is dominant by [Twist rigidity](TwistRigidity.md#why-no-small-parameter-family-captures-the-lifts). Its proof allows the present parameters since the total field still has small logarithmic root discriminant. Alternatively take norms of a putative coefficient relation in the $x_i$ to use rational small coefficients, then use finiteness of $E^k$ over the $x$-space. Dominance holds on every geometric generic component by conjugacy.

Choose a maximal subset $y_1,\ldots,y_m$ algebraically independent over the field generated by $s$ and $E^k$. Forget the other $y$'s in the geometric calculation. This projection is generically finite. The retained $y$'s and $E^k$ together give a dominant map to $(\mathbb P^1)^m\times E^k$ relative to $s$. By the surviving relation the relative dimension over $(s,y_1,\ldots,y_m)$ is some $r<2k$, since $t_{C_i}=w_i u_i$ and all discarded coordinates are algebraic over $(s,E^k,y_1,\ldots,y_m)$.

Resolve the parameter closure to a smooth projective $S$. Take a smooth projective resolution $Z$ of the retained total space with maps to $S,\bar G^k,(\mathbb P^1)^m$, resolving also the reduced union $D$ of the inverse images of the three marks under the $m$ line projections to have simple normal crossings. Denote the base map by $p$. Fixed ample heights upstairs are $O(T)$ by birational lifting on an open. The points remain generic. By [OpenAI Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L265), taking arbitrarily small fixed tolerances,
$$
 h_{K_Z+D}\le \log\operatorname{lcm}_{1\le j\le m}q(y_j)+o(T)
           \le \sum_{j=1}^m h(y_j)+o(T).                          \tag{5}
$$
A contact implies reduction to a mark in some coordinate away from fixed bad primes by spreading out. The normalized sum over a rational prime is at most its log. For $m=0$ use the empty boundary.

Take a nonzero rational top form on $S$, pull back, wedge with logarithmic differentials from **all** the retained lines and complete with any $r$ of the $2k$ forms above. More precisely on each line use the bundle map from its logarithmic cotangent bundle $\mathcal O(1)$ to $\Omega_Z^1(\log D)$. It exists even at common components by the local monomial expression for the pullback of a mark. The resulting list gives sections of
$$
 K_Z+D-\sum_j y_j^*\mathcal O(1)+p^*J+M\sum_i I_i ,
$$
where $J$ clears the base poles, $I_i$ denotes the pulled-back infinity divisor and $M$ is fixed. Some section is nonzero by generic smoothness and the basis property on the relative tangent in $G^k$. By (4), (5) and $h_J(s)=o(T)$ the projective list has height $o(T)$. The image height under sections is at most the height of their line bundle plus $O(1)$ away from the common zero locus by resolving the base ideal.

These coordinates are the Plücker coordinates of the relative tangent $r$-plane in the displayed frame, on fixing $s$ and the retained $y$'s. Adjoin the projective list to $s$. Its values lie in the allowed fields. Minimality forces the list to be algebraic over the **old $s$ alone**, since positive transcendence degree there would drop the relative dimension of the original full tuple. Thus the plane is constant over the algebraic closure of the parameter field on each geometric generic component. On a geometric generic fibre at fixed $(s,y_1,\ldots,y_m)$ a nonzero constant covector annihilates it. Such a fibre dominates $E^k$ on a component, contradicting the geometric fact. This proves the theorem.

The result gives no prescribed growth rate for arities or degrees. It excludes bounded algebraic recovery of the new coordinates from other hits. It does not bound the number of independent starts or settle the count of [quartic radicals](Quartic.md#a-single-integer-per-triple).
