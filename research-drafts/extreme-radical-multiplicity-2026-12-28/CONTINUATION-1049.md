# Independent starting lines and elliptic fields — 28 December 2026

**Jason Gray and Nick Etz** · research drafts, with AI assistance as credited in source manuscripts. Private source pin `403863fbc8fa66d3530b5ccf84a6ad2e728fe927`.

The [three-sum theorem](Three.md) and the [earlier counting edition](CONTINUATION-2026-12-28.md) leave the unrestricted upper half exponent open. These new notes isolate the actual independent starting points.

- [One starting line per hit](IndependentLines.md): under the stated group-size, degree, height-comparison, determinant and prime-support thresholds, arbitrarily long allowed chains cannot connect two distinct qualifying hits at one budget. This does not bound the total number of lines or every possible computation.
- [Four independent elliptic points](QuarticFields.md): each qualifying quartic radical supplies three real independent points over its pure cubic field and a fourth over its extension by i; distinct fields provide mutually orthogonal groups, with bounded multiplicity per field. The count of fields has the same unresolved exponent. A degree bound on the compositum does not follow from the budget.
- [Common primes](CommonPrimes.md), [moving groups](MovingGroups.md), [two counts](TwoCounts.md), and [tangent coordinates](Tangent.md): supporting incidence, rational relations, shell-weight counts, and bounded-degree small-coefficient independence. The uniform tangent statement permits auxiliary hits under its exact height and radical hypotheses; it is not an unrestricted operation lower bound.

These written draft proofs use the cited effective truncated Vojta theorem and the other explicitly stated inputs. Older presentation excerpts and exact copies in this collection remain unchanged; the private historical links in these new source notes are not permission to export private background documents. No claim of a new comprehensive priority audit, unrestricted half-exponent theorem, or full Lean verification.

Finite source diagnostics: [group movement](moving_group_checks.py), [common primes](common_checks.py), [lines](line_checks.py), [field identities](field_checks.py), [tangent](tangent_checks.py). Fresh independent finite replay: [receipt](finite-replay-1049.json) covers 582 coprime pairs, 2,328 curve identities and 1,164 projected group-law identities. This is not a proof of the asymptotic results.

| Exact source artifact | Matching Git blob SHA |
|---|---|
| [QuarticFields.md](QuarticFields.md) | `e4ada46621975dfe04114de28dba23066131623e` |
| [IndependentLines.md](IndependentLines.md) | `e6355ba963e69ee9b8b9dc7838a492e87a44fd34` |
| [MovingGroups.md](MovingGroups.md) | `be514d057e89e69db6f3d148d81856683dffd380` |
| [CommonPrimes.md](CommonPrimes.md) | `0069df6ba21965beb8340dda17fcb0d59b353516` |
| [TwoCounts.md](TwoCounts.md) | `6b52ecee41dbac4695c00c2e5542f75f1eb989d5` |
| [Tangent.md](Tangent.md) | `2b0abfea575fdad12850c61335813838b18a4136` |
| [line_checks.py](line_checks.py) | `72259333d304484be58df151628e7cc0f988d1fd` |
| [moving_group_checks.py](moving_group_checks.py) | `7602203e0e8287a75abfd396428f1d012ec16117` |
| [common_checks.py](common_checks.py) | `175477ae43647cfeed453c076496731a2d34c5c8` |
| [field_checks.py](field_checks.py) | `6dc55a054f36f8d3e4fb51df0acf061ca9935cff` |
| [tangent_checks.py](tangent_checks.py) | `c0656f077acd00d400e5500045968e27e814e64a` |
