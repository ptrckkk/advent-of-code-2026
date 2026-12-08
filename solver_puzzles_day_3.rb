require './utils/file_reader'

puzzle_input = FileReader.read_file(
  #'./puzzle-inputs/sample-input-day-3.txt' # Solution part 1: 30
  './puzzle-inputs/input-day-3.txt'
)

# Solution for part 1

def determine_number_of_squared_tree_arrangements(puzzle_input)
  # 0:0 is the top left; 1:3 refers to the second row and the fourth element in that row
  grid = []
  puzzle_input.split("\n").each do |line|
    grid.push(line.chars)
  end

  number_of_squares = 0
  # For each row and column except the last row and each last column...
  grid_edge_length = grid.length
  (grid_edge_length - 1).times do |row|
    (grid_edge_length - 1).times do |column|
      # ... check all possible squares (including the last row and the last columns)
      for square_size_to_check in 1..(grid_edge_length - (row + 1)) # Maybe (row + 1)
        if grid[row][column] == '#' && # Top left
           grid[row][column + square_size_to_check] == '#' && # Top right
           grid[row + square_size_to_check][column] == '#' && # Bottom left
           grid[row + square_size_to_check][column + square_size_to_check] == '#' # Bottom right
          number_of_squares += 1
        end
      end
    end
  end
  number_of_squares
end

solution_part1 = determine_number_of_squared_tree_arrangements(puzzle_input)
puts("Solution part 1: #{solution_part1}")

# Solution for part 2

def determine_number_of_arbitrary_squared_tree_arrangements(puzzle_input)
  # 0:0 is the top left; 1:3 refers to the second row and the fourth element in that row
  grid = []
  puzzle_input.split("\n").each do |line|
    grid.push(line.chars)
  end

  number_of_squares = 0
  # For each row and column except the last row and each last column...
  grid_edge_length = grid.length
  (grid_edge_length - 1).times do |row|
    (grid_edge_length - 1).times do |column|
      # ... check all possible squares including rotations
      if grid[row][column] != '#'
        next
      end

      for x_rotation in 1..(grid_edge_length - (column + 1))
        for y_rotation in 0..(grid_edge_length - (row + 1))
          # Note that a y rotation of zero equals NO rotation
          top_left_x = column
          top_left_y = row

          top_right_x = top_left_x + x_rotation
          top_right_y = top_left_y + y_rotation

          bottom_right_x = top_right_x - y_rotation
          bottom_right_y = top_right_y + x_rotation

          bottom_left_x = bottom_right_x - x_rotation
          bottom_left_y = bottom_right_y - y_rotation

          # Check if the bounds are within the grid
          if top_right_x >= grid_edge_length || top_right_y >= grid_edge_length ||
             bottom_right_x < 0 || bottom_right_y >= grid_edge_length ||
             bottom_left_x < 0 || bottom_left_y < 0
            next
          end

          if grid[top_right_y][top_right_x] == '#' &&
             grid[bottom_right_y][bottom_right_x] == '#' &&
             grid[bottom_left_y][bottom_left_x] == '#'
            number_of_squares += 1
          end
        end
      end
    end
  end

  number_of_squares
end

solution_part2 = determine_number_of_arbitrary_squared_tree_arrangements(puzzle_input)
puts("Solution part 2: #{solution_part2}")
