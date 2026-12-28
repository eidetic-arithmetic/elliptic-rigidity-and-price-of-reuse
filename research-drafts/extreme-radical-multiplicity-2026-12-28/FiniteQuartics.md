# An exact count with a denominator cutoff

**Jason Gray and Nick Etz** · With OpenAI ChatGPT assistance and Luna readers

[Guide](README.md) · [Counter](quartic_count.py) · [Independent small-range checks](mean_checks.py)

For [Quartic (2)](Quartic.md#a-single-integer-per-triple), restrict to $0<r<s\le5001$ odd and coprime. There are 672 pairs with a nonempty budget interval, giving 672 distinct radicals in total. Among integer budgets the largest simultaneous count is **109**, first at **16,399,646,025,270**. Thus the unrestricted count at this budget is at least 109. The finite computation gives no global upper bound.

| Budget | Distinct radicals with this cutoff |
|---:|---:|
| 210 | 1 |
| 10,000 | 1 |
| 1,000,000 | 4 |
| 100,000,000 | 13 |
| 10,000,000,000 | 20 |
| 1,000,000,000,000 | 72 |
| 100,000,000,000,000 | 54 |

Run from the repository root with Python 3. The table of radicals uses quadratic memory in the cutoff.

~~~sh
python3 -B quartic_count.py --limit 5001 210 10000 1000000 100000000 10000000000 1000000000000 100000000000000
~~~

Put $u=(s+r)/2,v=(s-r)/2$. The five integers $r,s,u,v,u^2+v^2$ are pairwise coprime. Indeed $u,v$ are coprime of opposite parity, and the last integer is odd and could share only two with $u\pm v$. Exactly one of $u,v$ is even. Therefore
$$
 \operatorname{rad}(rs(s^4-r^4))=
 \operatorname{rad}(r)\operatorname{rad}(s)\operatorname{rad}(u)
 \operatorname{rad}(v)\operatorname{rad}(u^2+v^2).
$$
All five table indices are at most the cutoff squared. Each pair contributes on the closed integer interval $[Q,u^4]$ when nonempty. With a given $Q$ all intervals start together, so keep just the greatest endpoint before sweeping the sorted additions at $Q$ and removals at $u^4+1$. This counts distinct radicals without assuming that any asymptotic uniqueness threshold has been reached.
