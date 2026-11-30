private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes an entry in a secondary network ACL.
  class SecondaryNetworkAclEntry
    # The ID of the secondary network ACL.
    property secondary_network_acl_id : String | Nil

    # The rule number of the entry. Entries are evaluated in order, starting with the lowest rule
    # number.
    property rule_number : Int32 | Nil

    # The protocol number that the entry applies to.
    property protocol : Int32 | Nil

    # The range of ports that the entry applies to. For a protocol other than TCP (protocol 6) or UDP
    # (protocol 17), `from` and `to` are both `-1`.
    property port_range : SecondaryNetworkAclEntryPortRange | Nil

    # The ICMP type and code that the entry applies to. Returned only for entries that specify the
    # ICMP (protocol 1) or ICMPv6 (protocol 58) protocol.
    property icmp_type_code : SecondaryNetworkAclEntryIcmpTypeCode | Nil

    # The IPv4 CIDR block that the entry matches.
    property ipv_4_cidr_block : String | Nil

    # The IPv6 CIDR block that the entry matches.
    property ipv_6_cidr_block : String | Nil

    # The direction of traffic that the entry applies to.
    property direction : SecondaryNetworkAclEntryDirection | Nil

    # The action to take on traffic that matches the entry.
    property action : SecondaryNetworkAclEntryAction | Nil

    # The ID of the Amazon Web Services account that owns the secondary network ACL.
    property owner_id : String | Nil

    def initialize(
      @secondary_network_acl_id : String | Nil = nil,
      @rule_number : Int32 | Nil = nil,
      @protocol : Int32 | Nil = nil,
      @port_range : SecondaryNetworkAclEntryPortRange | Nil = nil,
      @icmp_type_code : SecondaryNetworkAclEntryIcmpTypeCode | Nil = nil,
      @ipv_4_cidr_block : String | Nil = nil,
      @ipv_6_cidr_block : String | Nil = nil,
      @direction : SecondaryNetworkAclEntryDirection | Nil = nil,
      @action : SecondaryNetworkAclEntryAction | Nil = nil,
      @owner_id : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @secondary_network_acl_id
        params << {"#{prefix}SecondaryNetworkAclId", value}
      end

      if value = @rule_number
        params << {"#{prefix}RuleNumber", value.to_s}
      end

      if value = @protocol
        params << {"#{prefix}Protocol", value.to_s}
      end

      if value = @port_range
        params.concat(value.to_query_params("#{prefix}PortRange."))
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

      if value = @direction
        params << {"#{prefix}Direction", value.to_json_object_key}
      end

      if value = @action
        params << {"#{prefix}Action", value.to_json_object_key}
      end

      if value = @owner_id
        params << {"#{prefix}OwnerId", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        secondary_network_acl_id: Core::XMLValue.string(node.xpath_node("*[local-name()='secondaryNetworkAclId']")),
        rule_number: Core::XMLValue.i32(node.xpath_node("*[local-name()='ruleNumber']")),
        protocol: Core::XMLValue.i32(node.xpath_node("*[local-name()='protocol']")),
        port_range: node.xpath_node("*[local-name()='portRange']").try { |n| SecondaryNetworkAclEntryPortRange.from_xml(n) },
        icmp_type_code: node.xpath_node("*[local-name()='icmpTypeCode']").try { |n| SecondaryNetworkAclEntryIcmpTypeCode.from_xml(n) },
        ipv_4_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv4CidrBlock']")),
        ipv_6_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv6CidrBlock']")),
        direction: (n = node.xpath_node("*[local-name()='direction']")) ? AEC::SecondaryNetworkAclEntryDirection.from_json_object_key?(n.content) : nil,
        action: (n = node.xpath_node("*[local-name()='action']")) ? AEC::SecondaryNetworkAclEntryAction.from_json_object_key?(n.content) : nil,
        owner_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ownerId']")),
      )
    end

    def validate! : Nil
      if value = @port_range
        value.validate!
      end

      if value = @icmp_type_code
        value.validate!
      end
    end

    def_equals_and_hash(@secondary_network_acl_id, @rule_number, @protocol, @port_range, @icmp_type_code, @ipv_4_cidr_block, @ipv_6_cidr_block, @direction, @action, @owner_id)
  end
end
