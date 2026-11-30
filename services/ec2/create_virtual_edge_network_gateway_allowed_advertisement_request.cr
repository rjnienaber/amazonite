private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  class CreateVirtualEdgeNetworkGatewayAllowedAdvertisementRequest
    # The ID of the virtual edge network gateway.
    property virtual_edge_network_gateway_id : String

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The ID of the IPAM pool that manages the CIDR block to advertise. If you specify `IpamPoolId`,
    # you must also specify `Ipv4CidrBlock` or `Ipv6CidrBlock`.
    property ipam_pool_id : String | Nil

    # The IPv4 CIDR block that the virtual edge network gateway is allowed to advertise. The CIDR
    # block must be within a CIDR provisioned to the IPAM pool that you specify in `IpamPoolId`, and
    # its prefix length must be /24 or shorter. The CIDR block must not overlap with an existing
    # allowed advertisement from the same IPAM pool in the same Availability Zone.
    property ipv_4_cidr_block : String | Nil

    # The netmask length of the IPv4 CIDR block for Amazon to allocate. Valid values are from 28 to
    # 30. You can't specify `Ipv4NetmaskLength` with `IpamPoolId` or a CIDR block. When you specify a
    # netmask length, the only supported type is `internet`.
    property ipv_4_netmask_length : Int32 | Nil

    # The IPv6 CIDR block that the virtual edge network gateway is allowed to advertise. The CIDR
    # block must be within a CIDR provisioned to the IPAM pool that you specify in `IpamPoolId`, and
    # its prefix length must be /48 or shorter. The CIDR block must not overlap with an existing
    # allowed advertisement from the same IPAM pool in the same Availability Zone.
    property ipv_6_cidr_block : String | Nil

    # The netmask length of the IPv6 CIDR block for Amazon to allocate. Valid values are from 52 to
    # 64. You can't specify `Ipv6NetmaskLength` with `IpamPoolId` or a CIDR block. When you specify a
    # netmask length, the only supported type is `internet`.
    property ipv_6_netmask_length : Int32 | Nil

    # The locations where the CIDR block can be advertised. `internet` also includes
    # `aws-global-network`, so you can't specify both.
    #
    # If you specify a netmask length instead of an IPAM pool and CIDR block, the only supported type
    # is `internet`. The type defaults to `internet` if you omit this parameter. Otherwise, you must
    # specify at least one type.
    property types : Array(VirtualEdgeNetworkGatewayAllowedAdvertisementType) | Nil

    def initialize(
      @virtual_edge_network_gateway_id : String,
      @dry_run : Bool | Nil = nil,
      @ipam_pool_id : String | Nil = nil,
      @ipv_4_cidr_block : String | Nil = nil,
      @ipv_4_netmask_length : Int32 | Nil = nil,
      @ipv_6_cidr_block : String | Nil = nil,
      @ipv_6_netmask_length : Int32 | Nil = nil,
      @types : Array(VirtualEdgeNetworkGatewayAllowedAdvertisementType) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}VirtualEdgeNetworkGatewayId", @virtual_edge_network_gateway_id}

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      if value = @ipam_pool_id
        params << {"#{prefix}IpamPoolId", value}
      end

      if value = @ipv_4_cidr_block
        params << {"#{prefix}Ipv4CidrBlock", value}
      end

      if value = @ipv_4_netmask_length
        params << {"#{prefix}Ipv4NetmaskLength", value.to_s}
      end

      if value = @ipv_6_cidr_block
        params << {"#{prefix}Ipv6CidrBlock", value}
      end

      if value = @ipv_6_netmask_length
        params << {"#{prefix}Ipv6NetmaskLength", value.to_s}
      end

      (@types || [] of VirtualEdgeNetworkGatewayAllowedAdvertisementType).each_with_index(1) do |item, i|
        params << {"#{prefix}Type.#{i}", item.to_json_object_key}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_id: Core::XMLValue.string(node.xpath_node("*[local-name()='VirtualEdgeNetworkGatewayId']")).not_nil!,
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        ipam_pool_id: Core::XMLValue.string(node.xpath_node("*[local-name()='IpamPoolId']")),
        ipv_4_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv4CidrBlock']")),
        ipv_4_netmask_length: Core::XMLValue.i32(node.xpath_node("*[local-name()='Ipv4NetmaskLength']")),
        ipv_6_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv6CidrBlock']")),
        ipv_6_netmask_length: Core::XMLValue.i32(node.xpath_node("*[local-name()='Ipv6NetmaskLength']")),
        types: node.xpath_nodes("*[local-name()='Type']/*[local-name()='item']").compact_map { |n| AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType.from_json_object_key?(n.content) },
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@virtual_edge_network_gateway_id, @dry_run, @ipam_pool_id, @ipv_4_cidr_block, @ipv_4_netmask_length, @ipv_6_cidr_block, @ipv_6_netmask_length, @types)
  end
end
