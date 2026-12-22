"""Count the pebbles listed in a text file.

Each line is "color, size". Lines that start with # are notes and are skipped.

    python3 pebbles.py pebbles.txt
"""
import sys
from collections import Counter


def read_pebbles(lines):
    """Return a list of (color, size) pairs from the given lines."""
    pebbles = []
    for line in lines:
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        color, size = (part.strip() for part in line.split(",", 1))
        pebbles.append((color, int(size)))
    return pebbles


def count_colors(pebbles):
    """Return how many pebbles there are of each color."""
    return Counter(color for color, _ in pebbles)


def main(path):
    with open(path, encoding="utf-8") as handle:
        pebbles = read_pebbles(handle)
    print(f"{len(pebbles)} pebbles")
    for color, count in sorted(count_colors(pebbles).items()):
        print(f"  {color}: {count}")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "pebbles.txt")


def average_size(pebbles):
    """Return the average pebble size in millimeters. Not wired up yet."""
    return sum(size for _, size in pebbles) / len(pebbles)
