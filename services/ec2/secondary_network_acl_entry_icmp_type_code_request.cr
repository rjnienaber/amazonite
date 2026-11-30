private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes the ICMP type and code that a secondary network ACL entry applies to.
  class SecondaryNetworkAclEntryIcmpTypeCodeRequest
    # The ICMP code. Specify `-1` for all codes for the ICMP type, or a code from 0 to 255. `Code` is
    # required when you specify `IcmpTypeCode`.
    property code : Int32 | Nil

    # The ICMP type. Specify `-1` for all types, or a type from 0 to 255. `Type` is required when you
    # specify `IcmpTypeCode`.
    property type : Int32 | Nil

    def initialize(
      @code : Int32 | Nil = nil,
      @type : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @code
        params << {"#{prefix}Code", value.to_s}
      end

      if value = @type
        params << {"#{prefix}Type", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        code: Core::XMLValue.i32(node.xpath_node("*[local-name()='Code']")),
        type: Core::XMLValue.i32(node.xpath_node("*[local-name()='Type']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@code, @type)
  end
end
