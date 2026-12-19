# Proof audit: Elliptic Rigidity of Shared Prime Support and the Sharp Price of Reuse

Numbers refer to the compiled paper `Elliptic-Rigidity-and-The-Price-of-Reuse.pdf`.

- **[L]** Checked in Lean 4.36.0; where paired with [W], only the stated part is checked.
- **[C]** Cited external result (OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, December 11, 2026, Theorem A; and classical elliptic-curve / Diophantine-geometry theorems from [Silverman2009], [HindrySilverman2000]).
- **[W]** Written in the paper only.

## Claims

| Claim | Status | Dependencies / Notes on fidelity |
| --- | --- | --- |
| Theorem 2.1 (Effective Truncated Vojta Inequality) | [C] | External input: OpenAI, December 11, 2026, Theorem A. |
| Lemma 2.2 (Effective $abc$) | [W] | Direct deduction from Theorem 2.1 on $(\mathbb{P}^1, [0]+[1]+[\infty])$. |
| Lemma 2.3 (Joint radical inequality on $(\mathbb{P}^1)^s$) | [W] | Direct deduction from Theorem 2.1 on $(\mathbb{P}^1)^s$. |
| Lemma 2.4 (Truncated curve inequality) | [W] | Direct deduction from Theorem 2.1 on $(C, D)$ plus height equivalence ([HindrySilverman2000]). |
| Theorem A (Two-reading elliptic rigidity and $3$-full realizations) | [W] | Conditional on Theorem 2.1; uses cubic differential $\Omega = (\mathrm{d}z)^3/(z^2(z-1)^2)$ and explicit realization on $E' : Y^2 = X^3 + 9$. |
| Lemma 4.1 (Rational torsion of $E_D$) | [W] | Unconditional; Dirichlet's theorem and Nagell–Lutz / Mordell–Weil of $E_1$ ([Silverman2009]). |
| Theorem B(i) (Simultaneous gluing on one cubic twist) | [W] | Conditional on Theorem 2.1; spanning-tree gluing via Lemma 4.1 and Bézout. |
| Theorem 5.1 (Divisibility concentration for the zeta distribution) | [L] / [W] | The finite-divisor inequality and equality case are checked. Identification of finite density with the zeta probability law remains on paper. |
| Corollary 5.2 (Dual Jordan inequality and unique $1/B_k$ minimizer) | [L] / [W] | The inequality and primitive equality case are checked; the extension to scaled equality cases remains on paper. |
| Theorem B(ii) (Sharp $1/B_k$ union price and unique minimizer) | [W] | Conditional on Theorem 2.1; combines Theorem B(i) and Corollary 5.2. |
| Theorem C (Uniform prime distribution on a moving elliptic line) | [W] | Conditional on Theorem 2.1; formal-group monotonicity, Möbius inversion, and Jensen's inequality. |
| Proposition 6.1 (Characterization of $6/\pi^2$-extremal populations) | [W] | Conditional on Theorem 2.1; deduced from Theorem C. |
| Theorem 7.1 (Simultaneous geometry of critical triples) | [W] | Conditional on Theorem 2.1; fibre products, Abhyankar's lemma, and cyclic genus-$1$ twists. |
| Theorem D(i) (Classification of critical triples and mixtures) | [W] | Conditional on Theorem 2.1; CM endomorphism algebras $\mathbb{Q}(\sqrt{-3})$ and $\mathbb{Q}(i)$ ([Silverman2009]). |
| Theorem D(ii) (Positive shallow-prime tolerance $\delta(\tau) = \min(\tau/4, 1/(240D))$) | [W] | Conditional on Theorem 2.1; discreteness modulo $1/12$ on bounded-degree components of $Z$. |
| Corollary 7.2 (Uniform elliptic recovery on arbitrary-size threshold graphs) | [W] | Conditional on Theorem 2.1; pointwise spanning-tree gluing from Theorem D(ii). |
