private alias Core = Amazonite::Core

module Amazonite::EC2
  class DescribeVirtualEdgeNetworkGatewayRouteTableRibResult
    # Information about the routes in the RIB.
    property virtual_edge_network_gateway_routes : Array(VirtualEdgeNetworkGatewayRouteRibEntry) | Nil

    # The token to use to retrieve the next page of results. This value is `null` when there are no
    # more results to return.
    property next_token : String | Nil

    def initialize(
      @virtual_edge_network_gateway_routes : Array(VirtualEdgeNetworkGatewayRouteRibEntry) | Nil = nil,
      @next_token : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      (@virtual_edge_network_gateway_routes || [] of VirtualEdgeNetworkGatewayRouteRibEntry).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}VirtualEdgeNetworkGatewayRouteSet.#{i}."))
      end

      if value = @next_token
        params << {"#{prefix}NextToken", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_routes: node.xpath_nodes("*[local-name()='virtualEdgeNetworkGatewayRouteSet']/*[local-name()='item']").map { |n| VirtualEdgeNetworkGatewayRouteRibEntry.from_xml(n) },
        next_token: Core::XMLValue.string(node.xpath_node("*[local-name()='nextToken']")),
      )
    end

    def validate! : Nil
      if value = @virtual_edge_network_gateway_routes
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@virtual_edge_network_gateway_routes, @next_token)
  end
end
