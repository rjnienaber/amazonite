private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a target of a virtual edge network gateway route.
  class VirtualEdgeNetworkGatewayRouteTargetRequest
    # The ID of the secondary subnet.
    property secondary_subnet_id : String | Nil

    # The ID of the secondary interface.
    property secondary_interface_id : String | Nil

    # The IPv4 address of the target.
    property ipv_4_address : String | Nil

    # The IPv6 address of the target.
    property ipv_6_address : String | Nil

    # The weight of the target. A weight of 1 sends traffic to the target. A weight of 0 stops sending
    # traffic to the target. The default is 1.
    property weight : Int32 | Nil

    def initialize(
      @secondary_subnet_id : String | Nil = nil,
      @secondary_interface_id : String | Nil = nil,
      @ipv_4_address : String | Nil = nil,
      @ipv_6_address : String | Nil = nil,
      @weight : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @secondary_subnet_id
        params << {"#{prefix}SecondarySubnetId", value}
      end

      if value = @secondary_interface_id
        params << {"#{prefix}SecondaryInterfaceId", value}
      end

      if value = @ipv_4_address
        params << {"#{prefix}Ipv4Address", value}
      end

      if value = @ipv_6_address
        params << {"#{prefix}Ipv6Address", value}
      end

      if value = @weight
        params << {"#{prefix}Weight", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        secondary_subnet_id: Core::XMLValue.string(node.xpath_node("*[local-name()='SecondarySubnetId']")),
        secondary_interface_id: Core::XMLValue.string(node.xpath_node("*[local-name()='SecondaryInterfaceId']")),
        ipv_4_address: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv4Address']")),
        ipv_6_address: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv6Address']")),
        weight: Core::XMLValue.i32(node.xpath_node("*[local-name()='Weight']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@secondary_subnet_id, @secondary_interface_id, @ipv_4_address, @ipv_6_address, @weight)
  end
end
