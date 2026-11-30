private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteReachabilityScope
    Internet
    AwsGlobalNetwork

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteReachabilityScope, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope::Internet         then "internet"
              when AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope::AwsGlobalNetwork then "aws-global-network"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteReachabilityScope' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope
      value = pull.read_string
      case value
      when "internet"           then AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope::Internet
      when "aws-global-network" then AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope::AwsGlobalNetwork
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteReachabilityScope' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope::Internet         then "internet"
      when AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope::AwsGlobalNetwork then "aws-global-network"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteReachabilityScope' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope?
      case key
      when "internet"           then AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope::Internet
      when "aws-global-network" then AEC::VirtualEdgeNetworkGatewayRouteReachabilityScope::AwsGlobalNetwork
      else
        nil
      end
    end
  end
end
