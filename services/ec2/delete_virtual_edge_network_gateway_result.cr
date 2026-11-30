private alias Core = Amazonite::Core

module Amazonite::EC2
  class DeleteVirtualEdgeNetworkGatewayResult
    # Information about the virtual edge network gateway.
    property virtual_edge_network_gateway : VirtualEdgeNetworkGateway | Nil

    # Unique, case-sensitive identifier to ensure the idempotency of the request. Only returned if a
    # client token was provided in the request.
    property client_token : String | Nil

    def initialize(
      @virtual_edge_network_gateway : VirtualEdgeNetworkGateway | Nil = nil,
      @client_token : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @virtual_edge_network_gateway
        params.concat(value.to_query_params("#{prefix}VirtualEdgeNetworkGateway."))
      end

      if value = @client_token
        params << {"#{prefix}ClientToken", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway: node.xpath_node("*[local-name()='virtualEdgeNetworkGateway']").try { |n| VirtualEdgeNetworkGateway.from_xml(n) },
        client_token: Core::XMLValue.string(node.xpath_node("*[local-name()='clientToken']")),
      )
    end

    def validate! : Nil
      if value = @virtual_edge_network_gateway
        value.validate!
      end
    end

    def_equals_and_hash(@virtual_edge_network_gateway, @client_token)
  end
end
