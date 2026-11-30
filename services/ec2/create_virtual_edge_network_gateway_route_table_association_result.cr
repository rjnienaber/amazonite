private alias Core = Amazonite::Core

module Amazonite::EC2
  class CreateVirtualEdgeNetworkGatewayRouteTableAssociationResult
    # Information about the virtual edge network gateway route table association.
    property virtual_edge_network_gateway_route_table_association : VirtualEdgeNetworkGatewayRouteTableAssociation | Nil

    # Unique, case-sensitive identifier to ensure the idempotency of the request. Only returned if a
    # client token was provided in the request.
    property client_token : String | Nil

    def initialize(
      @virtual_edge_network_gateway_route_table_association : VirtualEdgeNetworkGatewayRouteTableAssociation | Nil = nil,
      @client_token : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @virtual_edge_network_gateway_route_table_association
        params.concat(value.to_query_params("#{prefix}VirtualEdgeNetworkGatewayRouteTableAssociation."))
      end

      if value = @client_token
        params << {"#{prefix}ClientToken", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_route_table_association: node.xpath_node("*[local-name()='virtualEdgeNetworkGatewayRouteTableAssociation']").try { |n| VirtualEdgeNetworkGatewayRouteTableAssociation.from_xml(n) },
        client_token: Core::XMLValue.string(node.xpath_node("*[local-name()='clientToken']")),
      )
    end

    def validate! : Nil
      if value = @virtual_edge_network_gateway_route_table_association
        value.validate!
      end
    end

    def_equals_and_hash(@virtual_edge_network_gateway_route_table_association, @client_token)
  end
end
