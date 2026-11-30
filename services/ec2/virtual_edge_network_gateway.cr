private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a virtual edge network gateway.
  class VirtualEdgeNetworkGateway
    # The ID of the virtual edge network gateway.
    property virtual_edge_network_gateway_id : String | Nil

    # The Amazon Resource Name (ARN) of the virtual edge network gateway.
    property virtual_edge_network_gateway_arn : String | Nil

    # The ID of the Amazon Web Services account that owns the virtual edge network gateway.
    property owner_id : String | Nil

    # The ID of the secondary network that contains the virtual edge network gateway.
    property secondary_network_id : String | Nil

    # The ID of the Availability Zone of the virtual edge network gateway.
    property availability_zone_id : String | Nil

    # The Availability Zone of the virtual edge network gateway.
    property availability_zone : String | Nil

    # The state of the virtual edge network gateway.
    property state : VirtualEdgeNetworkGatewayState | Nil

    # The reason for the current state of the virtual edge network gateway.
    property state_reason : String | Nil

    # The tags assigned to the virtual edge network gateway.
    property tags : Array(Tag) | Nil

    def initialize(
      @virtual_edge_network_gateway_id : String | Nil = nil,
      @virtual_edge_network_gateway_arn : String | Nil = nil,
      @owner_id : String | Nil = nil,
      @secondary_network_id : String | Nil = nil,
      @availability_zone_id : String | Nil = nil,
      @availability_zone : String | Nil = nil,
      @state : VirtualEdgeNetworkGatewayState | Nil = nil,
      @state_reason : String | Nil = nil,
      @tags : Array(Tag) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @virtual_edge_network_gateway_id
        params << {"#{prefix}VirtualEdgeNetworkGatewayId", value}
      end

      if value = @virtual_edge_network_gateway_arn
        params << {"#{prefix}VirtualEdgeNetworkGatewayArn", value}
      end

      if value = @owner_id
        params << {"#{prefix}OwnerId", value}
      end

      if value = @secondary_network_id
        params << {"#{prefix}SecondaryNetworkId", value}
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
        virtual_edge_network_gateway_id: Core::XMLValue.string(node.xpath_node("*[local-name()='virtualEdgeNetworkGatewayId']")),
        virtual_edge_network_gateway_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='virtualEdgeNetworkGatewayArn']")),
        owner_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ownerId']")),
        secondary_network_id: Core::XMLValue.string(node.xpath_node("*[local-name()='secondaryNetworkId']")),
        availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='availabilityZoneId']")),
        availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='availabilityZone']")),
        state: (n = node.xpath_node("*[local-name()='state']")) ? AEC::VirtualEdgeNetworkGatewayState.from_json_object_key?(n.content) : nil,
        state_reason: Core::XMLValue.string(node.xpath_node("*[local-name()='stateReason']")),
        tags: node.xpath_nodes("*[local-name()='tagSet']/*[local-name()='item']").map { |n| Tag.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @tags
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@virtual_edge_network_gateway_id, @virtual_edge_network_gateway_arn, @owner_id, @secondary_network_id, @availability_zone_id, @availability_zone, @state, @state_reason, @tags)
  end
end
