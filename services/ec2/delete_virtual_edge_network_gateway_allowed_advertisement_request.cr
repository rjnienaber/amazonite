private alias Core = Amazonite::Core

module Amazonite::EC2
  class DeleteVirtualEdgeNetworkGatewayAllowedAdvertisementRequest
    # The ID of the virtual edge network gateway.
    property virtual_edge_network_gateway_id : String

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The IPv4 CIDR block of the allowed advertisement. You must specify either `Ipv4CidrBlock` or
    # `Ipv6CidrBlock`, but not both.
    property ipv_4_cidr_block : String | Nil

    # The IPv6 CIDR block of the allowed advertisement. You must specify either `Ipv4CidrBlock` or
    # `Ipv6CidrBlock`, but not both.
    property ipv_6_cidr_block : String | Nil

    def initialize(
      @virtual_edge_network_gateway_id : String,
      @dry_run : Bool | Nil = nil,
      @ipv_4_cidr_block : String | Nil = nil,
      @ipv_6_cidr_block : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}VirtualEdgeNetworkGatewayId", @virtual_edge_network_gateway_id}

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      if value = @ipv_4_cidr_block
        params << {"#{prefix}Ipv4CidrBlock", value}
      end

      if value = @ipv_6_cidr_block
        params << {"#{prefix}Ipv6CidrBlock", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_id: Core::XMLValue.string(node.xpath_node("*[local-name()='VirtualEdgeNetworkGatewayId']")).not_nil!,
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        ipv_4_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv4CidrBlock']")),
        ipv_6_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv6CidrBlock']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@virtual_edge_network_gateway_id, @dry_run, @ipv_4_cidr_block, @ipv_6_cidr_block)
  end
end
