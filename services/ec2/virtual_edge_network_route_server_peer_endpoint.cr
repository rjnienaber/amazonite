private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkRouteServerPeerEndpoint
    Endpoint1
    Endpoint2

    def self.to_json(e : VirtualEdgeNetworkRouteServerPeerEndpoint, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkRouteServerPeerEndpoint::Endpoint1 then "endpoint-1"
              when AEC::VirtualEdgeNetworkRouteServerPeerEndpoint::Endpoint2 then "endpoint-2"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkRouteServerPeerEndpoint' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkRouteServerPeerEndpoint
      value = pull.read_string
      case value
      when "endpoint-1" then AEC::VirtualEdgeNetworkRouteServerPeerEndpoint::Endpoint1
      when "endpoint-2" then AEC::VirtualEdgeNetworkRouteServerPeerEndpoint::Endpoint2
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkRouteServerPeerEndpoint' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkRouteServerPeerEndpoint::Endpoint1 then "endpoint-1"
      when AEC::VirtualEdgeNetworkRouteServerPeerEndpoint::Endpoint2 then "endpoint-2"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkRouteServerPeerEndpoint' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkRouteServerPeerEndpoint?
      case key
      when "endpoint-1" then AEC::VirtualEdgeNetworkRouteServerPeerEndpoint::Endpoint1
      when "endpoint-2" then AEC::VirtualEdgeNetworkRouteServerPeerEndpoint::Endpoint2
      else
        nil
      end
    end
  end
end
