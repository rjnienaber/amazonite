private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  class CreateVirtualEdgeNetworkGatewayRouteTableRequest
    # Unique, case-sensitive identifier that you provide to ensure the idempotency of the request. For
    # more information, see [Ensure
    # Idempotency](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    property client_token : String | Nil

    # The ID of the virtual edge network gateway in which to create the route table.
    property virtual_edge_network_gateway_id : String

    # The address family of the route table.
    property address_type : VirtualEdgeNetworkGatewayRouteTableAddressType | Nil

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The tags to assign to the virtual edge network gateway route table.
    property tag_specifications : Array(TagSpecification) | Nil

    def initialize(
      @virtual_edge_network_gateway_id : String,
      @client_token : String | Nil = nil,
      @address_type : VirtualEdgeNetworkGatewayRouteTableAddressType | Nil = nil,
      @dry_run : Bool | Nil = nil,
      @tag_specifications : Array(TagSpecification) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @client_token
        params << {"#{prefix}ClientToken", value}
      end

      params << {"#{prefix}VirtualEdgeNetworkGatewayId", @virtual_edge_network_gateway_id}

      if value = @address_type
        params << {"#{prefix}AddressType", value.to_json_object_key}
      end

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      (@tag_specifications || [] of TagSpecification).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TagSpecification.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        client_token: Core::XMLValue.string(node.xpath_node("*[local-name()='ClientToken']")),
        virtual_edge_network_gateway_id: Core::XMLValue.string(node.xpath_node("*[local-name()='VirtualEdgeNetworkGatewayId']")).not_nil!,
        address_type: (n = node.xpath_node("*[local-name()='AddressType']")) ? AEC::VirtualEdgeNetworkGatewayRouteTableAddressType.from_json_object_key?(n.content) : nil,
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        tag_specifications: node.xpath_nodes("*[local-name()='TagSpecification']/*[local-name()='item']").map { |n| TagSpecification.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @tag_specifications
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@client_token, @virtual_edge_network_gateway_id, @address_type, @dry_run, @tag_specifications)
  end
end
