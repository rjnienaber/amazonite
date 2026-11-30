private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteAnnouncementTarget
    Local
    AwsGlobalNetwork
    Internet

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteAnnouncementTarget, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::Local            then "local"
              when AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::AwsGlobalNetwork then "aws-global-network"
              when AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::Internet         then "internet"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteAnnouncementTarget' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget
      value = pull.read_string
      case value
      when "local"              then AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::Local
      when "aws-global-network" then AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::AwsGlobalNetwork
      when "internet"           then AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::Internet
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteAnnouncementTarget' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::Local            then "local"
      when AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::AwsGlobalNetwork then "aws-global-network"
      when AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::Internet         then "internet"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteAnnouncementTarget' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget?
      case key
      when "local"              then AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::Local
      when "aws-global-network" then AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::AwsGlobalNetwork
      when "internet"           then AEC::VirtualEdgeNetworkGatewayRouteAnnouncementTarget::Internet
      else
        nil
      end
    end
  end
end
