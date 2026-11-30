private alias Core = Amazonite::Core

module Amazonite::EC2
  class CreateVirtualEdgeNetworkGatewayAllowedAdvertisementResult
    # Information about the allowed advertisement.
    property virtual_edge_network_gateway_allowed_advertisement : VirtualEdgeNetworkGatewayAllowedAdvertisement | Nil

    def initialize(
      @virtual_edge_network_gateway_allowed_advertisement : VirtualEdgeNetworkGatewayAllowedAdvertisement | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @virtual_edge_network_gateway_allowed_advertisement
        params.concat(value.to_query_params("#{prefix}VirtualEdgeNetworkGatewayAllowedAdvertisement."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_allowed_advertisement: node.xpath_node("*[local-name()='virtualEdgeNetworkGatewayAllowedAdvertisement']").try { |n| VirtualEdgeNetworkGatewayAllowedAdvertisement.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @virtual_edge_network_gateway_allowed_advertisement
        value.validate!
      end
    end

    def_equals_and_hash(@virtual_edge_network_gateway_allowed_advertisement)
  end
end
