# Three primitive sums on one radical and the extreme-population program

**Jason Gray and Nick Etz** — research draft edition, December 28, 2026 UTC.

This edition collects the proof of the sharp multiplicity-three theorem and the subsequent quartic counting, prime-order projection, entropy and adaptive-record reductions. It uses the cited OpenAI effective truncated Vojta theorem as an external theorem input of the program. The external theorem has not been independently reconstructed in this package. The classical Mazur–Kenku isogeny list, standard height and modular facts, and the cited quantitative exceptional-equation theorem supply the other inputs. These are research drafts, not an assertion of independent peer review or a proof of the full ABC conjecture.

**Result.** For sufficiently large $Y$, a radical at most $Y$ supports at most three sorted positive primitive sums $A+B=C$ with $C\ge Y$. Three is attained. Every such triple is classified by coprime odd parameters $0<r<s$; its common radical is $\operatorname{rad}(rs(s^4-r^4))$, and its smallest height is $((s+r)/2)^4$. The subsequent reductions isolate the unresolved unrestricted upper half exponent; they do not establish it.

- [Multiplicity theorem and proof](Three.md)
- [Exact quartic reduction](Quartic.md)
- [Sparse-prime projection](Projection.md), [order-mass law](OrderMass.md)
- [Logistic lower coefficients](Logistic.md), [sharp mean entropy score](Mean.md), [adaptive records](Records.md)
- [Finite quartic computation](FiniteQuartics.md) and [fresh independent finite replay](finite-replay.json)
- Supporting [capacity](Capacity.md), [transport](Transport.md), [separation](Separation.md), [Belyi and valuation reduction](Concentration.md), [sharp test](Sharp.md), [shears](Shears.md), [cusp](Cusp.md), [overlap](Overlap.md), [thin-set escape](Escape.md) and [adaptive entropy](Adaptive.md) notes; [supporting inputs](Support.md).

## Notation

For $D$ a configuration of $d\ge3$ distinct rational marks on the projective line, choose primitive integer linear forms $L_i$ vanishing at them, and set $F_D=\prod_iL_i$, $q_D(v)=\operatorname{rad}(|F_D(v)|)$ off the marks, $b=d-2$, and $h(v)$ the max norm of primitive coordinates. $E_D(Y)$ counts points with $q_D\le Y\le h^b$; $E_D^{\rm rad}(Y)$ counts distinct occupied radicals. $w_D(v)=\min(1,h(v)^b/q_D(v))$ is the clipped shell weight and $\alpha_D$ is the corresponding double-log growth exponent of shell sums. Logarithms are natural. For three marks $0,1,\infty$, the primitive positive sum presentation is used, up to permuting the three marks.

Finite replay independently enumerated 672 qualifying pairs at cap 5001, 672 distinct radicals, and peak 109 at budget 16,399,646,025,270. This is not evidence of an unrestricted global upper bound. No fresh Lean replay or independent complete proof audit is claimed.

[Source manifest](SOURCE-MANIFEST.md) identifies the pinned edition and distinguishes presentation excerpts from exact copies. Internal research notes and unrelated manuscripts are not part of this release.


## Continuation, December 28, 2026 UTC

[New counting and generation results](CONTINUATION-2026-12-28.md) extend this edition with random-support lower coefficients, uniform restricted counts and prime-deletion resilience, short-equation escape, twist rigidity, shared-depth and arbitrary-multiplier bounds, distinct-output counts, and multigeneration estimates. The unrestricted upper half remains open. [Exact continuation source manifest](SOURCE-MANIFEST-CONTINUATION.md).


## Further continuation — December 28, 10:49 UTC

[Independent starting lines and elliptic fields](CONTINUATION-1049.md): four independent elliptic directions at each qualifying quartic radical, connected-group restrictions, bounded-degree tangent independence, and fresh finite checks. The unrestricted half exponent remains open.
