private alias Core = Amazonite::Core

module Amazonite::EC2
  class CreateVirtualEdgeNetworkGatewayRoutesRequest
    # The ID of the virtual edge network gateway route table.
    property virtual_edge_network_gateway_route_table_id : String

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The routes to create.
    property routes : Array(VirtualEdgeNetworkGatewayRouteRequest) = [] of VirtualEdgeNetworkGatewayRouteRequest

    def initialize(
      @virtual_edge_network_gateway_route_table_id : String,
      @routes : Array(VirtualEdgeNetworkGatewayRouteRequest),
      @dry_run : Bool | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}VirtualEdgeNetworkGatewayRouteTableId", @virtual_edge_network_gateway_route_table_id}

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      @routes.each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Route.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_route_table_id: Core::XMLValue.string(node.xpath_node("*[local-name()='VirtualEdgeNetworkGatewayRouteTableId']")).not_nil!,
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        routes: node.xpath_nodes("*[local-name()='Route']/*[local-name()='item']").map { |n| VirtualEdgeNetworkGatewayRouteRequest.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @routes
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@virtual_edge_network_gateway_route_table_id, @dry_run, @routes)
  end
end
