require './utils/file_reader'

puzzle_input = FileReader.read_file(
  #'./puzzle-inputs/sample-input-day-2.txt'
  './puzzle-inputs/input-day-2.txt'
)

# Solution for part 1

def determine_total_distance(puzzle_input)
  waypoint_pattern = {
    'r' => 0,
    'o' => 1,
    'y' => 2,
    'g' => 3,
    'b' => 4,
    'v' => 5
  }

  current_pos = 'r'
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
