# Reading the proof

[Paper (PDF)](../paper/oeis-a033630.pdf) · [Source](../paper/oeis-a033630.tex) · [Reproduce the checks](../README.md#reproduce-the-checks)

## How the sections fit together

Both arguments start with the same residue estimate. For all divisors,
one can remove prime factors directly. For a subset, one must first find
groups of divisors that impose useful congruences.

- **§1** states Theorems 1.1 and 1.2 and deduces Corollary 1.3 from Theorem 1.2.
- **§2** bounds a single residue probability in Lemma 2.1 and combines several
  bounds in Lemma 2.2.
- **§3** applies Lemma 2.1 repeatedly and uses primorials to establish sharpness
  in Theorem 1.1.
- **§4** constructs the layers required by Lemma 2.2 to prove Theorem 1.2.

## 1. What does the bound measure?

For a finite set $A$ of positive integers, let $\rho(A)$ be the largest
probability of any one sum when each member of $A$ is independently chosen
with probability $1/2$. Each subset then has probability $2^{-|A|}$.
For $A=D(n)$ the number of partitions counted by
[OEIS A033630](https://oeis.org/A033630) is at most $2^d\rho(D(n))$,
where $d=|D(n)|$. We use $n\ge1$.

The parameter tending to infinity is $d$. A large prime $n$ still has just
two divisors. For $n=1$ there are two possible sums, 0 and 1, each with
probability $1/2$. Neither example calls for evaluating $\log\log d$.

Set $L=\log d$. The [paper](../paper/oeis-a033630.pdf) considers two cases.

| Allowed set | Lower bound on $-\log\rho(A)$ as $d\to\infty$ |
| --- | --- |
| All divisors | $(1/\log 2-o(1))L\log L$ |
| Any subset of at least $d^\delta$ divisors, fixed $0<\delta\le1$ | $c_\delta L\log L$ for some $c_\delta>0$ |

Both estimates imply $\rho(A)<d^{-C}$ for any fixed $C>0$ once $d$ is large
enough, since $\log L$ eventually exceeds every fixed constant.
The second estimate survives arbitrary deletions down to the stated threshold.
One cannot infer it just by removing factors from the full generating polynomial.
For instance, a singleton always has maximum probability $1/2$.

### Why require a size bound on progressions?

[Lebowitz-Lockard and Vandehey](https://doi.org/10.7546/nntdm.2024.30.3.654-661)
ask on pp. 655–656 about covering divisors by few arithmetic progressions.
The single progression $1,2,\ldots,n$ always works if length is unrestricted.
A relevant scale comes from [Nguyen and Vu, Theorem 2.1](https://arxiv.org/pdf/1004.3967).
For fixed $C>0$, maximum probability at least $d^{-C}$ would put at least
half the divisors in a generalized arithmetic progression of bounded rank
and polynomial cardinality. Here one takes the exceptional fraction $1/2$.
Their random signs give the same maximum probability because a signed sum
is twice the corresponding subset sum minus the sum of all the weights.

Corollary 1.3 rules out even $d^\delta$ divisors in such a progression
for each fixed $\delta>0$ and sufficiently large $d$. Its argument uses the
subset estimate directly and is independent of the inverse theorem.

## 2. How residues control exact sums

Suppose the sum has the form $X+pY$, where $X$ and $Y$ use disjoint groups of
independent choices. For a fixed target $t$, only $X\equiv t\pmod p$ can work.
Each admissible value $x$ leaves a single target $(t-x)/p$ for $Y$.
Thus an upper bound on the number of choices in any residue class of $X$
multiplies an upper bound on the number of choices giving any one value of $Y$.
The required target changes with $x$, so the second bound must be uniform.

### A calculation for 60

At each step, use the divisors indivisible by $p$ for $X$. Divide all other
divisors by $p$ before continuing. The table lists the counts of subsets
of the current layer in residue order starting at zero.

| Current integer | $p$ | Weights for $X$ | Residue counts |
| --- | --- | --- | --- |
| 60 | 5 | 1, 2, 3, 4, 6, 12 | 13, 13, 13, 13, 12 |
| 12 | 3 | 1, 2, 4 | 3, 3, 2 |
| 4 | 2 | 1 | 1, 1 |
| 2 | 2 | 1 | 1, 1 |

At 1 the two choices give distinct sums 0 and 1. The maximum count is therefore
at most $13\cdot3\cdot1\cdot1\cdot1=39$. Taking one representative per occupied
residue instead gives at least $5\cdot3\cdot2\cdot2\cdot2=120$ distinct totals.
Indeed, the first residue determines the first representative. Subtract it
and divide by the modulus to decode the remaining choices. The exact maximum
and number of distinct totals are 36 and 169, respectively.

### Passing from counts to probabilities

For $N\ge1$ weights prime to $p$, conditioning on all choices except one
gives an upper bound of $1/2$ for any residue. For large $p$ and $N$,
the paper obtains the additional bound $1/p+\sqrt{2/(\pi N)}$.
For weights $u_j$ write $f(v)=|\cos(\pi v/p)|$, which has period $p$.
At frequency $v$ the Fourier product has absolute value
$\prod_{j=1}^N f(vu_j)$. Apply the arithmetic–geometric mean inequality to
the $N$ numbers $f(vu_j)^N$ and then average over $v$ to obtain

$$
\frac1p\sum_{v=0}^{p-1}\prod_{j=1}^N f(vu_j)
\le \frac1N\sum_{j=1}^N\frac1p\sum_{v=0}^{p-1} f(vu_j)^N
=\frac1p\sum_{v=0}^{p-1}f(v)^N.
$$

The equality holds because multiplication by each $u_j$ permutes the residues.
The zero frequency contributes $\frac1p$. A Gaussian integral bounds the rest.
For an empty layer the sole sum is zero and the probability bound is 1.

## 3. Choosing the primes for the full divisor set

Write $M(n)=\rho(D(n))$. Each prime removal in
the example for 60 bounds $M(n)$ by a factor times $M(n/p)$.
The factor is always at most $1/2$. For $n=p^a$ this already gives
$M(n)\le 2^{-a-1}$ because $M(1)=1/2$. Equality holds by uniqueness of
base-$p$ expansions with digits in $\{0,1\}$.

More generally, write $\Omega$ for the number of prime factors with
multiplicity. If $\Omega\ge 3L\log L$, the same iteration suffices since
$3\log 2>1/\log 2$. The interesting case has fewer factors. We want
about $L/\log 2$ removals, each contributing about $\log L$ to
$-\log M(n)$.

### Keeping enough divisors available

Put $s=\lfloor L/(\log L)^2\rfloor$. Each exponent plus one is at most
$1+\Omega$, so the number of distinct primes is at least
$L/\log(1+\Omega)>s$ for large $L$. Keep the smallest $s$ distinct primes
with all their powers in a factor $m$. Remove the other primes one at a time.

- Each prime removed exceeds $s$. Every divisor of $m$ is still present and
  coprime to that prime. There are at least $2^s$ such divisors, so the
  modular probability is at most $1/s+2^{-s/2}\le 2/s$ eventually.
- The retained factor has $\log |D(m)|\le s\log(1+\Omega)=o(L)$.
  Removing one prime decreases the divisor count by a factor of at most two.
  Hence at least $(L-o(L))/\log 2$ removals occur before reaching $m$.

Multiplying the probabilities and using $M(m)\le1$ now gives the desired
exponent since $\log(s/2)=\log L-2\log\log L+O(1)$.

### Why the constant cannot increase

For a positive integer $u$, the exponent of $p$ in $\binom{2u}{u}$ is
a sum of zeros and ones, one term per power $p^j\le2u$ with $j\ge1$.
Thus $p^{v_p(\binom{2u}{u})}\le2u$ for every prime $p\le2u$.
Multiplying gives $\binom{2u}{u}\le(2u)^{\pi(2u)}$, where $\pi$ counts primes.
Comparing with the average $\frac{4^u}{2u+1}$ at $u=\lceil2k\log k\rceil$
gives the estimate $p_k=O(k\log k)$ used in [the paper](../paper/oeis-a033630.pdf).

For the product $n$ of the first $k$ primes, $d=2^k$ and
$\log n\le k(\log k+O(\log\log k))$. All sums lie in the integer interval
$[0,nd]$, so $M(n)\ge\frac{1}{nd+1}$. Combining this with the uniform
upper bound on $M(n)$ and using $L=k\log 2$ gives

$$
\left(\frac1{\log 2}-o(1)\right)L\log L
\le -\log M(n)\le \log(nd+1)
\le \left(\frac1{\log 2}+o(1)\right)L\log L.
$$

This establishes sharpness for the maximum over targets. The pigeonhole
argument gives no matching lower bound at the prescribed sum $n$.

## 4. Finding layers in a subset

When $A\subseteq D(n)$, a whole group of divisors needed by the
argument of Section 3 may be missing. Instead, write each member
of $A$ as its vector of prime exponents and successively fix coordinates.
For a fixed $0<\delta\le1$, start with $|A|\ge d^\delta$ and stop once
fewer than $d^{\delta/2}$ vectors remain.

### Following one branch

At prime $p_i$ group the current $S$ vectors by exponent. Remove empty
groups and, if $m_i=1+v_{p_i}(n)<d^{\delta/4}$, also groups smaller than
$\gamma S/m_i$, where $\gamma=\delta/32$. This costs at most $\gamma S$
vectors. Index the surviving groups by increasing exponent, starting at zero.

For example, suppose the surviving exponents are 0, 2 and 5. Following
branch 2 means keeping exponent 5 and recording two layers, at 0 and 2.
Every later layer then consists of multiples of $p_i^5$. The missing
exponents do not affect the congruence argument. Choices on all unrecorded
elements are fixed before revealing the recorded layers.

Give branch 0 weight $1-\gamma$ and branch $h\ge1$ weight
$\gamma/(h(h+1))$. These weights sum to one over all nonnegative indices by
telescoping. Some branch $h_i$ therefore has size at least
$(1-\gamma)w_{h_i}S$. Follow it, recording the $h_i$ earlier surviving
groups as separate layers. A step with $h_i=0$ keeps at least
$(1-\gamma)^2 S$ elements, so it makes little progress toward stopping.

### Accounting for the decrease in size

Section 4 of [the paper](../paper/oeis-a033630.pdf) bounds the decrease in log size
at each step by $4\gamma+K\log(1+h_i)$ with $K=2+\log(1/\gamma)/\log 2$.
Since $k\le\frac{L}{\log 2}$ and $\log 2>\frac12$, the constant terms
together contribute at most

$$
4\gamma k=4\cdot\frac{\delta}{32}k
\le\frac{\delta L}{8\log 2}<\frac{\delta L}{4}.
$$

The total decrease exceeds $\frac{\delta L}{2}$.
Thus $\sum_i\log(1+h_i)\ge bL$ with $b=\frac{\delta}{4K}$.

For $p_i\ge\sqrt L$ and $m_i<d^{\delta/4}$ each recorded layer has at
least $\gamma d^{\delta/4}$ members. If these coordinates account for
at least $bL/2$ of the sum, there are at least $bL/2$ such layers and each
costs a factor at most $L^{-1/4}$ for large $L$.
Otherwise at most $\sqrt L+4/\delta$ exceptional coordinates account for
more than $bL/2$. One of them has $\log(1+h_i)$ at least a positive constant
depending on $\delta$ times $\sqrt L$. This yields at least $L\log L$
layers eventually, each costing a factor at most $1/2$.

### Counting possible sums inside a progression

Suppose $A=D(n)\cap Q$ with $Q$ a generalized arithmetic progression of
rank at most $R$ and cardinality at most $d^B$. Each nonzero generator
has at most $d^B$ coefficient choices, as seen by fixing every other
coordinate. Choose one representation for each element, even if several
are possible. In subset sums the translation can occur 0 through $d$ times
and the coefficient of each generator has at most $1+d^{B+1}$ choices.
The support therefore has size at most $(d+1)(1+d^{B+1})^R$.

If $|A|\ge d^\delta$, the support must have size at least
$1/\rho(A)\ge\exp(c_\delta L\log L)$ because all probabilities sum to one.
This exceeds the polynomial bound for fixed $R,B$ and sufficiently large $d$.

Fix $B>0$ and let $m(d)=d^{o(1)}$ bound the number of ordinary progressions,
each of length at most $d^B$. For any $\varepsilon>0$ put
$\alpha=\min\{\frac{\varepsilon}{2},1\}$. Eventually $m(d)\le d^\alpha$,
with a threshold depending on $m$ and $\varepsilon$. Corollary 1.3 with
$R=1$ and $\delta=\alpha$ gives fewer than $d^\alpha$ divisors per progression
above a threshold depending only on $B$ and $\varepsilon$. Beyond both
thresholds the union contains fewer than $d^{2\alpha}\le d^\varepsilon$
divisors, uniformly over the choices of progressions.

## What Lean checks

[Direct.lean](../lean4/Direct.lean) stores one list entry per choice, retaining
multiplicities. Theorems `combine_bound` and `product_bound` handle a single
split and a list of splits. Theorems `unique_total` and `number_of_choices`
justify the decoding and counting argument for lists with distinct residues.
The last choices 0 and 1 in the example for 60 can be represented by an extra layer modulo 2
followed by the empty list of layers, whose sole total is zero.
Only positivity of the modulus is needed in the formal counting step.

## Finite checks

- [check_direct.py](../scripts/check_direct.py) checks 8,182 subsets for $1\le n\le60$, including empty subsets. It also tests full divisor sets for $1\le n\le1000$ and $1024,2310,30030$. The row for 60 reads `60 35 36 39 169 120` in the order $n$, count at $n$, maximum count, upper bound, number of distinct sums, lower bound.
- [check_tree.py](../scripts/check_tree.py) checks 27,874 nonempty subsets for $1\le n\le100$ with $d\le12$ using $\delta=1/2$.
