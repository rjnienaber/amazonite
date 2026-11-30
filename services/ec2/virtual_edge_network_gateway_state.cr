private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayState
    CreateInProgress
    CreateComplete
    CreateFailed
    UpdateInProgress
    UpdateComplete
    UpdateFailed
    DeleteInProgress
    DeleteComplete
    DeleteFailed

    def self.to_json(e : VirtualEdgeNetworkGatewayState, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayState::CreateInProgress then "create-in-progress"
              when AEC::VirtualEdgeNetworkGatewayState::CreateComplete   then "create-complete"
              when AEC::VirtualEdgeNetworkGatewayState::CreateFailed     then "create-failed"
              when AEC::VirtualEdgeNetworkGatewayState::UpdateInProgress then "update-in-progress"
              when AEC::VirtualEdgeNetworkGatewayState::UpdateComplete   then "update-complete"
              when AEC::VirtualEdgeNetworkGatewayState::UpdateFailed     then "update-failed"
              when AEC::VirtualEdgeNetworkGatewayState::DeleteInProgress then "delete-in-progress"
              when AEC::VirtualEdgeNetworkGatewayState::DeleteComplete   then "delete-complete"
              when AEC::VirtualEdgeNetworkGatewayState::DeleteFailed     then "delete-failed"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayState' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayState
      value = pull.read_string
      case value
      when "create-in-progress" then AEC::VirtualEdgeNetworkGatewayState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkGatewayState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkGatewayState::CreateFailed
      when "update-in-progress" then AEC::VirtualEdgeNetworkGatewayState::UpdateInProgress
      when "update-complete"    then AEC::VirtualEdgeNetworkGatewayState::UpdateComplete
      when "update-failed"      then AEC::VirtualEdgeNetworkGatewayState::UpdateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkGatewayState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkGatewayState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkGatewayState::DeleteFailed
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayState::CreateInProgress then "create-in-progress"
      when AEC::VirtualEdgeNetworkGatewayState::CreateComplete   then "create-complete"
      when AEC::VirtualEdgeNetworkGatewayState::CreateFailed     then "create-failed"
      when AEC::VirtualEdgeNetworkGatewayState::UpdateInProgress then "update-in-progress"
      when AEC::VirtualEdgeNetworkGatewayState::UpdateComplete   then "update-complete"
      when AEC::VirtualEdgeNetworkGatewayState::UpdateFailed     then "update-failed"
      when AEC::VirtualEdgeNetworkGatewayState::DeleteInProgress then "delete-in-progress"
      when AEC::VirtualEdgeNetworkGatewayState::DeleteComplete   then "delete-complete"
      when AEC::VirtualEdgeNetworkGatewayState::DeleteFailed     then "delete-failed"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayState' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayState?
      case key
      when "create-in-progress" then AEC::VirtualEdgeNetworkGatewayState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkGatewayState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkGatewayState::CreateFailed
      when "update-in-progress" then AEC::VirtualEdgeNetworkGatewayState::UpdateInProgress
      when "update-complete"    then AEC::VirtualEdgeNetworkGatewayState::UpdateComplete
      when "update-failed"      then AEC::VirtualEdgeNetworkGatewayState::UpdateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkGatewayState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkGatewayState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkGatewayState::DeleteFailed
      else
        nil
      end
    end
  end
end
