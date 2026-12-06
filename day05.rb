INPUT = File.read('data05.txt').split.map { |s| s[1..-2] }

def to_num(state)
    state.join.to_i
end

def to_state(num)
    num.to_s.chars.map(&:to_i)
end

def replace(state, a, b)
    s2 = state.dup
    s2.each_index { |i| s2[i] = b if s2[i] == a }
    s2
end

def octalize(state)
    new_state = to_num(state).to_s(8).chars.map(&:to_i)
    new_state.length > 4 ? state : new_state
end

def mult(state, x)
    new_state = to_state(to_num(state) * x)
    new_state.length > 4 ? state : new_state
end

def div(state, x)
    new_state = to_state(to_num(state) / x)
    new_state.length > 4 ? state : new_state
end

def append(state, x)
    new_state = state == [0] ? [x] : state + [x]
    new_state.length > 4 ? state : new_state
end

def transform_state(state, instr)
    case instr
    when /^\d$/ then append(state, instr[0].to_i)
    when /\*\d/ then mult(state, instr[1..-1].to_i)
    when /\/\d/ then div(state, instr[1..-1].to_i)
    when /->/ then replace(state, instr[0].to_i, instr[-1].to_i)
    when /oct/ then octalize(state)
    when /bksp/ then state.length == 1 ? [0] : state[0..-2]
    else raise 'wtf'
    end
end

# What numbers reachable in at most 3 button presses?

state = [0]
numbers = Set.new([0])
INPUT.each do |i1|
    state2 = transform_state(state, i1)
    numbers << to_num(state2)
    INPUT.each do |i2|
        state3 = transform_state(state2, i2)
        numbers << to_num(state3)
        INPUT.each do |i3|
            state4 = transform_state(state3, i3)
            numbers << to_num(state4)
        end
    end
end

puts numbers.to_a.sum

# Part 2
# What is the sum of all reachable numbers?

queue = [[0]]
discovered = Set.new

until queue.empty?
    state = queue.pop
    next if discovered.include?(to_num(state))
    discovered << to_num(state)

    INPUT.each do |input|
        queue << transform_state(state, input)
    end
end

puts discovered.to_a.sum