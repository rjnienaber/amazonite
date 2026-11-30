private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes the BGP options for routes advertised by route server peers in the associated
  # secondary subnet.
  class VirtualEdgeNetworkGatewayRouteTableAssociationBgpOptions
    # Indicates whether routes that route server peers advertise are propagated to the forwarding
    # information base (FIB).
    property route_propagation_enabled : Bool | Nil

    # The route filter for routes that route server peers advertise.
    property route_filter : VirtualEdgeNetworkGatewayRouteTableAssociationRouteFilter | Nil

    def initialize(
      @route_propagation_enabled : Bool | Nil = nil,
      @route_filter : VirtualEdgeNetworkGatewayRouteTableAssociationRouteFilter | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @route_propagation_enabled
        params << {"#{prefix}RoutePropagationEnabled", Core::QueryValue.bool(value)}
      end

      if value = @route_filter
        params.concat(value.to_query_params("#{prefix}RouteFilter."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        route_propagation_enabled: Core::XMLValue.bool(node.xpath_node("*[local-name()='routePropagationEnabled']")),
        route_filter: node.xpath_node("*[local-name()='routeFilter']").try { |n| VirtualEdgeNetworkGatewayRouteTableAssociationRouteFilter.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @route_filter
        value.validate!
      end
    end

    def_equals_and_hash(@route_propagation_enabled, @route_filter)
  end
end
