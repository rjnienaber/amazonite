private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a static route in a virtual edge network gateway route table.
  class VirtualEdgeNetworkGatewayRoute
    # The ID of the virtual edge network gateway route table.
    property virtual_edge_network_gateway_route_table_id : String | Nil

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

    # The reachability scopes of the route, which determine where the route is advertised.
    property reachability_scopes : Array(VirtualEdgeNetworkGatewayRouteReachabilityScope) | Nil

    # The route preference. The gateway uses the most specific route that matches a destination. When
    # routes for the same destination conflict, the route with the lowest route preference takes
    # precedence. The default is 1 for static routes and 100 for routes learned from route server
    # peers.
    property route_preference : Int32 | Nil

    # The maximum transmission unit (MTU), in bytes, for the route. The MTU is 1500 for routes with
    # the target type `internet`, and 8500 for other routes.
    property mtu : Int32 | Nil

    # The ID of the Amazon Web Services account that owns the route.
    property owner_id : String | Nil

    def initialize(
      @virtual_edge_network_gateway_route_table_id : String | Nil = nil,
      @ipv_4_destination_cidr_block : String | Nil = nil,
      @ipv_6_destination_cidr_block : String | Nil = nil,
      @target_type : VirtualEdgeNetworkGatewayRouteTargetType | Nil = nil,
      @targets : Array(VirtualEdgeNetworkGatewayRouteTarget) | Nil = nil,
      @reachability_scopes : Array(VirtualEdgeNetworkGatewayRouteReachabilityScope) | Nil = nil,
      @route_preference : Int32 | Nil = nil,
      @mtu : Int32 | Nil = nil,
      @owner_id : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @virtual_edge_network_gateway_route_table_id
        params << {"#{prefix}VirtualEdgeNetworkGatewayRouteTableId", value}
      end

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

      (@reachability_scopes || [] of VirtualEdgeNetworkGatewayRouteReachabilityScope).each_with_index(1) do |item, i|
        params << {"#{prefix}ReachabilityScopeSet.#{i}", item.to_json_object_key}
      end

      if value = @route_preference
        params << {"#{prefix}RoutePreference", value.to_s}
      end

      if value = @mtu
        params << {"#{prefix}Mtu", value.to_s}
      end

      if value = @owner_id
        params << {"#{prefix}OwnerId", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_route_table_id: Core::XMLValue.string(node.xpath_node("*[local-name()='virtualEdgeNetworkGatewayRouteTableId']")),
        ipv_4_destination_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv4DestinationCidrBlock']")),
        ipv_6_destination_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv6DestinationCidrBlock']")),
        target_type: (n = node.xpath_node("*[local-name()='targetType']")) ? AEC::VirtualEdgeNetworkGatewayRouteTargetType.from_json_object_key?(n.content) : nil,
        targets: node.xpath_nodes("*[local-name()='targetSet']/*[local-name()='item']").map { |n| VirtualEdgeNetworkGatewayRouteTarget.from_xml(n) },
        reachability_scopes: node.xpath_nodes("*[local-name()='reachabilityScopeSet']/*[local-name()='item']").compact_map { |n| AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope.from_json_object_key?(n.content) },
        route_preference: Core::XMLValue.i32(node.xpath_node("*[local-name()='routePreference']")),
        mtu: Core::XMLValue.i32(node.xpath_node("*[local-name()='mtu']")),
        owner_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ownerId']")),
      )
    end

    def validate! : Nil
      if value = @targets
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@virtual_edge_network_gateway_route_table_id, @ipv_4_destination_cidr_block, @ipv_6_destination_cidr_block, @target_type, @targets, @reachability_scopes, @route_preference, @mtu, @owner_id)
  end
end
