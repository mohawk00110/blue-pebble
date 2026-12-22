import unittest

from pebbles import count_colors, read_pebbles


class PebbleTests(unittest.TestCase):
    def test_skips_notes_and_blank_lines(self):
        lines = ["# a note", "", "gray, 12"]
        self.assertEqual(read_pebbles(lines), [("gray", 12)])

    def test_counts_each_color(self):
        pebbles = [("gray", 1), ("white", 2), ("gray", 3)]
        self.assertEqual(count_colors(pebbles), {"gray": 2, "white": 1})

    def test_most_common_color_first(self):
        pebbles = [("white", 1), ("gray", 2), ("gray", 3)]
        self.assertEqual(count_colors(pebbles).most_common(1), [("gray", 2)])


if __name__ == "__main__":
    unittest.main()
