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
end
