private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteTableAssociationState
    CreateInProgress
    CreateComplete
    CreateFailed
    UpdateInProgress
    UpdateComplete
    UpdateFailed
    DeleteInProgress
    DeleteComplete
    DeleteFailed

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteTableAssociationState, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateInProgress then "create-in-progress"
              when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateComplete   then "create-complete"
              when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateFailed     then "create-failed"
              when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateInProgress then "update-in-progress"
              when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateComplete   then "update-complete"
              when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateFailed     then "update-failed"
              when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteInProgress then "delete-in-progress"
              when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteComplete   then "delete-complete"
              when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteFailed     then "delete-failed"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteTableAssociationState' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState
      value = pull.read_string
      case value
      when "create-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateFailed
      when "update-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateInProgress
      when "update-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateComplete
      when "update-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteFailed
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteTableAssociationState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateInProgress then "create-in-progress"
      when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateComplete   then "create-complete"
      when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateFailed     then "create-failed"
      when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateInProgress then "update-in-progress"
      when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateComplete   then "update-complete"
      when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateFailed     then "update-failed"
      when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteInProgress then "delete-in-progress"
      when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteComplete   then "delete-complete"
      when AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteFailed     then "delete-failed"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteTableAssociationState' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState?
      case key
      when "create-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::CreateFailed
      when "update-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateInProgress
      when "update-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateComplete
      when "update-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::UpdateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkGatewayRouteTableAssociationState::DeleteFailed
      else
        nil
      end
    end
  end
end
