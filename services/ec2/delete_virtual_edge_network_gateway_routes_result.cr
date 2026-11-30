private alias Core = Amazonite::Core

module Amazonite::EC2
  class DeleteVirtualEdgeNetworkGatewayRoutesResult
    # Information about the routes that were deleted.
    property virtual_edge_network_gateway_routes : Array(VirtualEdgeNetworkGatewayRoute) | Nil

    def initialize(
      @virtual_edge_network_gateway_routes : Array(VirtualEdgeNetworkGatewayRoute) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      (@virtual_edge_network_gateway_routes || [] of VirtualEdgeNetworkGatewayRoute).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}VirtualEdgeNetworkGatewayRouteSet.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_routes: node.xpath_nodes("*[local-name()='virtualEdgeNetworkGatewayRouteSet']/*[local-name()='item']").map { |n| VirtualEdgeNetworkGatewayRoute.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @virtual_edge_network_gateway_routes
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@virtual_edge_network_gateway_routes)
  end
end
