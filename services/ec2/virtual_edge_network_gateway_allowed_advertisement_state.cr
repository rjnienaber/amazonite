private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayAllowedAdvertisementState
    CreateInProgress
    CreateComplete
    CreateFailed
    DeleteInProgress
    DeleteComplete
    DeleteFailed

    def self.to_json(e : VirtualEdgeNetworkGatewayAllowedAdvertisementState, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateInProgress then "create-in-progress"
              when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateComplete   then "create-complete"
              when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateFailed     then "create-failed"
              when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteInProgress then "delete-in-progress"
              when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteComplete   then "delete-complete"
              when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteFailed     then "delete-failed"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayAllowedAdvertisementState' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState
      value = pull.read_string
      case value
      when "create-in-progress" then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteFailed
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayAllowedAdvertisementState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateInProgress then "create-in-progress"
      when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateComplete   then "create-complete"
      when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateFailed     then "create-failed"
      when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteInProgress then "delete-in-progress"
      when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteComplete   then "delete-complete"
      when AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteFailed     then "delete-failed"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayAllowedAdvertisementState' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState?
      case key
      when "create-in-progress" then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::CreateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkGatewayAllowedAdvertisementState::DeleteFailed
      else
        nil
      end
    end
  end
end
