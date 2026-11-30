private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteOrigin
    CreateVirtualEdgeNetworkGatewayRoute
    RouteServerPeerEndpoint1
    RouteServerPeerEndpoint2

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteOrigin, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteOrigin::CreateVirtualEdgeNetworkGatewayRoute then "create-virtual-edge-network-gateway-route"
              when AEC::VirtualEdgeNetworkGatewayRouteOrigin::RouteServerPeerEndpoint1             then "route-server-peer-endpoint-1"
              when AEC::VirtualEdgeNetworkGatewayRouteOrigin::RouteServerPeerEndpoint2             then "route-server-peer-endpoint-2"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteOrigin' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteOrigin
      value = pull.read_string
      case value
      when "create-virtual-edge-network-gateway-route" then AEC::VirtualEdgeNetworkGatewayRouteOrigin::CreateVirtualEdgeNetworkGatewayRoute
      when "route-server-peer-endpoint-1"              then AEC::VirtualEdgeNetworkGatewayRouteOrigin::RouteServerPeerEndpoint1
      when "route-server-peer-endpoint-2"              then AEC::VirtualEdgeNetworkGatewayRouteOrigin::RouteServerPeerEndpoint2
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteOrigin' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteOrigin::CreateVirtualEdgeNetworkGatewayRoute then "create-virtual-edge-network-gateway-route"
      when AEC::VirtualEdgeNetworkGatewayRouteOrigin::RouteServerPeerEndpoint1             then "route-server-peer-endpoint-1"
      when AEC::VirtualEdgeNetworkGatewayRouteOrigin::RouteServerPeerEndpoint2             then "route-server-peer-endpoint-2"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteOrigin' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteOrigin?
      case key
      when "create-virtual-edge-network-gateway-route" then AEC::VirtualEdgeNetworkGatewayRouteOrigin::CreateVirtualEdgeNetworkGatewayRoute
      when "route-server-peer-endpoint-1"              then AEC::VirtualEdgeNetworkGatewayRouteOrigin::RouteServerPeerEndpoint1
      when "route-server-peer-endpoint-2"              then AEC::VirtualEdgeNetworkGatewayRouteOrigin::RouteServerPeerEndpoint2
      else
        nil
      end
    end
  end
end
