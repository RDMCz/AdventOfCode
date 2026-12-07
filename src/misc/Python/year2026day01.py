from collections import Counter
from math import prod


def run(lines):
    nums = [k for k, _ in Counter([int(x) for x in lines]).most_common()]
    print("Part 1:", prod(nums[:3]))
    print("Part 2:", prod(nums[-3:]))
