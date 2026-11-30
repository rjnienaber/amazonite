private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteTableState
    CreateInProgress
    CreateComplete
    CreateFailed
    UpdateInProgress
    UpdateComplete
    UpdateFailed
    DeleteInProgress
    DeleteComplete
    DeleteFailed

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteTableState, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateInProgress then "create-in-progress"
              when AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateComplete   then "create-complete"
              when AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateFailed     then "create-failed"
              when AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateInProgress then "update-in-progress"
              when AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateComplete   then "update-complete"
              when AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateFailed     then "update-failed"
              when AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteInProgress then "delete-in-progress"
              when AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteComplete   then "delete-complete"
              when AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteFailed     then "delete-failed"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteTableState' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteTableState
      value = pull.read_string
      case value
      when "create-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateFailed
      when "update-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateInProgress
      when "update-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateComplete
      when "update-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteFailed
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteTableState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateInProgress then "create-in-progress"
      when AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateComplete   then "create-complete"
      when AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateFailed     then "create-failed"
      when AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateInProgress then "update-in-progress"
      when AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateComplete   then "update-complete"
      when AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateFailed     then "update-failed"
      when AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteInProgress then "delete-in-progress"
      when AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteComplete   then "delete-complete"
      when AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteFailed     then "delete-failed"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteTableState' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteTableState?
      case key
      when "create-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableState::CreateFailed
      when "update-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateInProgress
      when "update-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateComplete
      when "update-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableState::UpdateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableState::DeleteFailed
      else
        nil
      end
    end
  end
end
