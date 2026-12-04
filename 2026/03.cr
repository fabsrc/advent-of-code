# https://adventofcode.com/2026/day/3

alias Position = Tuple(Int32, Int32)

def get_tree_positions(rows : Array(String)) : Set(Position)
  positions = Set(Position).new

  rows.each_with_index do |row, y|
    row.each_char_with_index do |c, x|
      positions << {x, y} if c == '#'
    end
  end

  positions
end

# Part 1
def count_squares(rows : Array(String)) : Int32
  tree_positions = get_tree_positions(rows)

  tree_positions.sum do |(ax, ay)|
    tree_positions.count do |(bx, by)|
      size = bx - ax

      by == ay && size > 0 &&
        tree_positions.includes?({ax, ay + size}) &&
        tree_positions.includes?({bx, by + size})
    end
  end
end

# Part 2
def count_rotated_squares(rows : Array(String)) : Int32
  tree_positions = get_tree_positions(rows)

  tree_positions.sum do |(ax, ay)|
    tree_positions.count do |(bx, by)|
      dx = bx - ax
      dy = by - ay

      dx > 0 && dy >= 0 &&
        tree_positions.includes?({bx + dy, by - dx}) &&
        tree_positions.includes?({ax + dy, ay - dx})
    end
  end
end

test_input_1 = %w[
  #..#
  .##.
  .##.
  #..#
]
test_input_2 = %w[
  #.#.#
  .....
  #.#.#
  .....
  #.#.#
]
test_input_3 = %w[
  #####
  #####
  #####
  #####
  #####
]
test_input_4 = %w[
  #..#..#
  .......
  .......
  #..#..#
  .......
  .......
  #..#..#
]
test_input_5 = %w[
  #######
  #######
  #######
  #######
  #######
  #######
  #######
]
raise "Part 1 failed" unless count_squares(test_input_1) == 2
raise "Part 1 failed" unless count_squares(test_input_2) == 5
raise "Part 1 failed" unless count_squares(test_input_3) == 30
raise "Part 2 failed" unless count_rotated_squares(test_input_4) == 6
raise "Part 2 failed" unless count_rotated_squares(test_input_5) == 196

unless ARGV.empty?
  rows = ARGV[0].lines
  puts count_squares(rows)
  puts count_rotated_squares(rows)
end
