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
