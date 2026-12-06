INPUT = File.readlines('data06.txt').map(&:chomp)
# INPUT = '7-8
# 6-9,8
# 1-4,6
# 5-7,6,2
# 9-2,4
# 3-1
# 8-3'.lines.map(&:chomp)
EDGES = Hash.new { |h, k| h[k] = Set.new }
INPUT.each do |s|
    in_node, out_nodes = s.split('-')
    out_nodes.split(',').each do |out_node| 
        EDGES[in_node] << out_node
        EDGES[out_node] << in_node
    end
end

# pp EDGES

def remove_node!(edges, node)
    edges.delete(node)
    edges.keys.each { |node2| edges[node2].delete(node) }
    # pp "-----"
    # pp node
    # pp edges
end

# iteratively remove edges that don't have the maximum number of neighbors until you're left with one node
edges = EDGES.dup
until edges.keys.size == 1
    max_neighbors = edges.values.map(&:length).max
    to_remove = []
    edges.keys.each do |node|
        to_remove << node if edges[node].length < max_neighbors
    end
    to_remove.each { |node| remove_node!(edges, node) }
end

p edges.keys.first.to_i