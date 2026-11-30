private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  class CreateVirtualEdgeNetworkRouteServerPeerRequest
    # Unique, case-sensitive identifier that you provide to ensure the idempotency of the request. For
    # more information, see [Ensure
    # Idempotency](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    property client_token : String | Nil

    # The autonomous system number (ASN) for the Amazon side of the BGP session. The ASN must be a
    # private ASN in the range 64512-65534 or 4200000000-4294967294.
    property amazon_side_asn : Int64

    # The BGP options for the route server peer.
    property bgp_options : VirtualEdgeNetworkRouteServerPeerBgpOptionsRequest

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The IPv4 CIDR block of the instance IP addresses that are authorized to establish BGP sessions
    # with the route server endpoint. Specify `Ipv4PeerAddressRange` for an IPv4 secondary subnet or
    # `Ipv6PeerAddressRange` for an IPv6 secondary subnet, but not both. The range must be within the
    # CIDR block of the secondary subnet and must not include the subnet's reserved IP addresses. It
    # must not overlap the peer address range of another route server peer on the same route server
    # endpoint. Route server peers on different endpoints can use the same range, which is the
    # expected configuration for a redundant pair.
    property ipv_4_peer_address_range : String | Nil

    # The IPv6 CIDR block of the instance IP addresses that are authorized to establish BGP sessions
    # with the route server endpoint. Specify `Ipv4PeerAddressRange` for an IPv4 secondary subnet or
    # `Ipv6PeerAddressRange` for an IPv6 secondary subnet, but not both. The range must be within the
    # CIDR block of the secondary subnet and must not include the subnet's reserved IP addresses. It
    # must not overlap the peer address range of another route server peer on the same route server
    # endpoint. Route server peers on different endpoints can use the same range, which is the
    # expected configuration for a redundant pair.
    property ipv_6_peer_address_range : String | Nil

    # The ID of the secondary subnet in which to create the route server peer.
    property secondary_subnet_id : String

    # The tags to assign to the route server peer.
    property tag_specifications : Array(TagSpecification) | Nil

    # The route server endpoint in the secondary subnet to peer with. Each route server peer connects
    # to one endpoint, and each endpoint is an independent BGP speaker.
    #
    # For redundancy, create a route server peer for each endpoint, with the same peer address range,
    # ASNs, and BGP options. If you create a peer for only one endpoint, BGP sessions to the other
    # endpoint don't come up and you have no route server redundancy.
    property route_server_endpoint : VirtualEdgeNetworkRouteServerPeerEndpoint | Nil

    def initialize(
      @amazon_side_asn : Int64,
      @bgp_options : VirtualEdgeNetworkRouteServerPeerBgpOptionsRequest,
      @secondary_subnet_id : String,
      @client_token : String | Nil = nil,
      @dry_run : Bool | Nil = nil,
      @ipv_4_peer_address_range : String | Nil = nil,
      @ipv_6_peer_address_range : String | Nil = nil,
      @tag_specifications : Array(TagSpecification) | Nil = nil,
      @route_server_endpoint : VirtualEdgeNetworkRouteServerPeerEndpoint | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @client_token
        params << {"#{prefix}ClientToken", value}
      end

      params << {"#{prefix}AmazonSideAsn", @amazon_side_asn.to_s}

      params.concat(@bgp_options.to_query_params("#{prefix}BgpOptions."))

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      if value = @ipv_4_peer_address_range
        params << {"#{prefix}Ipv4PeerAddressRange", value}
      end

      if value = @ipv_6_peer_address_range
        params << {"#{prefix}Ipv6PeerAddressRange", value}
      end

      params << {"#{prefix}SecondarySubnetId", @secondary_subnet_id}

      (@tag_specifications || [] of TagSpecification).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TagSpecification.#{i}."))
      end

      if value = @route_server_endpoint
        params << {"#{prefix}RouteServerEndpoint", value.to_json_object_key}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        client_token: Core::XMLValue.string(node.xpath_node("*[local-name()='ClientToken']")),
        amazon_side_asn: Core::XMLValue.i64(node.xpath_node("*[local-name()='AmazonSideAsn']")).not_nil!,
        bgp_options: node.xpath_node("*[local-name()='BgpOptions']").try { |n| VirtualEdgeNetworkRouteServerPeerBgpOptionsRequest.from_xml(n) }.not_nil!,
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        ipv_4_peer_address_range: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv4PeerAddressRange']")),
        ipv_6_peer_address_range: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv6PeerAddressRange']")),
        secondary_subnet_id: Core::XMLValue.string(node.xpath_node("*[local-name()='SecondarySubnetId']")).not_nil!,
        tag_specifications: node.xpath_nodes("*[local-name()='TagSpecification']/*[local-name()='item']").map { |n| TagSpecification.from_xml(n) },
        route_server_endpoint: (n = node.xpath_node("*[local-name()='RouteServerEndpoint']")) ? AEC::VirtualEdgeNetworkRouteServerPeerEndpoint.from_json_object_key?(n.content) : nil,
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

    def_equals_and_hash(@client_token, @amazon_side_asn, @bgp_options, @dry_run, @ipv_4_peer_address_range, @ipv_6_peer_address_range, @secondary_subnet_id, @tag_specifications, @route_server_endpoint)
  end
end
