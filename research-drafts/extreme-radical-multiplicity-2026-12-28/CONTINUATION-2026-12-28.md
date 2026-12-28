# Extreme populations: continuation of the research draft

**Jason Gray and Nick Etz**, December 28, 2026 (UTC).
Pinned source revision: `4836a0bd8c5d3ce4abf49aa7256fa888f4ece010`.

The exact common-budget problem is to count primitive marked-line points whose radical is at most $Y$ and whose height to the appropriate power is at least $Y$ **at the same budget**. In the positive primitive ABC case this means $q=\operatorname{rad}(ABC)\le Y\le C$. The unrestricted double-log limsup exponent is known here to lie between $1/2$ and $1$; the upper half is not established. The sharp at-most-three result for each individual radical remains the starting point, not a resolution of the counting problem. These notes use the cited OpenAI effective truncated Vojta theorem as a mathematical theorem input; other cited results retain their stated hypotheses. This publication is a research draft, not a claim of external independent verification or priority.

## New directions and results

- [The two-set spectral cost](Spectrum.md) sharply bounds dense sets of labelled prime-depth agreements on the full finite universe. Its restricted final-prime count does not settle the unrestricted common-budget upper bound.
- [All-bin entropy](Midpoints.md) and [random prime supports](RandomSupports.md) raise lower coefficients along selected budgets to $8.33578\ldots$ for ABC ($4.16789\ldots$ for quartic radicals), in units $\sqrt{\log Y}/\log\log Y$. Sparse projections inherit a lower bound at their respective root-height scale.
- [Every budget](EveryBudget.md) and [short shifts](ShortShifts.md) establish uniform log counts subject to the specified root-support cap and permit large adaptive prime deletions. Their lower scale is different from the peak half-exponent bound.
- [Short product relations](Circuits.md): approximate multiplicative fourth moment $2N^2-N+O_M(N)$ for distinct radicals with a small log-prime-support error. Exact rectangles occur; the linear remainder cannot be suppressed by that argument.
- [Sparse equations](TwoPowers.md): preserves the unknown population exponent under simultaneous avoidance of bounded-arity, bounded-term Laurent equations with small coefficient-prime support and common-budget conversion. The presentation relies on the cited constant-base estimate; that separate manuscript is not reproduced here.
- [Twist rigidity](TwistRigidity.md): bounded-degree squarefree moving forms on specified distinct almost-cube inputs obey the stated radical law. Genuine rational mixing in the stated model misses the sharp threshold by a power.
- [Shared depth](SharedDepth.md), [arbitrary multipliers](AllMultipliers.md), and [output counting](OutputCount.md) separate the count of successful input pairs from the count of different outputs; with one large ratio support the distinct-output bound is linear in $ND$.
- [Generations](Generations.md) controls iterative constructions from a specified seed population and bounded branching along paths. Independent seeds remain uncounted. The two-small-support constructions show why an unrestricted image theorem does not follow.

## Scope and bibliographic context

The exact common-budget question is recorded in the originating transport checkpoint `7695470aa`. Related counting problems must be distinguished: Sander Dahmen (2006), [Lower bounds for numbers of ABC-hits](https://pub.math.leidenuniv.nl/~smitbde/doc/abchits.pdf), proves a cumulative ABC-hit lower exponent of one half in the relevant logarithmic scale; [Nihal Sulaiman's December 7, 2026 ABC overview](https://nihalsulaiman.com/n-prime/abc/) reports an empirical cumulative law; and [Robert–Stewart–Tenenbaum](https://doi.org/10.1112/blms/bdu069) concern pointwise extremal individual triples. A count under a shared radical and lower-height budget is a different question from a cumulative count or a pointwise extremal inequality. No priority claim is made here.

## Source and check status

[Exact source manifest](SOURCE-MANIFEST-CONTINUATION.md) records the newly copied manuscripts, supporting mathematical notes and check programs. These copies preserve the original source bytes, including citation links that refer to unreleased background documents. Those links are historical provenance and may not resolve in this public repository; no internal tour, handoff, or unrelated held work is included. In particular, references to private source manuscripts do not imply that the cited external proof has been independently reproduced by this release. The earlier scoped notes, including supporting arithmetic input, remain in this folder.

The source reports finite checks using the nine additional programs distributed here. The new [independent arithmetic replay receipt](continuation-finite-replay.json) reproduces the two-list 12-input/36-output example and the 6, 21, 126 generation counts with exact integer arithmetic. No fresh Lean run, full proof audit or comprehensive literature-priority audit is claimed. The unrestricted upper half and independent-source count remain open.
