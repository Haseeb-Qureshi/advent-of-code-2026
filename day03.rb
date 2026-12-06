EMPTY = '.'
FULL = '#'
GRID = File.readlines('data03.txt').map(&:chomp).map(&:chars)

def each_point
    GRID.each_index { |i| GRID[0].each_index { |j| yield [i, j] } }
end

def in_grid?(i, j)
    i.between?(0, GRID.length - 1) && j.between?(0, GRID.length - 1)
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

# Part 2

squares = Set.new

each_point do |i, j|
    next if GRID[i][j] == EMPTY
    # find the next point below and to the right, and then turn it to a square
    i.upto(GRID.length - 1) do |i2|
        j.upto(GRID[0].length - 1) do |j2|
            next if [i2, j2] == [i, j]
            next if GRID[i2][j2] == EMPTY

            # ok there's a spot, this is a bottom right diagonal. 
            # Let's construct the rest of the square
            square = Set.new
            square << [i, j]
            dx, dy = i2 - i, j2 - j
            x, y = i + dx, j + dy
            square << [x, y]
            next unless in_grid?(x, y) && GRID[x][y] == FULL
            x, y = x + dy, y - dx
            square << [x, y]
            next unless in_grid?(x, y) && GRID[x][y] == FULL
            x, y = x - dx, y - dy
            square << [x, y]
            next unless in_grid?(x, y) && GRID[x][y] == FULL
            squares << square
        end
    end
end

puts squares.size