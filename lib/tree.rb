class Tree
  # Build a Tree class which accepts an array when initialized.
  # The Tree class should have a root attribute, which uses the return value of #build_tree which you’ll write next.

  def initialize(array)
    @root = build_tree(array)
  end

  def pretty_print(node = @root, prefix = '', is_left: true)
    return unless node

    pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", is_left: false)
    puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
    pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", is_left: true)
  end

  # Write an #include?(value) method that accepts a value and returns true if the given value is in the tree.
  # If the value isn’t in the tree, it should return false.
  def include?(value)
    current_node = @root

    until current_node.nil?
      if current_node.value == value
        return true
      elsif value < current_node.value
        current_node = current_node.left_node
      else
        current_node = current_node.right_node
      end
    end

    false
  end

  # inserts a value into the tree if that value doesn't exist
  def insert(value)
    try_insert(value)
  end

  private

  # Takes an array of numerics and creates a balanced binary tree
  # return the level-0 root node.
  def build_tree(arr, start_index = 0, end_index = arr.length - 1)
    # remove dulicates and sort the array
    arr = arr.uniq.sort

    return nil if start_index > end_index

    mid = start_index + (end_index - start_index) / 2

    current_root = Node.new(arr[mid])

    # Divide from middle element
    current_root.left = build_tree(arr, start_index, mid - 1)
    current_root.right = build_tree(arr, mid + 1, end_index)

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
    if value < current_root.data
      @root.left = force_insert(value, current_root.left)
    else
      @root.right = force_insert(value, current_root.right)
    end
  end
end
