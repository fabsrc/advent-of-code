# https://adventofcode.com/2026/day/2

WAYPOINTS = "roygbv"

# Part 1
def get_traveled_distance(program : String) : Int32
  position = 0

  program.each_char.sum do |color|
    target = WAYPOINTS.index!(color)
    distance = (target - position - 1) % WAYPOINTS.size + 1
    position = target
    distance
  end
end

# Part 2
def get_rearranged_distance(program : String) : Int32
  counts = program.chars.tally
  position = 0

  WAYPOINTS.size.times.sum do |offset|
    target = (-offset) % WAYPOINTS.size
    next 0 unless count = counts[WAYPOINTS[target]]?

    distance = (target - position - 1) % WAYPOINTS.size + 1 + (count - 1) * WAYPOINTS.size
    position = target
    distance
  end
end

raise "Part 1 failed" unless get_traveled_distance("obbvb") == 16
raise "Part 1 failed" unless get_traveled_distance("roygbv") == 11
raise "Part 1 failed" unless get_traveled_distance("vbgyor") == 30
raise "Part 1 failed" unless get_traveled_distance("vvvvvv") == 35
raise "Part 2 failed" unless get_rearranged_distance("rybryb") == 32
raise "Part 2 failed" unless get_rearranged_distance("vrvbvg") == 33
raise "Part 2 failed" unless get_rearranged_distance("groovyyoyo") == 55
raise "Part 2 failed" unless get_rearranged_distance("roygbvroygbvroygbv") == 103

unless ARGV.empty?
  input = ARGV[0].lines.first
  puts get_traveled_distance(input)
  puts get_rearranged_distance(input)
end
