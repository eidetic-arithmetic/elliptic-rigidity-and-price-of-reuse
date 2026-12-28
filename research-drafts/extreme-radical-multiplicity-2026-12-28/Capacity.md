# How many close ratios can counting alone force?

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna source searches

[Guide](README.md) · [Cubic application](Transport.md#balanced-crowds)

## The experiment

Take any finite nonempty set $A$ of positive rationals, with every quotient $a/a'$ of reduced log height at most $T$. Let $S$ be the primes occurring in those quotients, $P=\prod_{p\in S}p$. The quantity to maximize is
$$
\log(|A|/P).
$$
Why divide by $P$? To produce near-equal coprime integers $x>y$ with $\operatorname{rad}(xy)\mid P$ and $\operatorname{rad}(xy(x-y))\le xe^{-s}$, it suffices to put $\log a$ in bins of width $e^{-s}/P$ and divide entries in a bin by its smallest member. The log interval has length at most $T$. Thus one bin guarantees at least $|A|/(1+TPe^s)-1$ different quotients. The quantity above measures the combined log count and log improvement that this **averaging argument** can fund. Exceptional bins could be much fuller.

**Theorem.** As $T\to\infty$,
$$
\sup_A\log(|A|/P)=(4\sqrt2+o(1))\,\frac{\sqrt T}{\log T}.
$$
This allows all shapes of exponent sets and includes cancellation before the height test. Translating all exponents clears denominators for free. What matters is the height of quotients. Write $z=\sqrt{2T}$ and $k_0=z/\log z$. The right side is $(2+o(1))k_0$.

## Lower bound

Use all primes up to $z$ and integer vectors with
$\sum |a_p|\log p\le T-1$.
They represent rationals $\prod p^{a_p}$. Keep the fullest unit interval of logarithms, losing a factor $O(T)$. Differences have weighted absolute sum at most $2(T-1)$ and signed sum of absolute value at most one. The larger of the positive and negative weights, which is log height after reduction, is at most $T$.

Put $k=\pi(z)$ and $\theta=\sum_{p\le z}\log p$. Rounding each real coordinate to its nearest integer costs at most $\theta/2$ in total. The number of vectors is at least the volume
$$
\frac{2^k(T-1-\theta/2)^k}{k!\prod_{p\le z}\log p}.
$$
This is the weighted cross-polytope volume, by splitting into orthants. Here $\theta\sim z$, $k\sim k_0$, and the rounding loss in the logarithm is $o(k_0)$. Stirling gives, after charging the full support,
$$
k\log(z^2/k)+k-\sum_{p\le z}\log\log p-\theta+o(k_0)
=(2+o(1))k_0 .
$$
Indeed $\log(z/k)=\log\log z+o(1)$, $\sum_{p\le z}\log(\log z/\log p)=o(k_0)$, and $k\log z-\theta=\int_2^z\pi(t)\,dt/t\sim k_0$ by the prime number theorem. For the little-oh sum, primes below $\sqrt z$ cost $O(\sqrt z\log\log z)$ and above it the summand is at most $2\log(z/p)/\log z$.

## Upper bound and stability

Translate by one member. Every vector now has weighted absolute sum at most $2T$, and every difference has that bound too. Discard a negative score. We first show $\theta_S=\sum_{p\in S}\log p=o(T)$ uniformly. With $\sigma=1/(z\log z)$ the sum of the weights $\exp(-\sigma\sum |a_p|\log p)$ on the whole lattice gives
$$
0\le\log(|A|/P)\le 2\sigma T+
\sum_{p\in S}\log\left(\frac{1+2/(p^\sigma-1)}{p}\right).
$$
For $p\le T^{3/4}$ the sum of positive parts is $O(T^{3/4}\log T)$. Above that threshold $1+2/(p^\sigma-1)\le1+2/(\sigma\log p)\ll\sqrt T$, so each term is at most $-\tfrac14\log p$ for large $T$. This proves the claim.

Thicken each vector by a unit cube. The union $U$ has volume $|A|$ and $U-U$ lies in the weighted ball of radius $2T+\theta_S$. Brunn–Minkowski gives $\operatorname{vol}(U-U)\ge2^{|S|}|A|$. Thus $|A|$ is at most the volume of the weighted ball of radius $T+\theta_S/2$. Majorize its indicator by $\exp(\sigma(T+\theta_S/2-\sum |a_p|\log p))$, now with $\sigma=2/(z\log z)$. Integration gives
$$
\log(|A|/P)\le (1+o(1))k_0+
\sum_{p\in S}\log\frac{z\log z}{p\log p}.
$$
The positive terms are exactly the primes below $z$. Their sum is $(1+o(1))k_0$ by the calculations above. This proves the sharp upper bound.

**Inverse conclusion for near optimizers.** If the score is $(2+o(1))k_0$, then
$$
\sum_{p\in S\,\triangle\,\{p\le z\}}
\left|\log\frac{z\log z}{p\log p}\right|=o(k_0).
$$
In particular the symmetric difference has size $o(k_0)$ by first discarding a fixed relative neighborhood of $z$ and then shrinking it, using the prime number theorem. The shape of the prime list is forced without assuming that the exponents fill a box.

## Consequences for actual populations

Put $s=\lambda\sqrt T/\log T$ with $0<\lambda<4\sqrt2$. The lower construction gives a single bin with at least
$\exp((4\sqrt2-\lambda-o(1))\sqrt T/\log T)$ different reduced quotients after losing another $O(T)$ factor to select one dyadic height shell $J\le x<2J$. Since $1\le x-y\le xe^{-s}/P$, the shell grows without bound and $J\ge Pe^s/2$ when charging the original full primorial $P$. Use that full primorial in the bin width even if the selected set uses fewer primes.

Send the three marks to any prescribed three among $D$ by a fixed rational projectivity, either directly ($n=1$) or after the [balanced cubic](Transport.md#balanced-crowds) ($n=3$). At most $n$ inputs give one output. Its height is comparable to $J^n$ and $q_D\ll_D J^{nb} e^{-s}$. Choose $Y=\lceil C_D J^{nb}e^{-s}\rceil$ with a sufficiently large fixed $C_D$. Then $\log Y\le nb T+O_D(1)$, $Y\to\infty$, and $h^b/Y\gg_D e^s$. In particular
$$
\limsup_{Y\to\infty}
\frac{\log(2+E_D(Y))\,\log\log Y}{\sqrt{\log Y}}
\ \ge\ \frac{4\sqrt2}{\sqrt{nb}}
$$
by letting $\lambda$ decrease to zero. For $n=3$ this still holds counting only balanced outputs along the constructed sequences. The separation lemma in the linked proof applies after clearing the common denominators of the input pool. The [bounded list result](Support.md#bounded-lists) preserves both constants for distinct radicals.

The lower count of sources is elementary apart from standard prime asymptotics. For context compare Sander Dahmen, [Lower bounds for numbers of ABC-hits](https://pub.math.leidenuniv.nl/~smitbde/doc/abchits.pdf), Theorem 3, on a cumulative height count. Here a single radical budget and a lower height constraint must hold together. No priority claim is made.
