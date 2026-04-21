class Node
  attr_reader :data
  attr_accessor :left_node, :right_node

  
  # It should have an attribute for the data it stores as well as its left and right children.
  def initialize(data, left_node=nil, right_node=nil)
    @data=data
    @left_node=left_node
    @right_node=right_node
  end
  
end