private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes an allowed advertisement for a virtual edge network gateway.
  class VirtualEdgeNetworkGatewayAllowedAdvertisement
    # The ID of the virtual edge network gateway.
    property virtual_edge_network_gateway_id : String | Nil

    # The ID of the IPAM pool that manages the CIDR block.
    property ipam_pool_id : String | Nil

    # The IPv4 CIDR block that the virtual edge network gateway is allowed to advertise.
    property ipv_4_cidr_block : String | Nil

    # The IPv6 CIDR block that the virtual edge network gateway is allowed to advertise.
    property ipv_6_cidr_block : String | Nil

    # The ID of the Amazon Web Services account that owns the allowed advertisement.
    property owner_id : String | Nil

    # The state of the allowed advertisement.
    property state : VirtualEdgeNetworkGatewayAllowedAdvertisementState | Nil

    # The reason for the current state of the allowed advertisement.
    property state_reason : String | Nil

    # The locations where the CIDR block can be advertised.
    property types : Array(VirtualEdgeNetworkGatewayAllowedAdvertisementType) | Nil

    def initialize(
      @virtual_edge_network_gateway_id : String | Nil = nil,
      @ipam_pool_id : String | Nil = nil,
      @ipv_4_cidr_block : String | Nil = nil,
      @ipv_6_cidr_block : String | Nil = nil,
      @owner_id : String | Nil = nil,
      @state : VirtualEdgeNetworkGatewayAllowedAdvertisementState | Nil = nil,
      @state_reason : String | Nil = nil,
      @types : Array(VirtualEdgeNetworkGatewayAllowedAdvertisementType) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @virtual_edge_network_gateway_id
        params << {"#{prefix}VirtualEdgeNetworkGatewayId", value}
      end

      if value = @ipam_pool_id
        params << {"#{prefix}IpamPoolId", value}
      end

      if value = @ipv_4_cidr_block
        params << {"#{prefix}Ipv4CidrBlock", value}
      end

      if value = @ipv_6_cidr_block
        params << {"#{prefix}Ipv6CidrBlock", value}
      end

      if value = @owner_id
        params << {"#{prefix}OwnerId", value}
      end

      if value = @state
        params << {"#{prefix}State", value.to_json_object_key}
      end

      if value = @state_reason
        params << {"#{prefix}StateReason", value}
      end

      (@types || [] of VirtualEdgeNetworkGatewayAllowedAdvertisementType).each_with_index(1) do |item, i|
        params << {"#{prefix}TypeSet.#{i}", item.to_json_object_key}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_id: Core::XMLValue.string(node.xpath_node("*[local-name()='virtualEdgeNetworkGatewayId']")),
        ipam_pool_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ipamPoolId']")),
        ipv_4_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv4CidrBlock']")),
        ipv_6_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv6CidrBlock']")),
        owner_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ownerId']")),
        state: (n = node.xpath_node("*[local-name()='state']")) ? AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState.from_json_object_key?(n.content) : nil,
        state_reason: Core::XMLValue.string(node.xpath_node("*[local-name()='stateReason']")),
        types: node.xpath_nodes("*[local-name()='typeSet']/*[local-name()='item']").compact_map { |n| AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType.from_json_object_key?(n.content) },
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@virtual_edge_network_gateway_id, @ipam_pool_id, @ipv_4_cidr_block, @ipv_6_cidr_block, @owner_id, @state, @state_reason, @types)
  end
end
