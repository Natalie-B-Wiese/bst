class Node
  attr_reader :value
  attr_accessor :left, :right

  # It should have an attribute for the data it stores as well as its left and right children.
  def initialize(value, left_node = nil, right_node = nil)
    @value = value
    @left = left_node
    @right = right_node
  end
end
