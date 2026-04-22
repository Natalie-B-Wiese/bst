require_relative 'node'

class Tree
  # Build a Tree class which accepts an array when initialized.
  # The Tree class should have a root attribute, which uses the return value of #build_tree which you’ll write next.

  def initialize(array)
    @root = build_tree(array)
  end

  def pretty_print(node = @root, prefix = '', is_left: true)
    return unless node

    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", is_left: false)
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.value}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", is_left: true)
  end

  # Write an #include?(value) method that accepts a value and returns true if the given value is in the tree.
  # If the value isn’t in the tree, it should return false.
  def include?(value)
    return true unless node_with_value(value).nil?

    false
  end

  # inserts a value into the tree if that value doesn't exist
  def insert(value)
    try_insert(value)
  end

  def delete(value, current_root = @root)
    return current_root if current_root.nil?

    if current_root.value > value
      current_root.left = delete(value, current_root.left)
    elsif current_root.value < value
      current_root.right = delete(value, current_root.right)

    else
      # delete the node

      # Node with 0 or 1 children
      return current_root.right if current_root.left.nil?
      return current_root.left if current_root.right.nil?

      # Node with 2 children
      succ = successor(current_root)
      current_root.value = succ.value
      current_root.right = delete(succ.value, current_root.right)
    end
    current_root
  end

  # Accepts a block and traverse the tree in breadth-first level order.
  # Yield each value to the provided block.
  # With a block, it should return self.
  # If a block isn’t given, the method should return an Enumerator
  def level_order
    return to_enum(:level_order) unless block_given?

    queue = []
    queue.push(@root)

    until queue.empty?
      current_root = queue.shift
      yield current_root.value

      queue.push(current_root.left) if current_root.left

      queue.push(current_root.right) if current_root.right

    end
    self
  end

  def inorder(&block)
    return to_enum(:inorder) unless block_given?

    inorder_recursive(@root, &block)
    self
  end

  def preorder(&block)
    return to_enum(:preorder) unless block_given?

    preorder_recursive(@root, &block)

    self
  end

  def postorder(&block)
    return to_enum(:postorder) unless block_given?

    postorder_recursive(@root, &block)

    self
  end

  # height method accepts a value and returns the height of the node containing that value.
  # Height is defined as the number of edges in the longest path from that node to a leaf node.
  # If the value is not found in the tree, the method should return nil
  def height(value)
    current_root = node_with_value(value)
    return nil if current_root.nil?

    height_from_node(current_root)
  end

  # depth method that accepts a value and returns the depth of the node containing that value.
  # Depth is defined as the number of edges in the path from that node to the tree’s root node.
  # If the value is not found in the tree, the method should return nil
  def depth(value)
    current_node = @root
    current_depth = 0

    until current_node.nil?
      if current_node.value == value
        return current_depth
      elsif value < current_node.value
        current_node = current_node.left
      else
        current_node = current_node.right
      end

      current_depth += 1
    end

    nil
  end

  # balanced? method returns true if the tree is balanced, false otherwise
  # It's balanced if for every node the height difference between its left and right subtrees is no more than 1,
  # and both the left and right subtrees are also balanced.
  def balanced?(current_node = @root)
    return true if current_node.nil?

    left_height = height_from_node(current_node.left)
    right_height = height_from_node(current_node.right)

    # if height difference is no more than 1, and left and right subtrees are balanced, then it is balanced
    if ((left_height - right_height).abs <= 1) && balanced?(current_node.left) && balanced?(current_node.right)
      return true
    end

    false
  end

  # rebalance method rebalances an unbalanced tree.
  # You’ll want to use a traversal method to provide a new array to the #build_tree method.
  def rebalance
    # get all values in the tree
    values = []
    level_order do |value|
      values.push(value)
    end

    # rebuild the tree
    @root = build_tree(values)
  end

  private

  def height_from_node(node, current_height = -1)
    return current_height if node.nil?

    current_height += 1
    max_left_height = height_from_node(node.left, current_height)
    max_right_height = height_from_node(node.right, current_height)

    if max_left_height > max_right_height
      max_left_height
    else
      max_right_height
    end
  end

  # Returns the node object with the specified value
  # If node with that value doesn't exist, it returns nil
  def node_with_value(value)
    current_node = @root

    until current_node.nil?
      if current_node.value == value
        return current_node
      elsif value < current_node.value
        current_node = current_node.left
      else
        current_node = current_node.right
      end
    end

    nil
  end

  # get inorder successor (smallest in right subtree)
  def successor(node)
    node = node.right
    node = node.left until node.nil? || node.left.nil?
    node
  end

  # Takes an array of numerics and creates a balanced binary tree
  # return the level-0 root node.
  def build_tree(arr)
    # remove dulicates and sort the array
    arr = arr.uniq.sort

    return nil if arr.empty?

    mid = arr.length / 2

    current_root = Node.new(arr[mid])

    # Divide from middle element
    current_root.left = build_tree(arr[0...mid])
    current_root.right = build_tree(arr[mid + 1..])

    current_root
  end

  # will insert the value only if the value isn't already included
  def try_insert(value)
    return false if include?(value)

    force_insert(value, @root)
  end

  # forcefully inserts the value regardless of it is already in the tree
  def force_insert(value, current_root)
    # if tree is empty, then return a new node
    return Node.new(value) if current_root.nil?

    # otherwise, recur down the tree
    if value < current_root.value
      current_root.left = force_insert(value, current_root.left)
    else
      current_root.right = force_insert(value, current_root.right)
    end

    # Return the (unchanged) node pointer
    current_root
  end

  def inorder_recursive(current_root, &block)
    return if current_root.nil?

    inorder_recursive(current_root.left, &block)
    yield current_root.value
    inorder_recursive(current_root.right, &block)
  end

  def preorder_recursive(current_root, &block)
    return if current_root.nil?

    yield current_root.value
    preorder_recursive(current_root.left, &block)
    preorder_recursive(current_root.right, &block)
  end

  def postorder_recursive(current_root, &block)
    return if current_root.nil?

    postorder_recursive(current_root.left, &block)
    postorder_recursive(current_root.right, &block)
    yield current_root.value
  end
end
