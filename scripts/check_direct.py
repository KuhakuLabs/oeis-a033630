from collections import Counter
from itertools import combinations

from sympy import divisors, factorint


def counts(weights, modulus=None):
    ways = Counter({0: 1})
    for weight in weights:
        shifted = Counter()
        for value, count in ways.items():
            total = value + weight
            shifted[total if modulus is None else total % modulus] += count
        ways.update(shifted)
    return ways


def check(n, weights):
    ways = counts(weights)
    remaining = weights
    product_bound = 1
    support_bound = 1
    for p, exponent in sorted(factorint(n).items(), reverse=True):
        for _ in range(exponent):
            layer = [w for w in remaining if w % p]
            remaining = [w // p for w in remaining if w % p == 0]
            residues = counts(layer, p)
            assert len(residues) >= min(p, 1 + len(layer))
            product_bound *= max(residues.values())
            support_bound *= len(residues)
    assert remaining in ([], [1])
    support_bound *= 1 + len(remaining)
    assert len(ways) >= support_bound, (n, weights)
    assert max(ways.values()) <= product_bound, (n, weights)
    assert sum(ways.values()) == 2 ** len(weights)
    return ways[n], max(ways.values()), product_bound, len(ways), support_bound


def main():
    if not __debug__:
        raise RuntimeError("Enable Python assertions to run these checks.")
    tested = 0
    for n in range(1, 61):
        weights = divisors(n)
        for size in range(len(weights) + 1):
            for subset in combinations(weights, size):
                check(n, list(subset))
                tested += 1
    print("subsets for n=1..60", tested)
    print("n, pdd, peak, upper, support, lower")
    for n in [*range(1, 1001), 1024, 2310, 30030]:
        result = check(n, divisors(n))
        if n in (1, 2, 6, 12, 60, 360, 1024, 2310, 30030):
            print(n, *result)


if __name__ == "__main__":
    main()
