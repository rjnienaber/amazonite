private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes the direction and rule number that identify an entry in a secondary network ACL.
  class SecondaryNetworkAclEntryKeyRequest
    # The direction of traffic that the entry applies to.
    property direction : SecondaryNetworkAclEntryDirection | Nil

    # The rule number of the entry.
    #
    # Constraints: Positive integer from 1 to 32766.
    property rule_number : Int32 | Nil

    def initialize(
      @direction : SecondaryNetworkAclEntryDirection | Nil = nil,
      @rule_number : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @direction
        params << {"#{prefix}Direction", value.to_json_object_key}
      end

      if value = @rule_number
        params << {"#{prefix}RuleNumber", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        direction: (n = node.xpath_node("*[local-name()='Direction']")) ? AEC::SecondaryNetworkAclEntryDirection.from_json_object_key?(n.content) : nil,
        rule_number: Core::XMLValue.i32(node.xpath_node("*[local-name()='RuleNumber']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@direction, @rule_number)
  end
end
