# A finite certificate for the entire deficit curve

[The band inversion](remainder.md#2-the-entire-arithmetic-filtration-from-a-single-cost-curve) recovers invariant factor valuations
by differentiating a whole curve. What if the apparatus returns **only
values**, one chosen endpoint at a time? The idea from the
[finite moment argument](../what-a-work-makes-possible/realization.tex#L137-L166)
is to measure the integral of a nonnegative function whose zeros force
the support. Here polynomial moments are unavailable. A local fit supplies
the quantities for a strict Jensen inequality instead.

## Theorem

Let μ be any positive finite atomic measure with finitely many atoms on
the positive half-line. Observe at chosen positive rational x

$$F(x)=\int \psi(\lambda x)\,d\mu,\qquad
\psi(t)=\begin{cases}t&t\le1,\\1+\log t&t>1.\end{cases}$$

In exact real arithmetic with logarithms and equality tests, an adaptive
procedure stops after finitely many values and identifies μ. It needs
no prior count, separation, range bound or derivative. Its finite
transcript certifies uniqueness even among arbitrary finite positive
measures with finite observations on the positive half-line. An atom at
zero is invisible. In the original normalization recover it from the
leading rank once the other multiplicities are known.

## Four readings certify a gap

At four increasing arguments fit the first three values to
$G(x)=A+M\log x+Sx$. The fit is unique by Rolle's theorem since
$xG'(x)$ is affine. If the fourth agrees, the fit holds on the whole
interval. Indeed $xF'(x)=\int\min(\lambda x,1)\,d\mu$ is concave
(differentiate on a compact positive interval using the bounded kernel
derivative). Thus $x(F-G)'$ is concave with three distinct zeros by
Rolle. Equality on the chord at its interior zero forces it to vanish
between the outer zeros and be nonpositive elsewhere. Hence F−G is
nonincreasing and zero at both ends.

On the open interval no reciprocal rate can carry mass. A rate breaking
strictly inside would give strict chord surplus for the clipped linear
function at the midpoint, and positive contributions cannot cancel.
At any interior x the fit consequently records

$$M=\mu\{\lambda>1/x\},\quad
A-M=\int_{\lambda>1/x}\log\lambda\,d\mu,\quad
S=\int_{\lambda<1/x}\lambda\,d\mu.$$

Endpoint atoms cause no ambiguity at an interior cut.

## Stopping and reconstruction

At stage n sample the grid of positive multiples of $2^{-n}$ through
$2^n$, reusing earlier samples. Keep the midpoint of every four consecutive
samples passing the gap test, ordered by increasing x. Require at least
one cut, M zero at the first and S zero at the last. These conditions
exclude both exterior tails by positivity.

For consecutive retained cuts i,j compute $m=M_j-M_i$,
$u=S_i-S_j$, and $v=(A_j-M_j)-(A_i-M_i)$. These are respectively the
mass, first moment and log moment of the intervening rates. Skip zero
mass. For each positive mass require

$$v=m\log(u/m).$$

Strict concavity of log makes this equivalent to concentration at the
single rate u/m. If all tests pass, output those rates with those masses.
Every consistent positive competitor passes exactly the same certificate.
Eventually there are four consecutive samples in every open gap between
successive distinct reciprocal rates and in both tails, so the procedure
terminates. This is instance-wise finiteness in the stated exact model.
No fixed finite list works even for two unit atoms. Scale (1,3) and (2,2)
down until every observation is in the linear regime.

For k distinct rates one can retain just **4(k+1)** readings as a
certificate, one passing quadruple per gap including the tails. This
bounds the final evidence, not the search. Under the original band
hypotheses, applying it to each labelled sublist with known leading ranks
therefore gives a finite transcript sufficient for every subsequent profile
on the same rows.

## What fails with noise

Replace a unit atom λ by equal masses at λ±ε for 0<ε<λ. On every
finite list the data approach the original by continuity, while the
support size changes. Even a uniform positive error tolerance across
all scales cannot certify the count, since ψ has derivative at most one
in the log argument. No fixed support separation was assumed. For integer
multiplicities double both measures. Run `python3 -B finite_deficit.py`
for exact checks on a dyadic family.
