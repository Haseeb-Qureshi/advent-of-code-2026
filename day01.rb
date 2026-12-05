INPUT = File.readlines('data01.txt').map(&:to_i)
most_common_ids = INPUT.tally.sort_by(&:last).map(&:first)

puts most_common_ids.last(3).reduce(:*)

# Part 2

puts most_common_ids.first(3).reduce(:*)
