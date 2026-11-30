private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteTargetType
    Blackhole
    Internet
    Subnet

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteTargetType, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteTargetType::Blackhole then "blackhole"
              when AEC::VirtualEdgeNetworkGatewayRouteTargetType::Internet  then "internet"
              when AEC::VirtualEdgeNetworkGatewayRouteTargetType::Subnet    then "subnet"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteTargetType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteTargetType
      value = pull.read_string
      case value
      when "blackhole" then AEC::VirtualEdgeNetworkGatewayRouteTargetType::Blackhole
      when "internet"  then AEC::VirtualEdgeNetworkGatewayRouteTargetType::Internet
      when "subnet"    then AEC::VirtualEdgeNetworkGatewayRouteTargetType::Subnet
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteTargetType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteTargetType::Blackhole then "blackhole"
      when AEC::VirtualEdgeNetworkGatewayRouteTargetType::Internet  then "internet"
      when AEC::VirtualEdgeNetworkGatewayRouteTargetType::Subnet    then "subnet"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteTargetType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteTargetType?
      case key
      when "blackhole" then AEC::VirtualEdgeNetworkGatewayRouteTargetType::Blackhole
      when "internet"  then AEC::VirtualEdgeNetworkGatewayRouteTargetType::Internet
      when "subnet"    then AEC::VirtualEdgeNetworkGatewayRouteTargetType::Subnet
      else
        nil
      end
    end
  end
end
