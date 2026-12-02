require 'set'
require './utils/file_reader'

puzzle_input = FileReader.read_file(
  #'./puzzle-inputs/sample-input-day-2.txt'
  './puzzle-inputs/input-day-2.txt'
)

# Solution for part 1

def determine_total_distance(puzzle_input, start_waypoint = 'r')
  waypoint_pattern = {
    'r' => 0,
    'o' => 1,
    'y' => 2,
    'g' => 3,
    'b' => 4,
    'v' => 5
  }

  current_pos = start_waypoint
  travelled_distance = 0
  puzzle_input.split('').each do |next_waypoint|
    if current_pos == next_waypoint
      # The case when the robot walks the whole distance
      travelled_distance += waypoint_pattern.size
    else
      current_value = waypoint_pattern[current_pos]
      next_value = waypoint_pattern[next_waypoint]
      if current_value < next_value
        # The case when the robot walks part of the way WITHOUT a wrap-around
        travelled_distance += (waypoint_pattern[current_pos] - waypoint_pattern[next_waypoint]).abs
      else
        # The case when the robot walks part of the way WITH a wrap-around
        travelled_distance += waypoint_pattern.size - current_value + next_value
      end
    end
    current_pos = next_waypoint
  end

  travelled_distance
end

solution_part1 = determine_total_distance(puzzle_input)
puts("Solution part 1: #{solution_part1}")

# Solution for part 2 (re-uses the method for part 1)

def rearrange_waypoints_for_max_distance(puzzle_input)
  # First, determine the conceptual order in which the waypoints should be arranged
  puzzle_waypoint_set = Set.new(puzzle_input.chars)
  order = {}
  current_waypoint_marker = 'r'

  until puzzle_waypoint_set.empty?
    max_next_waypoint_marker = ''
    max_distance_nex_waypoint_marker = 0

    puzzle_waypoint_set.each do |possible_next_marker|
      distance = determine_total_distance(possible_next_marker, current_waypoint_marker)
      if distance > max_distance_nex_waypoint_marker
        max_next_waypoint_marker = possible_next_marker
        max_distance_nex_waypoint_marker = distance
      end
    end

    order[max_next_waypoint_marker] = order.size
    puzzle_waypoint_set.delete(max_next_waypoint_marker)
    current_waypoint_marker = max_next_waypoint_marker
  end

  # Second, with that conceptual order, actually re-arrange the puzzle input
  rearranged_waypoints = puzzle_input.chars.sort_by { |waypoint| order[waypoint] }.join
  rearranged_waypoints
end

solution_part2 = determine_total_distance(rearrange_waypoints_for_max_distance(puzzle_input))
puts("Solution part 2: #{solution_part2}")
