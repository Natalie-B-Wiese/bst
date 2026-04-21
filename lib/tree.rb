class Tree
  # Build a Tree class which accepts an array when initialized.
  # The Tree class should have a root attribute, which uses the return value of #build_tree which you’ll write next.

  def initialize(node_array)
    @node_array = node_array
    @root = build_tree
  end

  def build_tree
  end
end
