private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a route in the forwarding information base (FIB) of a virtual edge network gateway
  # route table.
  class VirtualEdgeNetworkGatewayRouteFibEntry
    # The IPv4 CIDR block used for the destination match.
    property ipv_4_destination_cidr_block : String | Nil

    # The IPv6 CIDR block used for the destination match.
    property ipv_6_destination_cidr_block : String | Nil

    # The type of target for the route, which determines where the gateway forwards matching traffic.
    # Valid values:
    #
    # - `blackhole` – Drops matching traffic.
    #
    # - `internet` – Forwards matching traffic to the internet.
    #
    # - `subnet` – Forwards matching traffic to a secondary subnet.
    property target_type : VirtualEdgeNetworkGatewayRouteTargetType | Nil

    # The targets that the route forwards traffic to. A target is one of the following:
    #
    # - A blackhole, which drops the traffic.
    #
    # - An IP address.
    #
    # - A secondary subnet.
    #
    # - The internet.
    property targets : Array(VirtualEdgeNetworkGatewayRouteTarget) | Nil

    # The maximum transmission unit (MTU), in bytes, for the route.
    property mtu : Int32 | Nil

    def initialize(
      @ipv_4_destination_cidr_block : String | Nil = nil,
      @ipv_6_destination_cidr_block : String | Nil = nil,
      @target_type : VirtualEdgeNetworkGatewayRouteTargetType | Nil = nil,
      @targets : Array(VirtualEdgeNetworkGatewayRouteTarget) | Nil = nil,
      @mtu : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @ipv_4_destination_cidr_block
        params << {"#{prefix}Ipv4DestinationCidrBlock", value}
      end

      if value = @ipv_6_destination_cidr_block
        params << {"#{prefix}Ipv6DestinationCidrBlock", value}
      end

      if value = @target_type
        params << {"#{prefix}TargetType", value.to_json_object_key}
      end

      (@targets || [] of VirtualEdgeNetworkGatewayRouteTarget).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TargetSet.#{i}."))
      end

      if value = @mtu
        params << {"#{prefix}Mtu", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        ipv_4_destination_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv4DestinationCidrBlock']")),
        ipv_6_destination_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv6DestinationCidrBlock']")),
        target_type: (n = node.xpath_node("*[local-name()='targetType']")) ? AEC::VirtualEdgeNetworkGatewayRouteTargetType.from_json_object_key?(n.content) : nil,
        targets: node.xpath_nodes("*[local-name()='targetSet']/*[local-name()='item']").map { |n| VirtualEdgeNetworkGatewayRouteTarget.from_xml(n) },
        mtu: Core::XMLValue.i32(node.xpath_node("*[local-name()='mtu']")),
      )
    end

    def validate! : Nil
      if value = @targets
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@ipv_4_destination_cidr_block, @ipv_6_destination_cidr_block, @target_type, @targets, @mtu)
  end
end
