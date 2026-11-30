private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a route in the routing information base (RIB) of a virtual edge network gateway route
  # table.
  class VirtualEdgeNetworkGatewayRouteRibEntry
    # The IPv4 CIDR block used for the destination match.
    property ipv_4_destination_cidr_block : String | Nil

    # The IPv6 CIDR block used for the destination match.
    property ipv_6_destination_cidr_block : String | Nil

    # The type of target for the route, which determines where the gateway forwards matching traffic.
    # Valid values:
    #
    # - `blackhole` – Drops matching traffic.
    #
    # - `internet` – Forwards matching traffic to the internet.
    #
    # - `subnet` – Forwards matching traffic to a secondary subnet.
    property target_type : VirtualEdgeNetworkGatewayRouteTargetType | Nil

    # The targets that the route forwards traffic to. A target is one of the following:
    #
    # - A blackhole, which drops the traffic.
    #
    # - An IP address.
    #
    # - A secondary subnet.
    #
    # - The internet.
    property targets : Array(VirtualEdgeNetworkGatewayRouteTarget) | Nil

    # The highest target to which the route is announced. `local` announces the route within the
    # virtual edge network only. `aws-global-network` also announces it to the Amazon Web Services
    # global network. `internet` also announces it to the internet.
    property announcement_target : VirtualEdgeNetworkGatewayRouteAnnouncementTarget | Nil

    # The scope of the route announcement on the Amazon Web Services network. `region` announces it
    # within the edge location's Amazon Web Services Region. `continental` announces it within the
    # edge location's continent. `global` announces it worldwide.
    property border_scope : VirtualEdgeNetworkGatewayRouteBorderScope | Nil

    # The scope of the route announcement on the internet. `city` announces it to the internet from
    # the edge location's metro only.
    property internet_scope : VirtualEdgeNetworkGatewayRouteInternetScope | Nil

    # The number of times the AS path is prepended for the route, from 1 to 3. The value is 0 for
    # blackhole routes.
    property prepend_count : Int32 | Nil

    # The route preference of the route.
    property route_preference : Int32 | Nil

    # The origin of the route. Valid values:
    #
    # - `create-virtual-edge-network-gateway-route` – A static route.
    #
    # - `route-server-peer-endpoint-1` – A route learned from a route server peer on route server
    # endpoint 1.
    #
    # - `route-server-peer-endpoint-2` – A route learned from a route server peer on route server
    # endpoint 2.
    property origin : VirtualEdgeNetworkGatewayRouteOrigin | Nil

    # The status of a route learned from a route server peer. Valid values:
    #
    # - `active` – Both route server endpoints report the same route.
    #
    # - `mismatch` – Only one route server endpoint reports the route, or the endpoints report
    # different versions of it.
    #
    # Static routes don't have a status.
    property status : VirtualEdgeNetworkGatewayRouteStatus | Nil

    # The length of the BGP AS path of the route.
    property as_path_length : Int32 | Nil

    # The BGP multi-exit discriminator (MED) of the route.
    property med : Int32 | Nil

    # The BGP local preference of the route.
    property local_pref : Int32 | Nil

    # The maximum transmission unit (MTU), in bytes, for the route.
    property mtu : Int32 | Nil

    # Indicates whether the route is filtered out of the forwarding information base (FIB).
    property filtered : Bool | Nil

    # The reason that the route is filtered out of the FIB.
    #
    # - `another-route-preferred` – BGP best-path selection prefers another route for the same prefix
    # (higher local preference, shorter AS path, or lower MED).
    #
    # - `bogon-or-martian` – The route is for a bogon or martian prefix (an address range that
    # shouldn't appear on the public internet) and is announced beyond the virtual edge network. Bogon
    # prefixes include 0.0.0.0/0, 10.0.0.0/8, 100.64.0.0/10, 127.0.0.0/8, 169.254.0.0/16,
    # 172.16.0.0/12, 192.0.2.0/24, 192.168.0.0/16, 198.51.100.0/24, 203.0.113.0/24, 240.0.0.0/4, ::/0,
    # 2001:db8::/32, and fc00::/7.
    #
    # - `dampened` – The route is suppressed because it was repeatedly announced and withdrawn.
    #
    # - `internal-error` – The route is filtered because of an internal error.
    #
    # - `invalid-prepend-value` – The AS path prepend value is invalid. The prepend value must be
    # between 1 and 3.
    #
    # - `invalid-scope-community-value` – The route carries a community with ASN 16509 and an
    # unsupported function or value, or a public prefix doesn't carry an announcement community. The
    # supported announcement communities are `16509:1:1000000`, `16509:1:2100000`, `16509:1:2200000`,
    # `16509:1:2300000`, `16509:1:3110000`, `16509:1:3210000`, and `16509:1:3310000`.
    #
    # - `prefix-length-exceeded` – The route is more specific than the maximum prefix length of the
    # route filter or the maximum prefix length for its announcement target. The maximum prefix length
    # for IPv4 is /32 for `local`, /28 for `aws-global-network`, and /24 for `internet`. For IPv6, the
    # maximum prefix length is /128 for `local`, /64 for `aws-global-network`, and /48 for `internet`.
    #
    # - `prefix-limit-exceeded` – The secondary network has reached the maximum number of routes
    # learned from route server peers for the announcement target.
    #
    # - `prefix-not-allowed` – The route is for a public prefix that isn't covered by an allowed
    # advertisement of the virtual edge network gateway.
    #
    # - `private-prefix-requires-community` – The route is for a private prefix and isn't limited to
    # the virtual edge network. Private prefixes are 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16, and
    # 100.64.0.0/10 for IPv4, and unique local address prefixes in fd00::/8 outside fd00::/16 for
    # IPv6. A private prefix must carry the `NO_EXPORT` community, the blackhole community
    # `65535:666`, or the community `16509:1:1000000`.
    #
    # - `route-propagation-disabled` – Route propagation is disabled for the route table association.
    #
    # - `transit-violation` – A prefix learned from Direct Connect is re-advertised beyond the virtual
    # edge network.
    property filtered_reason : VirtualEdgeNetworkGatewayRouteFilteredReason | Nil

    def initialize(
      @ipv_4_destination_cidr_block : String | Nil = nil,
      @ipv_6_destination_cidr_block : String | Nil = nil,
      @target_type : VirtualEdgeNetworkGatewayRouteTargetType | Nil = nil,
      @targets : Array(VirtualEdgeNetworkGatewayRouteTarget) | Nil = nil,
      @announcement_target : VirtualEdgeNetworkGatewayRouteAnnouncementTarget | Nil = nil,
      @border_scope : VirtualEdgeNetworkGatewayRouteBorderScope | Nil = nil,
      @internet_scope : VirtualEdgeNetworkGatewayRouteInternetScope | Nil = nil,
      @prepend_count : Int32 | Nil = nil,
      @route_preference : Int32 | Nil = nil,
      @origin : VirtualEdgeNetworkGatewayRouteOrigin | Nil = nil,
      @status : VirtualEdgeNetworkGatewayRouteStatus | Nil = nil,
      @as_path_length : Int32 | Nil = nil,
      @med : Int32 | Nil = nil,
      @local_pref : Int32 | Nil = nil,
      @mtu : Int32 | Nil = nil,
      @filtered : Bool | Nil = nil,
      @filtered_reason : VirtualEdgeNetworkGatewayRouteFilteredReason | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @ipv_4_destination_cidr_block
        params << {"#{prefix}Ipv4DestinationCidrBlock", value}
      end

      if value = @ipv_6_destination_cidr_block
        params << {"#{prefix}Ipv6DestinationCidrBlock", value}
      end

      if value = @target_type
        params << {"#{prefix}TargetType", value.to_json_object_key}
      end

      (@targets || [] of VirtualEdgeNetworkGatewayRouteTarget).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TargetSet.#{i}."))
      end

      if value = @announcement_target
        params << {"#{prefix}AnnouncementTarget", value.to_json_object_key}
      end

      if value = @border_scope
        params << {"#{prefix}BorderScope", value.to_json_object_key}
      end

      if value = @internet_scope
        params << {"#{prefix}InternetScope", value.to_json_object_key}
      end

      if value = @prepend_count
        params << {"#{prefix}PrependCount", value.to_s}
      end

      if value = @route_preference
        params << {"#{prefix}RoutePreference", value.to_s}
      end

      if value = @origin
        params << {"#{prefix}Origin", value.to_json_object_key}
      end

      if value = @status
        params << {"#{prefix}Status", value.to_json_object_key}
      end

      if value = @as_path_length
        params << {"#{prefix}AsPathLength", value.to_s}
      end

      if value = @med
        params << {"#{prefix}Med", value.to_s}
      end

      if value = @local_pref
        params << {"#{prefix}LocalPref", value.to_s}
      end

      if value = @mtu
        params << {"#{prefix}Mtu", value.to_s}
      end

      if value = @filtered
        params << {"#{prefix}Filtered", Core::QueryValue.bool(value)}
      end

      if value = @filtered_reason
        params << {"#{prefix}FilteredReason", value.to_json_object_key}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        ipv_4_destination_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv4DestinationCidrBlock']")),
        ipv_6_destination_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='ipv6DestinationCidrBlock']")),
        target_type: (n = node.xpath_node("*[local-name()='targetType']")) ? AEC::VirtualEdgeNetworkGatewayRouteTargetType.from_json_object_key?(n.content) : nil,
        targets: node.xpath_nodes("*[local-name()='targetSet']/*[local-name()='item']").map { |n| VirtualEdgeNetworkGatewayRouteTarget.from_xml(n) },
        announcement_target: (n = node.xpath_node("*[local-name()='announcementTarget']")) ? AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget.from_json_object_key?(n.content) : nil,
        border_scope: (n = node.xpath_node("*[local-name()='borderScope']")) ? AEC::VirtualEdgeNetworkGatewayRouteBorderScope.from_json_object_key?(n.content) : nil,
        internet_scope: (n = node.xpath_node("*[local-name()='internetScope']")) ? AEC::VirtualEdgeNetworkGatewayRouteInternetScope.from_json_object_key?(n.content) : nil,
        prepend_count: Core::XMLValue.i32(node.xpath_node("*[local-name()='prependCount']")),
        route_preference: Core::XMLValue.i32(node.xpath_node("*[local-name()='routePreference']")),
        origin: (n = node.xpath_node("*[local-name()='origin']")) ? AEC::VirtualEdgeNetworkGatewayRouteOrigin.from_json_object_key?(n.content) : nil,
        status: (n = node.xpath_node("*[local-name()='status']")) ? AEC::VirtualEdgeNetworkGatewayRouteStatus.from_json_object_key?(n.content) : nil,
        as_path_length: Core::XMLValue.i32(node.xpath_node("*[local-name()='asPathLength']")),
        med: Core::XMLValue.i32(node.xpath_node("*[local-name()='med']")),
        local_pref: Core::XMLValue.i32(node.xpath_node("*[local-name()='localPref']")),
        mtu: Core::XMLValue.i32(node.xpath_node("*[local-name()='mtu']")),
        filtered: Core::XMLValue.bool(node.xpath_node("*[local-name()='filtered']")),
        filtered_reason: (n = node.xpath_node("*[local-name()='filteredReason']")) ? AEC::VirtualEdgeNetworkGatewayRouteFilteredReason.from_json_object_key?(n.content) : nil,
      )
    end

    def validate! : Nil
      if value = @targets
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@ipv_4_destination_cidr_block, @ipv_6_destination_cidr_block, @target_type, @targets, @announcement_target, @border_scope, @internet_scope, @prepend_count, @route_preference, @origin, @status, @as_path_length, @med, @local_pref, @mtu, @filtered, @filtered_reason)
  end
end
