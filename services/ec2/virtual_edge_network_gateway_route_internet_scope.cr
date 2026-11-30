private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteInternetScope
    City

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteInternetScope, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteInternetScope::City then "city"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteInternetScope' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteInternetScope
      value = pull.read_string
      case value
      when "city" then AEC::VirtualEdgeNetworkGatewayRouteInternetScope::City
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteInternetScope' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteInternetScope::City then "city"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteInternetScope' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteInternetScope?
      case key
      when "city" then AEC::VirtualEdgeNetworkGatewayRouteInternetScope::City
      else
        nil
      end
    end
  end
end
