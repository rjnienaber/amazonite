private alias Core = Amazonite::Core

module Amazonite::EC2
  class AcceptTransitGatewaySseConnectAttachmentResult
    # The SSE Connect attachment that you accepted, including its state.
    property transit_gateway_attachment : TransitGatewayAttachment | Nil

    def initialize(
      @transit_gateway_attachment : TransitGatewayAttachment | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @transit_gateway_attachment
        params.concat(value.to_query_params("#{prefix}TransitGatewayAttachment."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        transit_gateway_attachment: node.xpath_node("*[local-name()='transitGatewayAttachment']").try { |n| TransitGatewayAttachment.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @transit_gateway_attachment
        value.validate!
      end
    end

    def_equals_and_hash(@transit_gateway_attachment)
  end
end
