private alias Core = Amazonite::Core

module Amazonite::EC2
  class ModifySecurityGroupAttributeResult
    # The ID of the security group.
    property group_id : String | Nil

    # The status and requested value of the update.
    property max_rules_update : MaxRulesUpdate | Nil

    def initialize(
      @group_id : String | Nil = nil,
      @max_rules_update : MaxRulesUpdate | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @group_id
        params << {"#{prefix}GroupId", value}
      end

      if value = @max_rules_update
        params.concat(value.to_query_params("#{prefix}MaxRulesUpdate."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        group_id: Core::XMLValue.string(node.xpath_node("*[local-name()='groupId']")),
        max_rules_update: node.xpath_node("*[local-name()='maxRulesUpdate']").try { |n| MaxRulesUpdate.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @max_rules_update
        value.validate!
      end
    end

    def_equals_and_hash(@group_id, @max_rules_update)
  end
end
