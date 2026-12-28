# How repeated multiplication can increase the exponent

**Jason Gray and Nick Etz** · Research notes with OpenAI ChatGPT and Luna assistance

[Guide](README.md) · [Single array](OutputCount.md) · [All multipliers](AllMultipliers.md)

## Why the number of generations matters

One complete square of $N$ inputs, even if every cell gives a different answer, has only $N^2$ outputs. Its log count increases by a factor of two at most, so the double-log exponent cannot increase. This observation alone says little about $\lceil\log_2 T\rceil$ successive squarings of populations, where $T=\log Y$. We allow even greater depths, arbitrary reuse, intermediate results at other budgets, and a choice of orientation at each use.

Consider positive primitive sums with radical $q\le MC$ for fixed $M$. At one operation take two such sums and an ordered ratio from each as in [Shared depth](SharedDepth.md#a-formula-on-the-original-population). Put $t=\max(1,h(x),h(y))$, where heights are logarithmic. Fix $K,L\ge1$, $0<\alpha<1$. Require
$$
 \min(h(x),h(y))\ge t/K,\qquad
 z=\lambda x^a y^b,\quad 1\le|a|,|b|\le L,\quad h(\lambda)\le c t.
$$
Here $\lambda$ is any nonzero rational, the powers are integers and the output, sorted after reduction, must be another such sum. Three marked values are excluded. The positive constant $c$ depends only on $M,K,L,\alpha$. Take $r$ as the log radical of the numerator times denominator. Use the actual ratio $z$ **before sorting** in the following rule.

* If $r(z)\ge\alpha t/4$, allow all multipliers. Call this a free step.
* Otherwise allow up to $D$ output sums per ordered pair of input sums, on a list fixed for that pair throughout the construction. All these lists may be designed together after inspecting the desired family. Call this a charged step. Only if **both** $r(x),r(y)<\alpha t$ call it a branching step.

Begin with any $N_0\ge1$ seeds. Unfold any finite computation into a tree with repeated subtrees allowed. Count distinct sums obtainable at depth at most $d$ using at most $b$ branching and $l$ charged steps on each path. Include all allowed choices and all depths up to the cutoff. The count $N$ satisfies
$$
 \boxed{\log(2+N)\ll_{M,K,L,\alpha}
      2^b\big(\log(2+N_0)+d+l\log(2D)\big).}                 \tag{1}
$$
No height restriction on seeds or global comparison across levels is needed. In particular a single fixed list of accepting cells at a given budget is unnecessary. The output count may be restricted to any desired final budget.

## A description that forgets an entire input

Put $X=x^a$, $V=y^{-b}$. Each powered ratio has $s=\log q-h$ bounded above by a fixed constant by the power estimate in [All multipliers](AllMultipliers.md#a-bounded-list-against-every-multiplier-at-once). The same is true of $z$, since its sorted height differs from its projective height by at most a factor of two. We have
$$
 z=\lambda X/V,\qquad r(X)=r(x),\quad r(V)=r(y),\qquad
 r(z)\le r(X)+r(V)+2ct .
$$
The analogous inequalities hold cyclically by solving the relation in the other two ways.

At a free step some parent has $r\ge\alpha t/12$ if $c\le\alpha/24$. Also $\alpha t/8\le h(z)\le(2L+1)t$. Fix this parent. The other parent is an allowed output of the bounded partner theorem on this parent and $z$, with inversion and reciprocal multiplier as needed. For instance $V=\lambda X/z$ and $X=\lambda^{-1}zV$. Hence **only boundedly many $z$ are possible given this one parent**, even allowing every other parent at all comparable heights. Use (1) of All multipliers at the scale $t$ with fixed enlarged comparison constant and support fraction $\alpha/12$. The exceptional curve is fixed independently of $t$. Taking finitely many orientations, powers and inverse images leaves a uniform bound. For the bounded initial range of $t$ finiteness suffices.

At a charged nonbranching step one parent has $r\ge\alpha t$. The other then has $r\ge\alpha t/2$. Thus given the first one, the other lies in a bounded list by the same theorem. After identifying it, the prescribed output list costs at most $\lceil\log_2 D\rceil$ bits. Only at a branching step do we retain both subtrees.

Read the resulting tree in prefix order, using a fixed number of bits for the node type, choice of side and any bounded list indices, a fixed-length index at each seed and the extra output index at charged nodes. A list can be ordered by height and lexicographically. An existence bound suffices for this counting argument. Neither the tree nor the exceptional partners require an effective search algorithm. The tree has at most $2^b$ leaves, at most $(d+1)2^b$ nodes, and at most $l2^b$ charged nodes by summing over root-to-leaf paths. Each code determines at most one sum. Counting the bit strings gives (1).

## The exponent and its stress tests

Suppose $\log(2+N_0)+d+l\log(2D)\le T^{1/2+o(1)}$. Then $b=o(\log T)$ suffices for the upper half. With $D=1$ this permits depth $T^{1/2+o(1)}$ and unrestricted reuse of intermediate outputs. With intermediate log heights $O(T)$, arbitrary multipliers of log height at most $O(\sqrt T)$ fit on lists with $\log D=O(\sqrt T)$, allowing $l=T^{o(1)}$. The lists at free steps are always unrestricted within the stated $ct$ allowance. Even a union of $\exp(T^{1/2+o(1)})$ such constructions satisfies the upper half under uniform bounds.

Conversely to obtain $\log N\ge T^{1/2+\delta}$ under this cost bound, for every fixed $0<\eta<\delta$ all but a negligible fraction of these hits require a path with at least $(\delta-\eta)\log_2 T$ branching steps in **every** allowed construction from the given seeds and lists. This follows by applying (1) with that cutoff. The same proof works after the [two strategic deletions](../../ops/repo-map-2026-12/research-opportunities/Tour-Handoff.md#start-with-the-survivors), even allowing deleted points as intermediate inputs. On [balanced three-mark populations](Certificates.md#two-expensive-families) all orders have large pair support, whereas [random supports](RandomSupports.md) allow low-cost ratios. The distinction applies at each node, relative to its own input scale.

Branching really can occur at unbounded depth. Take the sign-pattern subfamily of [the quadratic construction](OutputCount.md#quadratic-image-with-two-small-supports) before the greedy selection, of size $\exp(\Omega(m))$, with $U=p^2\log^2 p$. Put $n=2^{\lfloor\log_2\log m\rfloor}$. We can retain $R=\lfloor\exp(c_0 m/n)\rfloor$ fractions with distinct products of multisets of length $n$, for an absolute small $c_0>0$. In adjoining a new positive fraction $v$ to $j$ chosen ones, a nontrivial collision requires $v^a$ equal to a ratio of two old products of length at most $n$, for $1\le a\le n$, after cancellation. There are at most $n(j+1)^{2n}$ forbidden values by padding with ones. Equal new multiplicities would already give a collision on old products of the same length, ruled out by padding both with a common old fraction. Thus greedy selection reaches $R$.

Multiply in balanced binary trees. At every length $k=1,2,4,\ldots,n$ the denominator $B$ is between $J^k$ and $(2J)^k$ and the radical is at most $k(k_0+1)2^{-m}B$, where $k_0$ denotes the common anchor exponent called $k$ in Output count. This is at most $J^k$ for large $m$. The budget $J^k$ works simultaneously at each level, the inputs of every node have comparable log heights, and one ordinary product per pair suffices. All steps branch for every fixed $\alpha>0$ eventually. There are $\binom{R+n-1}{n}$ different final hits. With $T=n\log J$ their log count is $\Theta(m)=T^{1/2+o(1)}$, and of order $2^b\log R$ for $b=\log_2 n$. The entire construction uses one cheap prime list and fails the deletions. It shows why forgetting a parent at **every** step would be false.

The unrestricted upper exponent remains one. No generation theorem for an arbitrary population with the stated path bounds has been established.
