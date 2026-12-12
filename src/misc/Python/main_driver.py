# PyCharm: ignore[calling-non-callable]
# type: ignore[unreachable-code]
import pathlib

import ultraimport

__PATH = pathlib.Path(__file__).parent / "input"

__YEAR = 2026


def get_input_lines(input_id):
    with open(__PATH / (input_id + ".txt"), "r", encoding="utf-8") as file:
        return [line.rstrip() for line in file]


def run_with_input(module, input_id):
    ultraimport(f"__dir__/{module}.py").run(get_input_lines(input_id))


if __name__ == "__main__":
    match __YEAR:
        case 2024:
            print("\n== Year 2024 Day 07 ==")
            run_with_input("year2024day07part2", "year2024day07")

            print("\n== Year 2024 Day 13 ==")
            run_with_input("year2024day13part2", "year2024day13")

            print("\n== Year 2024 Day 19 ==")
            run_with_input("year2024day19part2", "year2024day19")

        case 2026:
            print("\n== Year 2026 Day 01 ==")
            run_with_input("year2026day01", "year2026day01")

            print("\n== Year 2026 Day 06 ==")
            run_with_input("year2026day06part2", "year2026day06")
