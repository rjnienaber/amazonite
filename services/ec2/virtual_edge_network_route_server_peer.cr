private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a virtual edge network route server peer. Routes that your instances advertise over
  # its BGP sessions are added to the routing information base (RIB) of the associated gateway route
  # table.
  class VirtualEdgeNetworkRouteServerPeer
    # The ID of the route server peer.
    property virtual_edge_network_route_server_peer_id : String | Nil

    # The Amazon Resource Name (ARN) of the route server peer.
    property virtual_edge_network_route_server_peer_arn : String | Nil

    # The ID of the secondary subnet.
    property secondary_subnet_id : String | Nil

    # The ID of the Amazon Web Services account that owns the route server peer.
    property owner_id : String | Nil

    # The ID of the Availability Zone of the route server peer.
    property availability_zone_id : String | Nil

    # The Availability Zone of the route server peer.
    property availability_zone : String | Nil

    # The autonomous system number (ASN) for the Amazon side of the BGP session.
    property amazon_side_asn : Int64 | Nil

    # The IPv4 CIDR block of the instance IP addresses that are authorized to establish BGP sessions
    # with the route server endpoint.
    property ipv_4_peer_address_range : String | Nil

    # The IPv6 CIDR block of the instance IP addresses that are authorized to establish BGP sessions
    # with the route server endpoint.
    property ipv_6_peer_address_range : String | Nil

    # The BGP options for the route server peer.
    property bgp_options : VirtualEdgeNetworkRouteServerPeerBgpOptions | Nil

    # The state of the route server peer.
    property state : VirtualEdgeNetworkRouteServerPeerState | Nil

    # The reason for the current state of the route server peer.
    property state_reason : String | Nil

    # The tags assigned to the route server peer.
    property tags : Array(Tag) | Nil

    # The route server endpoint that the route server peer connects to.
    property route_server_endpoint : VirtualEdgeNetworkRouteServerPeerEndpoint | Nil

    def initialize(
      @virtual_edge_network_route_server_peer_id : String | Nil = nil,
      @virtual_edge_network_route_server_peer_arn : String | Nil = nil,
      @secondary_subnet_id : String | Nil = nil,
      @owner_id : String | Nil = nil,
      @availability_zone_id : String | Nil = nil,
      @availability_zone : String | Nil = nil,
      @amazon_side_asn : Int64 | Nil = nil,
      @ipv_4_peer_address_range : String | Nil = nil,
      @ipv_6_peer_address_range : String | Nil = nil,
      @bgp_options : VirtualEdgeNetworkRouteServerPeerBgpOptions | Nil = nil,
      @state : VirtualEdgeNetworkRouteServerPeerState | Nil = nil,
      @state_reason : String | Nil = nil,
      @tags : Array(Tag) | Nil = nil,
      @route_server_endpoint : VirtualEdgeNetworkRouteServerPeerEndpoint | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @virtual_edge_network_route_server_peer_id
        params << {"#{prefix}VirtualEdgeNetworkRouteServerPeerId", value}
      end

      if value = @virtual_edge_network_route_server_peer_arn
        params << {"#{prefix}VirtualEdgeNetworkRouteServerPeerArn", value}
      end

      if value = @secondary_subnet_id
        params << {"#{prefix}SecondarySubnetId", value}
      end

      if value = @owner_id
        params << {"#{prefix}OwnerId", value}
      end

      if value = @availability_zone_id
        params << {"#{prefix}AvailabilityZoneId", value}
      end

      if value = @availability_zone
        params << {"#{prefix}AvailabilityZone", value}
      end

      if value = @amazon_side_asn
        params << {"#{prefix}AmazonSideAsn", value.to_s}
      end

      if value = @ipv_4_peer_address_range
        params << {"#{prefix}Ipv4PeerAddressRange", value}
      end

      if value = @ipv_6_peer_address_range
        params << {"#{prefix}Ipv6PeerAddressRange", value}
      end

      if value = @bgp_options
        params.concat(value.to_query_params("#{prefix}BgpOptions."))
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

      if value = @route_server_endpoint
        params << {"#{prefix}RouteServerEndpoint", value.to_json_object_key}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        virtual_edge_network_route_server_peer_id: Core::XMLValue.string(node.xpath_node("*[local-name()='virtualEdgeNetworkRouteServerPeerId']")),
        virtual_edge_network_route_server_peer_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='virtualEdgeNetworkRouteServerPeerArn']")),
        secondary_subnet_id: Core::XMLValue.string(node.xpath_node("*[local-name()='secondarySubnetId']")),
        owner_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ownerId']")),
        availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='availabilityZoneId']")),
        availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='availabilityZone']")),
        amazon_side_asn: Core::XMLValue.i64(node.xpath_node("*[local-name()='amazonSideAsn']")),
        ipv_4_peer_address_range: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv4PeerAddressRange']")),
        ipv_6_peer_address_range: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv6PeerAddressRange']")),
        bgp_options: node.xpath_node("*[local-name()='bgpOptions']").try { |n| VirtualEdgeNetworkRouteServerPeerBgpOptions.from_xml(n) },
        state: (n = node.xpath_node("*[local-name()='state']")) ? AEC::VirtualEdgeNetworkRouteServerPeerState.from_json_object_key?(n.content) : nil,
        state_reason: Core::XMLValue.string(node.xpath_node("*[local-name()='stateReason']")),
        tags: node.xpath_nodes("*[local-name()='tagSet']/*[local-name()='item']").map { |n| Tag.from_xml(n) },
        route_server_endpoint: (n = node.xpath_node("*[local-name()='routeServerEndpoint']")) ? AEC::VirtualEdgeNetworkRouteServerPeerEndpoint.from_json_object_key?(n.content) : nil,
      )
    end

    def validate! : Nil
      if value = @bgp_options
        value.validate!
      end

      if value = @tags
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@virtual_edge_network_route_server_peer_id, @virtual_edge_network_route_server_peer_arn, @secondary_subnet_id, @owner_id, @availability_zone_id, @availability_zone, @amazon_side_asn, @ipv_4_peer_address_range, @ipv_6_peer_address_range, @bgp_options, @state, @state_reason, @tags, @route_server_endpoint)
  end
end
