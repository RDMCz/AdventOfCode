# This solution is taylor-made for my input
# Input-dependant code is marked with comments
# Additional logic could be implemented to make it universal, but this is enough for me for now :)

from collections import defaultdict
from math import ceil, sqrt


def run(lines):
    neighs = defaultdict(set)
    for line in lines:
        parts = line.split("-")
        left = int(parts[0])
        for right_str in parts[1].split(","):
            right = int(right_str)
            neighs[left].add(right)
            neighs[right].add(left)

    coors: dict[tuple[int, int], int] = {(0, 0): 2026}

    neighs2026 = list(neighs[2026])
    #                          ↓ These indexes may have to be shuffled
    coors[(1, 0)] = neighs2026[0]
    coors[(0, 1)] = neighs2026[1]
    coors[(-1, 0)] = neighs2026[3]
    coors[(0, -1)] = neighs2026[2]

    done = set(neighs2026)
    done.add(2026)

    no_change = False

    grid_area = 1681  # ← Number of elements in the grid
    grid_side_len = ceil(sqrt(grid_area))

    while not no_change:
        no_change = True
        for y in range(-grid_side_len, grid_side_len):
            for x in range(-grid_side_len, grid_side_len):
                yx_neighs = [coors[(iy, ix)]
                             for iy, ix in [(y + 1, x), (y, x + 1), (y - 1, x), (y, x - 1)]
                             if (iy, ix) in coors]

                if (y, x) not in coors:
                    if len(yx_neighs) > 1:
                        intersect = neighs[yx_neighs[0]].intersection(neighs[yx_neighs[1]])
                        for number in intersect:
                            if number not in done:
                                coors[(y, x)] = number
                                done.add(number)
                                no_change = False
                else:
                    if len(yx_neighs) == 3:
                        numbers = list(neighs[coors[(y, x)]].difference(set(yx_neighs)))
                        if len(numbers) > 0:
                            number = numbers[0]
                            for iy, ix in [(y + 1, x), (y, x + 1), (y - 1, x), (y, x - 1)]:
                                if (iy, ix) not in coors:
                                    coors[(iy, ix)] = number
                                    done.add(number)
                                    no_change = False

    print("Part 2:")
    for k, v in coors.items():
        # (Input dependant)
        if v == 1:
            print(f"\t{47 - k[1]},{30 - k[0]}")
        elif v == 2:
            print(f"\t{29 - k[1]},{59 - k[0]}")
        elif v == 3:
            print(f"\t{56 - k[1]},{35 - k[0]}")
