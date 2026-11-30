private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes an entry to add to a secondary network ACL.
  class SecondaryNetworkAclEntryRequest
    # The action to take on traffic that matches the entry.
    property action : SecondaryNetworkAclEntryAction | Nil

    # The direction of traffic that the entry applies to.
    property direction : SecondaryNetworkAclEntryDirection | Nil

    # The ICMP type and code that the entry applies to. An ICMP type and code is required for ICMP
    # (protocol 1) and ICMPv6 (protocol 58), and isn't accepted for any other protocol.
    property icmp_type_code : SecondaryNetworkAclEntryIcmpTypeCodeRequest | Nil

    # The IPv4 CIDR block that the entry matches. You must specify either `Ipv4CidrBlock` or
    # `Ipv6CidrBlock`, but not both, and it must match the address family of the secondary network
    # ACL.
    property ipv_4_cidr_block : String | Nil

    # The IPv6 CIDR block that the entry matches. You must specify either `Ipv4CidrBlock` or
    # `Ipv6CidrBlock`, but not both, and it must match the address family of the secondary network
    # ACL.
    property ipv_6_cidr_block : String | Nil

    # The range of ports that the entry applies to. A port range is required for TCP (protocol 6) and
    # UDP (protocol 17), and isn't accepted for any other protocol.
    property port_range : SecondaryNetworkAclEntryPortRangeRequest | Nil

    # The protocol number that the entry applies to. Specify `-1` for all protocols, or a protocol
    # number from 0 to 255.
    property protocol : Int32 | Nil

    # The rule number of the entry. Entries are evaluated in order, starting with the lowest rule
    # number.
    #
    # Constraints: Positive integer from 1 to 32766.
    property rule_number : Int32 | Nil

    def initialize(
      @action : SecondaryNetworkAclEntryAction | Nil = nil,
      @direction : SecondaryNetworkAclEntryDirection | Nil = nil,
      @icmp_type_code : SecondaryNetworkAclEntryIcmpTypeCodeRequest | Nil = nil,
      @ipv_4_cidr_block : String | Nil = nil,
      @ipv_6_cidr_block : String | Nil = nil,
      @port_range : SecondaryNetworkAclEntryPortRangeRequest | Nil = nil,
      @protocol : Int32 | Nil = nil,
      @rule_number : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @action
        params << {"#{prefix}Action", value.to_json_object_key}
      end

      if value = @direction
        params << {"#{prefix}Direction", value.to_json_object_key}
      end

      if value = @icmp_type_code
        params.concat(value.to_query_params("#{prefix}IcmpTypeCode."))
      end

      if value = @ipv_4_cidr_block
        params << {"#{prefix}Ipv4CidrBlock", value}
      end

      if value = @ipv_6_cidr_block
        params << {"#{prefix}Ipv6CidrBlock", value}
      end

      if value = @port_range
        params.concat(value.to_query_params("#{prefix}PortRange."))
      end

      if value = @protocol
        params << {"#{prefix}Protocol", value.to_s}
      end

      if value = @rule_number
        params << {"#{prefix}RuleNumber", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        action: (n = node.xpath_node("*[local-name()='Action']")) ? AEC::SecondaryNetworkAclEntryAction.from_json_object_key?(n.content) : nil,
        direction: (n = node.xpath_node("*[local-name()='Direction']")) ? AEC::SecondaryNetworkAclEntryDirection.from_json_object_key?(n.content) : nil,
        icmp_type_code: node.xpath_node("*[local-name()='IcmpTypeCode']").try { |n| SecondaryNetworkAclEntryIcmpTypeCodeRequest.from_xml(n) },
        ipv_4_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv4CidrBlock']")),
        ipv_6_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv6CidrBlock']")),
        port_range: node.xpath_node("*[local-name()='PortRange']").try { |n| SecondaryNetworkAclEntryPortRangeRequest.from_xml(n) },
        protocol: Core::XMLValue.i32(node.xpath_node("*[local-name()='Protocol']")),
        rule_number: Core::XMLValue.i32(node.xpath_node("*[local-name()='RuleNumber']")),
      )
    end

    def validate! : Nil
      if value = @icmp_type_code
        value.validate!
      end

      if value = @port_range
        value.validate!
      end
    end

    def_equals_and_hash(@action, @direction, @icmp_type_code, @ipv_4_cidr_block, @ipv_6_cidr_block, @port_range, @protocol, @rule_number)
  end
end
