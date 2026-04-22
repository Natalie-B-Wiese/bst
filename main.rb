require_relative 'lib/tree'

# Create a binary search tree from an array of random numbers (Array.new(15) { rand(1..100) })
tree = Tree.new(Array.new(15) { rand(1..100) })

tree.pretty_print

# Confirm that the tree is balanced by calling #balanced?
puts "Tree is balanced?: #{tree.balanced?}"

# Print out all elements in level, pre, post, and in order
puts 'level order:'
print tree.level_order

puts 'pre order:'
print tree.preorder

puts 'post order:'
print tree.postorder

puts 'pre inorder:'
print tree.inorder

# Unbalance the tree by adding several numbers whose value is more than 100
tree.insert(120)
tree.insert(150)
tree.insert(200)

tree.pretty_print

# Confirm that the tree is unbalanced by calling #balanced?
puts "Tree is balanced?: #{tree.balanced?}"

# Balance the tree by calling #rebalance
tree.rebalance

tree.pretty_print

# Confirm that the tree is balanced by calling #balanced?
puts "Tree is balanced?: #{tree.balanced?}"

# Print out all elements in level, pre, post, and in order.
puts 'pre order:'
print tree.preorder

puts 'post order:'
print tree.postorder

puts 'pre inorder:'
print tree.inorder

# testing other functions
puts "Tree includes 200? #{tree.include?(200)}"
puts "Tree includes 500? #{tree.include?(500)}"

tree.delete(200)
tree.insert(50)
tree.rebalance

tree.pretty_print
puts "Height from 50: #{tree.height(50)}"
puts "Depth from 50: #{tree.height(50)}"

puts "Height from 120: #{tree.height(120)}"
puts "Depth from 120: #{tree.height(120)}"
