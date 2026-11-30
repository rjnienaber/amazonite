private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteBorderScope
    Region
    Continental
    Global

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteBorderScope, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Region      then "region"
              when AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Continental then "continental"
              when AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Global      then "global"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteBorderScope' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteBorderScope
      value = pull.read_string
      case value
      when "region"      then AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Region
      when "continental" then AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Continental
      when "global"      then AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Global
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteBorderScope' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Region      then "region"
      when AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Continental then "continental"
      when AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Global      then "global"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteBorderScope' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteBorderScope?
      case key
      when "region"      then AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Region
      when "continental" then AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Continental
      when "global"      then AEC::VirtualEdgeNetworkGatewayRouteBorderScope::Global
      else
        nil
      end
    end
  end
end
