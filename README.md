# Concentration of subset sums of divisors

[![DOI](https://zenodo.org/badge/github/1505994911.svg)](https://doi.org/10.5281/zenodo.25530433)

**Takuma Hasegawa** · [Paper (PDF)](paper/oeis-a033630.pdf) · [TeX source](paper/oeis-a033630.tex) · [Reading guide](proofs/README.md)

How many subsets of the positive divisors of an integer $n$ have sum $n$?
This is [OEIS A033630](https://oeis.org/A033630) for $n\ge 1$.
We count the singleton $\{n\}$ and use each divisor at most once.

Write $D(n)$ for the set of positive divisors, $d=|D(n)|$ and $L=\log d$.
The coefficient of $x^t$ in $\prod_{a\in D(n)}(1+x^a)$ counts subsets with sum $t$.
Theorem 1.1 states that uniformly as $d\to\infty$, the largest coefficient satisfies

```math
\max_{t\in\mathbb Z}\,[x^t]\prod_{a\in D(n)}(1+x^a)
\le 2^d\exp\left[-\left(\frac{1}{\log 2}-o(1)\right)L\log L\right].
```

All logarithms are natural. This improves the $O(2^d d^{-3/2})$ bound for the
coefficient at $t=n$ discussed by
[Lebowitz-Lockard and Vandehey, pp. 655–656](https://doi.org/10.7546/nntdm.2024.30.3.654-661).
The leading constant is sharp for the maximum over targets. Its sharpness at
$t=n$ remains outside the argument.

For example, when $n=60$ the polynomial has 12 factors. The coefficient at
$t=60$ is 35, while $t=66$ attains the maximum of 36.

## Reading the paper

Section 2 gives the modular estimate used throughout. Section 3 proves the
sharp bound for the full set of divisors. Section 4 treats arbitrary subsets
of at least $d^\delta$ divisors for fixed $0<\delta\le1$. This yields the
bound on intersections with generalized arithmetic progressions in Corollary 1.3.
The [reading guide](proofs/README.md) works through the count for 60.

## Reproduce the checks

[Direct.lean](lean4/Direct.lean) verifies the [counting step](proofs/README.md#what-lean-checks)
for given layers and residue bounds. The layer construction, Fourier estimate,
asymptotics, and progression argument are proved on paper.

With Nix flakes enabled, run the finite examples and check the Lean module
from the repository root.

```sh
nix develop "path:$PWD#paper" -c python3 scripts/check.py
nix develop "path:$PWD" -c sh lean4/check.sh
```

The [Python checks](scripts/check.py) test the modular product bound on
8,182 subsets and the layer construction on 27,874 nonempty subsets.
See the [test ranges and example output](proofs/README.md#finite-checks).

## Rebuild the PDF

Run these commands from the repository root to build the PDF in a temporary directory.

```sh
build_dir=$(mktemp -d)
nix develop "path:$PWD#paper" -c latexmk -pdf -interaction=nonstopmode \
    -halt-on-error -outdir="$build_dir" paper/oeis-a033630.tex
echo "$build_dir"
```

[Citation metadata](CITATION.cff)
