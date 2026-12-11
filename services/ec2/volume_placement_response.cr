private alias Core = Amazonite::Core

module Amazonite::EC2
  # Reserved for future use.
  class VolumePlacementResponse
    # Reserved for future use.
    property group_id : String | Nil

    # Reserved for future use.
    property partition_number : Int32 | Nil

    def initialize(
      @group_id : String | Nil = nil,
      @partition_number : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @group_id
        params << {"#{prefix}GroupId", value}
      end

      if value = @partition_number
        params << {"#{prefix}PartitionNumber", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        group_id: Core::XMLValue.string(node.xpath_node("*[local-name()='groupId']")),
        partition_number: Core::XMLValue.i32(node.xpath_node("*[local-name()='partitionNumber']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@group_id, @partition_number)
  end
end
