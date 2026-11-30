private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a virtual edge network gateway route table.
  class VirtualEdgeNetworkGatewayRouteTable
    # The ID of the route table.
    property virtual_edge_network_gateway_route_table_id : String | Nil

    # The Amazon Resource Name (ARN) of the route table.
    property virtual_edge_network_gateway_route_table_arn : String | Nil

    # The ID of the virtual edge network gateway that contains the route table.
    property virtual_edge_network_gateway_id : String | Nil

    # The ID of the Amazon Web Services account that owns the route table.
    property owner_id : String | Nil

    # The address family of the route table.
    property address_type : VirtualEdgeNetworkGatewayRouteTableAddressType | Nil

    # The ID of the Availability Zone of the route table.
    property availability_zone_id : String | Nil

    # The Availability Zone of the route table.
    property availability_zone : String | Nil

    # The state of the route table.
    property state : VirtualEdgeNetworkGatewayRouteTableState | Nil

    # The reason for the current state of the route table.
    property state_reason : String | Nil

    # The tags assigned to the route table.
    property tags : Array(Tag) | Nil

    def initialize(
      @virtual_edge_network_gateway_route_table_id : String | Nil = nil,
      @virtual_edge_network_gateway_route_table_arn : String | Nil = nil,
      @virtual_edge_network_gateway_id : String | Nil = nil,
      @owner_id : String | Nil = nil,
      @address_type : VirtualEdgeNetworkGatewayRouteTableAddressType | Nil = nil,
      @availability_zone_id : String | Nil = nil,
      @availability_zone : String | Nil = nil,
      @state : VirtualEdgeNetworkGatewayRouteTableState | Nil = nil,
      @state_reason : String | Nil = nil,
      @tags : Array(Tag) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @virtual_edge_network_gateway_route_table_id
        params << {"#{prefix}VirtualEdgeNetworkGatewayRouteTableId", value}
      end

      if value = @virtual_edge_network_gateway_route_table_arn
        params << {"#{prefix}VirtualEdgeNetworkGatewayRouteTableArn", value}
      end

      if value = @virtual_edge_network_gateway_id
        params << {"#{prefix}VirtualEdgeNetworkGatewayId", value}
      end

      if value = @owner_id
        params << {"#{prefix}OwnerId", value}
      end

      if value = @address_type
        params << {"#{prefix}AddressType", value.to_json_object_key}
      end

      if value = @availability_zone_id
        params << {"#{prefix}AvailabilityZoneId", value}
      end

      if value = @availability_zone
        params << {"#{prefix}AvailabilityZone", value}
      end

      if value = @state
        params << {"#{prefix}State", value.to_json_object_key}
      end

      if value = @state_reason
        params << {"#{prefix}StateReason", value}
      end

      (@tags || [] of Tag).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TagSet.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_gateway_route_table_id: Core::XMLValue.string(node.xpath_node("*[local-name()='virtualEdgeNetworkGatewayRouteTableId']")),
        virtual_edge_network_gateway_route_table_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='virtualEdgeNetworkGatewayRouteTableArn']")),
        virtual_edge_network_gateway_id: Core::XMLValue.string(node.xpath_node("*[local-name()='virtualEdgeNetworkGatewayId']")),
        owner_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ownerId']")),
        address_type: (n = node.xpath_node("*[local-name()='addressType']")) ? AEC::VirtualEdgeNetworkGatewayRouteTableAddressType.from_json_object_key?(n.content) : nil,
        availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='availabilityZoneId']")),
        availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='availabilityZone']")),
        state: (n = node.xpath_node("*[local-name()='state']")) ? AEC::VirtualEdgeNetworkGatewayRouteTableState.from_json_object_key?(n.content) : nil,
        state_reason: Core::XMLValue.string(node.xpath_node("*[local-name()='stateReason']")),
        tags: node.xpath_nodes("*[local-name()='tagSet']/*[local-name()='item']").map { |n| Tag.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @tags
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@virtual_edge_network_gateway_route_table_id, @virtual_edge_network_gateway_route_table_arn, @virtual_edge_network_gateway_id, @owner_id, @address_type, @availability_zone_id, @availability_zone, @state, @state_reason, @tags)
  end
end
