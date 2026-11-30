private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a static route to create in a virtual edge network gateway route table.
  class VirtualEdgeNetworkGatewayRouteRequest
    # The IPv4 CIDR block used for the destination match. You must specify either
    # `Ipv4DestinationCidrBlock` or `Ipv6DestinationCidrBlock`, but not both, and it must match the
    # address family of the route table.
    property ipv_4_destination_cidr_block : String | Nil

    # The IPv6 CIDR block used for the destination match. You must specify either
    # `Ipv4DestinationCidrBlock` or `Ipv6DestinationCidrBlock`, but not both, and it must match the
    # address family of the route table.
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

    # The targets of the route. For the target type `subnet`, you must specify at least one target.
    # For the target types `blackhole` and `internet`, you can't specify targets.
    property targets : Array(VirtualEdgeNetworkGatewayRouteTargetRequest) | Nil

    # The reachability scopes of the route, which determine where the route is advertised. You can
    # specify reachability scopes only for routes with the target type `subnet`. If you don't specify
    # a reachability scope, the route isn't advertised.
    property reachability_scopes : Array(VirtualEdgeNetworkGatewayRouteReachabilityScope) | Nil

    # The route preference. The gateway uses the most specific route that matches a destination. When
    # routes for the same destination conflict, the route with the lowest route preference takes
    # precedence. Valid values are from 0 to 255. The default is 1.
    property route_preference : Int32 | Nil

    def initialize(
      @ipv_4_destination_cidr_block : String | Nil = nil,
      @ipv_6_destination_cidr_block : String | Nil = nil,
      @target_type : VirtualEdgeNetworkGatewayRouteTargetType | Nil = nil,
      @targets : Array(VirtualEdgeNetworkGatewayRouteTargetRequest) | Nil = nil,
      @reachability_scopes : Array(VirtualEdgeNetworkGatewayRouteReachabilityScope) | Nil = nil,
      @route_preference : Int32 | Nil = nil,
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

      (@targets || [] of VirtualEdgeNetworkGatewayRouteTargetRequest).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Target.#{i}."))
      end

      (@reachability_scopes || [] of VirtualEdgeNetworkGatewayRouteReachabilityScope).each_with_index(1) do |item, i|
        params << {"#{prefix}ReachabilityScope.#{i}", item.to_json_object_key}
      end

      if value = @route_preference
        params << {"#{prefix}RoutePreference", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        ipv_4_destination_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv4DestinationCidrBlock']")),
        ipv_6_destination_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv6DestinationCidrBlock']")),
        target_type: (n = node.xpath_node("*[local-name()='TargetType']")) ? AEC::VirtualEdgeNetworkGatewayRouteTargetType.from_json_object_key?(n.content) : nil,
        targets: node.xpath_nodes("*[local-name()='Target']/*[local-name()='item']").map { |n| VirtualEdgeNetworkGatewayRouteTargetRequest.from_xml(n) },
        reachability_scopes: node.xpath_nodes("*[local-name()='ReachabilityScope']/*[local-name()='item']").compact_map { |n| AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope.from_json_object_key?(n.content) },
        route_preference: Core::XMLValue.i32(node.xpath_node("*[local-name()='RoutePreference']")),
      )
    end

    def validate! : Nil
      if value = @targets
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@ipv_4_destination_cidr_block, @ipv_6_destination_cidr_block, @target_type, @targets, @reachability_scopes, @route_preference)
  end
end
