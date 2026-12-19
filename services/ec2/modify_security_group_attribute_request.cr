private alias Core = Amazonite::Core

module Amazonite::EC2
  class ModifySecurityGroupAttributeRequest
    # The ID of the security group.
    property group_id : String

    # The maximum number of inbound or outbound rules for the security group. The value must be at
    # least 1 and can't exceed your quota for security group rules per network interface. If the
    # security group has a `MaxRules` value, the new value must differ from it.
    property max_rules : Int32 | Nil

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    def initialize(
      @group_id : String,
      @max_rules : Int32 | Nil = nil,
      @dry_run : Bool | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}GroupId", @group_id}

      if value = @max_rules
        params << {"#{prefix}MaxRules", value.to_s}
      end

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        group_id: Core::XMLValue.string(node.xpath_node("*[local-name()='GroupId']")).not_nil!,
        max_rules: Core::XMLValue.i32(node.xpath_node("*[local-name()='MaxRules']")),
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@group_id, @max_rules, @dry_run)
  end
end
