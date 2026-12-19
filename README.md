# Elliptic Rigidity of Shared Prime Support and the Sharp Price of Reuse

A self-contained Diophantine and probabilistic number theory paper classifying positive prime-support overlap among rational additions with negligible low-order primes, proving an unconditional divisibility concentration theorem for the zeta distribution, and establishing the sharp union prime price $B_k^{-1} = (\sum_{j=1}^k j^{-2})^{-1}$ ($6/\pi^2$ in the limit) with unique elliptic minimizer, assuming OpenAI's effective truncated Vojta inequality (December 11, 2026, Theorem A) for the Diophantine parts.

Jason Gray. Assisted by OpenAI Astra and Anthropic Claude.

[Read the paper (PDF)](papers/elliptic-rigidity-and-price-of-reuse/Elliptic-Rigidity-and-The-Price-of-Reuse.pdf) · [LaTeX source](papers/elliptic-rigidity-and-price-of-reuse/Elliptic-Rigidity-and-The-Price-of-Reuse.tex) · [Proof audit](papers/elliptic-rigidity-and-price-of-reuse/PROOF-AUDIT.md)

## The results

For a normalized rational addition $x = A/C \in \mathbb{Q} \setminus \{0, 1\}$ in lowest terms, let $h(x) = \log \max(|A|, |C|, |A - C|)$, $S(x) = \{p \text{ prime} : p \mid AC(A - C)\}$, $w(S) = \sum_{p \in S} \log p$, and $U(x)$ be the prime weight of primes dividing $AC(A - C)$ to order $1$ or $2$. Let $L_n : \mathbb{P}^1 \to \mathbb{P}^1$ be the degree-$n^2$ rational map induced by multiplication $[n]$ on the elliptic curve $E : Y^2 = X^3 + 1$ under $\pi(X, Y) = (Y + 1)/2$.

- **Theorem 5.1 & Corollary 5.2 (Unconditional — Divisibility concentration for the zeta distribution).** For a random integer $N$ with $\Pr(N = n) = \zeta(s)^{-1} n^{-s}$ ($s > 1$) and any $k$-element subset $A \subset \mathbb{Z}_{\ge 1}$, the probability that $N$ is divisible by at least one element of $A$ is maximized uniquely (up to common scaling) when $A = \{1, \dots, k\}$. Dually, for every $k$-element set $A \subset \mathbb{Z}_{\ge 1}$, $\sum_{n \in A} n^2 \le B_k \sum_{d \mid A} J_2(d)$ ($B_k = \sum_{j=1}^k j^{-2}$), with equality if and only if $A = \{cM/1, \dots, cM/k\}$ where $M = \operatorname{lcm}(1, \dots, k)$.
- **Theorem A (Two-reading elliptic rigidity; conditional on OpenAI Theorem A).** If two escaping sequences of rational additions $(x_m, y_m)$ with $U(x_m) = o(h(x_m))$ and $U(y_m) = o(h(y_m))$ have height ratio $r \in (0, \infty)$ and positive cosine prime overlap $\rho > 0$, then $(r, \rho) = (a^2/b^2, 1/(ab))$ for coprime $a, b \ge 1$ and eventually $x_m = \sigma_m(L_b(t_m))$, $y_m = \tau_m(L_a(t_m))$ for rational $t_m$ and $\sigma_m, \tau_m \in S_3$. Conversely, every coprime $(a, b)$ is realized by genuine $3$-full additions on $E' : Y^2 = X^3 + 9$.
- **Theorem B (Simultaneous gluing, sharp $1/B_k$ price, and unique minimizer; conditional on OpenAI Theorem A).** Every connected component of the overlap graph glues onto a single moving cubic twist $E_{D_m} : Y^2 = X^3 + D_m^2$ with subset intersection weights $\gcd(n_i : i \in I)^2 T_m + o(T_m)$. For $k$ pairwise $S_3$-inequivalent additions, the union prime weight obeys $W_m \ge (B_k^{-1} - o(1)) H_m$ ($6/\pi^2$ as $k \to \infty$), with equality uniquely on the elliptic family $L_{M/1}(t_m), \dots, L_{M/k}(t_m)$.
- **Theorem C & Proposition 6.1 (Uniform moving-line prime distribution; conditional on OpenAI Theorem A).** For any finite multiplier set $A \subset \mathbb{Z}_{\ge 1}$ and non-preperiodic rational $t$, the exact-order-$3$ first-hit weights $M_d$ satisfy $\sum_{d \mid A} |M_d - T J_2(d)| \le C H F(U/H) + o(H)$ uniformly in $(t, A)$, yielding an exact characterization of populations attaining $6/\pi^2$.
- **Theorem D & Corollary 7.2 (Critical triples and positive-tolerance stability; conditional on OpenAI Theorem A).** Classifies all mixtures of critical multiplicity triples $(3,3,3)$, $(2,3,6)$, and $(2,4,4)$ via elliptic correspondences on $Y^2 = X^3 + 1$ ($j = 0$) and $Y^2 = X^3 - X$ ($j = 1728$), and gives a computable positive shallow-prime tolerance $\delta(\tau) = \min(\tau/4, 1/(240D))$ forcing exact membership on the elliptic correspondences and uniform single-parameter recovery on arbitrary-size threshold components.

