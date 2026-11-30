private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkRouteServerPeerLivenessDetection
    BgpKeepalive
    Bfd

    def self.to_json(e : VirtualEdgeNetworkRouteServerPeerLivenessDetection, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection::BgpKeepalive then "bgp-keepalive"
              when AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection::Bfd          then "bfd"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkRouteServerPeerLivenessDetection' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection
      value = pull.read_string
      case value
      when "bgp-keepalive" then AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection::BgpKeepalive
      when "bfd"           then AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection::Bfd
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkRouteServerPeerLivenessDetection' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection::BgpKeepalive then "bgp-keepalive"
      when AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection::Bfd          then "bfd"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkRouteServerPeerLivenessDetection' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection?
      case key
      when "bgp-keepalive" then AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection::BgpKeepalive
      when "bfd"           then AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection::Bfd
      else
        nil
      end
    end
  end
end
