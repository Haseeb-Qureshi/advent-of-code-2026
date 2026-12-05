EMPTY = '.'
FULL = '#'
GRID = File.readlines('data03.txt').map(&:chomp).map(&:chars)

def each_point
    GRID.each_index { |i| GRID[0].each_index { |j| yield [i, j] } }
end

def in_grid?(i, j)
    i < GRID.length && j < GRID[0].length 
end

tally = 0

each_point do |i, j|
    next if GRID[i][j] == EMPTY
    # sweep down
    i2, j2 = i + 1, j + 1
    while in_grid?(i2, j2)
        if GRID[i2][j2] == FULL
            tally += 1 if GRID[i][j2] == FULL && GRID[i2][j] == FULL
        end
        i2 += 1
        j2 += 1
    end
end

puts tally