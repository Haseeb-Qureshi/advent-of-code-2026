PATTERN = 'roygbv'.chars.zip((0..5)).to_h
INPUT = File.read('data02.txt').chomp
# INPUT = 'obbvb'

def compute_dist(from, to)
    if PATTERN[to] <= PATTERN[from] # overflow
        PATTERN.size - (PATTERN[from] - PATTERN[to])
    else
        PATTERN[to] - PATTERN[from]
    end
end

puts ('r' + INPUT).chars.each_cons(2).map { |a, b| compute_dist(a, b) }.sum

# Part 2

puts 6 * INPUT.length - 5