from fractions import Fraction
from itertools import product
from math import prod

from sympy import factorint


# With delta = 1/2, gamma = delta/32. The cutoffs are d^(1/4) and d^(1/8).
GAMMA = Fraction(1, 64)


def retained_rows(node, coordinate, width, d):
    rows = [[] for _ in range(width)]
    for vector in node:
        rows[vector[coordinate]].append(vector)
    return [
        row for row in rows
        if row and (width**8 >= d or len(row) * width >= GAMMA * len(node))
    ]


def choose_branch(rows, size):
    for h, row in enumerate(rows):
        weight = GAMMA / (h * (h + 1)) if h else 1 - GAMMA
        if len(row) >= size * (1 - GAMMA) * weight:
            return h
    raise AssertionError(f"No eligible branch for node of size {size}")


def layer_bounds(node, factors, values):
    d = len(values)
    support = 1
    probability = Fraction(1)
    for i, (p, exponent) in enumerate(factors):
        if len(node)**4 < d:
            break
        rows = retained_rows(node, i, exponent + 1, d)
        h = choose_branch(rows, len(node))
        for layer in rows[:h]:
            histogram = [1] + [0] * (p - 1)
            for vector in layer:
                unit = values[vector] // p**vector[i]
                assert unit % p != 0
                histogram = [
                    count + histogram[(r - unit) % p]
                    for r, count in enumerate(histogram)
                ]
            support *= min(p, len(layer) + 1)
            probability *= Fraction(max(histogram), 2**len(layer))
        node = rows[h]
    return support, probability


def sum_counts(weights):
    counts = [1]
    for weight in weights:
        counts.extend([0] * weight)
        # Descending updates prevent reusing the same divisor.
        for t in reversed(range(weight, len(counts))):
            counts[t] += counts[t - weight]
    return counts


def check(n):
    factors = sorted(factorint(n).items())
    vectors = list(product(*(range(e + 1) for _, e in factors)))
    d = len(vectors)
    if d > 12:  # Limit the cost of enumerating all 2^d - 1 nonempty subsets.
        return 0
    values = {
        vector: prod(p**a for (p, _), a in zip(factors, vector))
        for vector in vectors
    }
    assert len(set(values.values())) == d and all(n % v == 0 for v in values.values())
    for mask in range(1, 1 << d):
        subset = [v for j, v in enumerate(vectors) if mask >> j & 1]
        counts = sum_counts(values[v] for v in subset)
        support, probability = layer_bounds(subset, factors, values)
        assert sum(count > 0 for count in counts) >= support, (n, mask)
        assert max(counts) <= probability * 2**len(subset), (n, mask)
    return 2**d - 1


def main():
    if not __debug__:
        raise RuntimeError("Enable Python assertions to run these checks.")
    # Small d never exercises pruning. With d=512, a singleton falls below
    # the cutoff when the parent has 129 elements, but survives at equality.
    node = [(0, 0)] + [(1, j) for j in range(128)]
    assert len(retained_rows(node, 0, 2, 512)) == 1
    assert len(retained_rows(node[:-1], 0, 2, 512)) == 2
    print("nonempty subsets for n=1..100, d<=12", sum(check(n) for n in range(1, 101)))


if __name__ == "__main__":
    main()
