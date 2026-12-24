# Finite certificates for the entire deficit curve — research draft

Jason Gray · The Price of Reuse follow-up · December 2026.

[Research note](finite-deficit.md) · [exact finite checks](finite_deficit.py) · [source provenance](SOURCE-BLOBS.tsv).

Let $\mu$ be a positive finite atomic measure supported on finitely many positive rates. The returned value at a chosen rational positive $x$ is
$
F(x)=\int\psi(\lambda x)\,d\mu(\lambda),\qquad
\psi(t)=\begin{cases}t,& t\le1,\\ 1+\log t,&t>1.\end{cases}
$

The note gives an adaptive terminating reconstruction procedure in **exact real arithmetic with logarithms and equality tests**, with no prior count, separation or range bound. Four readings certify a rate-free interval by concavity of $xF'(x)$; a strict Jensen equality then certifies a single atom in each interval between cuts. For $k$ distinct positive rates the final transcript can be reduced to $4(k+1)$ readings. This is not a bound on the number of readings taken during search. Atoms at zero are invisible, and fixed noisy observations cannot certify an unrestricted support count.

The motivating original band inversion uses the normalized defect $F(x)=D_A(1/(Hx))/(Hw)$ in a fixed linear menu model. In the finite invariant-factor situation its derivative obeys $xF'(x)=\sum_j\min(\lambda_jx,1)$, with $\lambda_j$ the nonnegative Smith valuations. The positive rates can then be recovered by the theorem, with the zero count determined by the separately known rank. The extension to profile prices is under the original band hypotheses; the measure reconstruction theorem itself has the exact model stated in the note. Links from the exact original markdown into that wider working research collection may not resolve publicly; the four-reading and Jensen arguments are included in full here.

To replay:

```sh
sha256sum -c SHA256SUMS
python3 -B finite_deficit.py
```

A fresh execution of this exact script passed **126 exact dyadic inversions**, including the fit/gap and multiplicity checks. These are examples, not a general proof verification. The note's general proof is written mathematics, not a complete independent or Lean audit. No noise-stable support-count theorem, complexity bound or numbered paper replacement is claimed.
