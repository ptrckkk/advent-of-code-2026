require './utils/file_reader'

puzzle_input = FileReader.read_file(
  #'./puzzle-inputs/sample-input-day-1.txt'
  './puzzle-inputs/input-day-1.txt'
)

# Solution for part 1

def determine_multiplication_of_top_three_number_counts(puzzle_input)
  number_counts = {}
  puzzle_input.split("\n").each do |line|
    number = line.to_i
    if number_counts[number].nil?
      number_counts[number] = 1
    else
      number_counts[number] += 1
    end
  end

  # Sort by count in descending order; the result is an array of arrays where the inner array
  # values are of shape [number,count]
  sorted_number_counts = number_counts.sort_by { |_number, count| -count }
  sorted_number_counts[0][0] * sorted_number_counts[1][0] * sorted_number_counts[2][0]
end

solution_part1 = determine_multiplication_of_top_three_number_counts(puzzle_input)
puts("Solution part 1: #{solution_part1}")

# Solution for part 2

def determine_multiplication_of_least_three_number_counts(puzzle_input)
  number_counts = {}
  puzzle_input.split("\n").each do |line|
    number = line.to_i
    if number_counts[number].nil?
      number_counts[number] = 1
    else
      number_counts[number] += 1
    end
  end

  # Sort by count in ascending order
  sorted_number_counts = number_counts.sort_by { |_number, count| count }
  sorted_number_counts[0][0] * sorted_number_counts[1][0] * sorted_number_counts[2][0]
end

solution_part2 = determine_multiplication_of_least_three_number_counts(puzzle_input)
puts("Solution part 2: #{solution_part2}")
