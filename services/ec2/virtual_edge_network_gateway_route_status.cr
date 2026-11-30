private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteStatus
    Active
    Mismatch

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteStatus, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteStatus::Active   then "active"
              when AEC::VirtualEdgeNetworkGatewayRouteStatus::Mismatch then "mismatch"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteStatus' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteStatus
      value = pull.read_string
      case value
      when "active"   then AEC::VirtualEdgeNetworkGatewayRouteStatus::Active
      when "mismatch" then AEC::VirtualEdgeNetworkGatewayRouteStatus::Mismatch
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteStatus' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteStatus::Active   then "active"
      when AEC::VirtualEdgeNetworkGatewayRouteStatus::Mismatch then "mismatch"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteStatus' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteStatus?
      case key
      when "active"   then AEC::VirtualEdgeNetworkGatewayRouteStatus::Active
      when "mismatch" then AEC::VirtualEdgeNetworkGatewayRouteStatus::Mismatch
      else
        nil
      end
    end
  end
end
