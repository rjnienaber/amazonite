private alias Core = Amazonite::Core

module Amazonite::EC2
  class DeleteVirtualEdgeNetworkGatewayRoutesRequest
    # The ID of the virtual edge network gateway route table.
    property virtual_edge_network_gateway_route_table_id : String

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The IPv4 destination CIDR blocks of the routes to delete. You must specify either
    # `Ipv4DestinationCidrBlocks` or `Ipv6DestinationCidrBlocks`, but not both.
    property ipv_4_destination_cidr_blocks : Array(String) | Nil

    # The IPv6 destination CIDR blocks of the routes to delete. You must specify either
    # `Ipv4DestinationCidrBlocks` or `Ipv6DestinationCidrBlocks`, but not both.
    property ipv_6_destination_cidr_blocks : Array(String) | Nil

    def initialize(
      @virtual_edge_network_gateway_route_table_id : String,
      @dry_run : Bool | Nil = nil,
      @ipv_4_destination_cidr_blocks : Array(String) | Nil = nil,
      @ipv_6_destination_cidr_blocks : Array(String) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}VirtualEdgeNetworkGatewayRouteTableId", @virtual_edge_network_gateway_route_table_id}

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      (@ipv_4_destination_cidr_blocks || [] of String).each_with_index(1) do |item, i|
        params << {"#{prefix}Ipv4DestinationCidrBlock.#{i}", item}
      end

      (@ipv_6_destination_cidr_blocks || [] of String).each_with_index(1) do |item, i|
        params << {"#{prefix}Ipv6DestinationCidrBlock.#{i}", item}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_route_table_id: Core::XMLValue.string(node.xpath_node("*[local-name()='VirtualEdgeNetworkGatewayRouteTableId']")).not_nil!,
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        ipv_4_destination_cidr_blocks: node.xpath_nodes("*[local-name()='Ipv4DestinationCidrBlock']/*[local-name()='item']").map { |n| n.content },
        ipv_6_destination_cidr_blocks: node.xpath_nodes("*[local-name()='Ipv6DestinationCidrBlock']/*[local-name()='item']").map { |n| n.content },
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@virtual_edge_network_gateway_route_table_id, @dry_run, @ipv_4_destination_cidr_blocks, @ipv_6_destination_cidr_blocks)
  end
end
