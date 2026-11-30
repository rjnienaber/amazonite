private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayAllowedAdvertisementType
    Internet
    AwsGlobalNetwork

    def self.to_json(e : VirtualEdgeNetworkGatewayAllowedAdvertisementType, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType::Internet         then "internet"
              when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType::AwsGlobalNetwork then "aws-global-network"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayAllowedAdvertisementType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType
      value = pull.read_string
      case value
      when "internet"           then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType::Internet
      when "aws-global-network" then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType::AwsGlobalNetwork
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayAllowedAdvertisementType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType::Internet         then "internet"
      when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType::AwsGlobalNetwork then "aws-global-network"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayAllowedAdvertisementType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType?
      case key
      when "internet"           then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType::Internet
      when "aws-global-network" then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementType::AwsGlobalNetwork
      else
        nil
      end
    end
  end
end
