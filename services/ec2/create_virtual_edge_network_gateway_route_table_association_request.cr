private alias Core = Amazonite::Core

module Amazonite::EC2
  class CreateVirtualEdgeNetworkGatewayRouteTableAssociationRequest
    # The BGP options for routes advertised by route server peers in the secondary subnet.
    property bgp_options : VirtualEdgeNetworkGatewayRouteTableAssociationBgpOptionsRequest | Nil

    # Unique, case-sensitive identifier that you provide to ensure the idempotency of the request. For
    # more information, see [Ensure
    # Idempotency](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    property client_token : String | Nil

    # The ID of the virtual edge network gateway route table.
    property virtual_edge_network_gateway_route_table_id : String

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The ID of the secondary subnet.
    property secondary_subnet_id : String

    # The tags to assign to the virtual edge network gateway route table association.
    property tag_specifications : Array(TagSpecification) | Nil

    def initialize(
      @virtual_edge_network_gateway_route_table_id : String,
      @secondary_subnet_id : String,
      @bgp_options : VirtualEdgeNetworkGatewayRouteTableAssociationBgpOptionsRequest | Nil = nil,
      @client_token : String | Nil = nil,
      @dry_run : Bool | Nil = nil,
      @tag_specifications : Array(TagSpecification) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @bgp_options
        params.concat(value.to_query_params("#{prefix}BgpOptions."))
      end

      if value = @client_token
        params << {"#{prefix}ClientToken", value}
      end

      params << {"#{prefix}VirtualEdgeNetworkGatewayRouteTableId", @virtual_edge_network_gateway_route_table_id}

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      params << {"#{prefix}SecondarySubnetId", @secondary_subnet_id}

      (@tag_specifications || [] of TagSpecification).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TagSpecification.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        bgp_options: node.xpath_node("*[local-name()='BgpOptions']").try { |n| VirtualEdgeNetworkGatewayRouteTableAssociationBgpOptionsRequest.from_xml(n) },
        client_token: Core::XMLValue.string(node.xpath_node("*[local-name()='ClientToken']")),
        virtual_edge_network_gateway_route_table_id: Core::XMLValue.string(node.xpath_node("*[local-name()='VirtualEdgeNetworkGatewayRouteTableId']")).not_nil!,
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        secondary_subnet_id: Core::XMLValue.string(node.xpath_node("*[local-name()='SecondarySubnetId']")).not_nil!,
        tag_specifications: node.xpath_nodes("*[local-name()='TagSpecification']/*[local-name()='item']").map { |n| TagSpecification.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @bgp_options
        value.validate!
      end

      if value = @tag_specifications
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@bgp_options, @client_token, @virtual_edge_network_gateway_route_table_id, @dry_run, @secondary_subnet_id, @tag_specifications)
  end
end