## Formalization status

The [Lean 4.36.0 / Mathlib v4.36.0 package](Lean/) formalizes the finite-divisor concentration inequality and equality case behind Theorem 5.1, and the dual Jordan inequality and primitive equality case in Corollary 5.2. It does not formalize the passage to the zeta probability law, the scaled equality case, or the conditional Diophantine results. Run `cd Lean && lake exe cache get && lake build && lake env lean Audit.lean` from a clean clone. See [PROOF-AUDIT.md](papers/elliptic-rigidity-and-price-of-reuse/PROOF-AUDIT.md) for the claim-by-claim status and hypotheses.

| Paper result | Hypotheses | Status |
| --- | --- | --- |
| Theorem 5.1 and Corollary 5.2 — divisibility concentration and $1/B_k$ Jordan inequality | Unconditional | Paper (`[W]`) |
| Lemma 4.1 — rational torsion of cubic twists $E_D : Y^2 = X^3 + D^2$ | Unconditional | Paper (`[W]`) |
| Lemmas 2.2, 2.3, and 2.4 — effective $abc$, joint radical inequality, and curve inequality | OpenAI Theorem A (`[C]`) | Paper (`[W]`) |
| Theorem A — two-reading elliptic rigidity and $3$-full realizations | OpenAI Theorem A (`[C]`) | Paper (`[W]`) |
| Theorem B — simultaneous gluing and sharp $1/B_k$ union price | OpenAI Theorem A (`[C]`) | Paper (`[W]`) |
| Theorem C and Proposition 6.1 — uniform moving-line prime distribution | OpenAI Theorem A (`[C]`) | Paper (`[W]`) |
| Theorem 7.1, Theorem D, and Corollary 7.2 — critical triples and positive-tolerance stability | OpenAI Theorem A (`[C]`) | Paper (`[W]`) |

## Build the manuscript

```sh
cd papers/elliptic-rigidity-and-price-of-reuse
pdflatex -interaction=nonstopmode -halt-on-error Elliptic-Rigidity-and-The-Price-of-Reuse.tex
pdflatex -interaction=nonstopmode -halt-on-error Elliptic-Rigidity-and-The-Price-of-Reuse.tex
pdflatex -interaction=nonstopmode -halt-on-error Elliptic-Rigidity-and-The-Price-of-Reuse.tex
```

## License

Code and Lean formalization are distributed under the [MIT License](LICENSE). The manuscript (PDF and LaTeX source) is distributed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

Part of the Eidetic Arithmetic release program.
