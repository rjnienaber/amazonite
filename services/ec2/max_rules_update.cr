private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes the status and requested value of an update to the maximum number of inbound or
  # outbound rules (`MaxRules`) for a security group.
  class MaxRulesUpdate
    # The requested `MaxRules` value. This value isn't present if the update removes `MaxRules` from
    # the security group, or if you set `MaxRules` when you created the security group.
    property value : Int32 | Nil

    # The status of the update can be one of the following:
    #
    # - `modify-in-progress`: The update is in progress.
    #
    # - `modify-complete`: The update succeeded.
    #
    # - `modify-failed`: The update failed. For the reason, see `message`.
    property status : MaxRulesUpdateStatusCode | Nil

    # The reason that the update failed. This value is present only if the status is `modify-failed`.
    property message : String | Nil

    def initialize(
      @value : Int32 | Nil = nil,
      @status : MaxRulesUpdateStatusCode | Nil = nil,
      @message : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @value
        params << {"#{prefix}Value", value.to_s}
      end

      if value = @status
        params << {"#{prefix}Status", value.to_json_object_key}
      end

      if value = @message
        params << {"#{prefix}Message", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        value: Core::XMLValue.i32(node.xpath_node("*[local-name()='value']")),
        status: (n = node.xpath_node("*[local-name()='status']")) ? AEC::MaxRulesUpdateStatusCode.from_json_object_key?(n.content) : nil,
        message: Core::XMLValue.string(node.xpath_node("*[local-name()='message']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@value, @status, @message)
  end
end
