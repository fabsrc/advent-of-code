# https://adventofcode.com/2026/day/1

# Part 1
def get_product_of_most_common_ids(container_ids : Array(Int32)) : Int32
  container_ids.tally.to_a.sort_by(&.[1]).last(3).product(&.[0])
end

# Part 2
def get_product_of_least_common_ids(container_ids : Array(Int32)) : Int32
  container_ids.tally.to_a.sort_by(&.[1]).first(3).product(&.[0])
end

test_input = [57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76]
raise "Part 1 failed" unless get_product_of_most_common_ids(test_input) == 186276
raise "Part 2 failed" unless get_product_of_least_common_ids(test_input) == 193050

unless ARGV.empty?
  input = ARGV[0].lines.map(&.to_i)
  puts get_product_of_most_common_ids(input)
  puts get_product_of_least_common_ids(input)
end
