private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkRouteServerPeerState
    CreateInProgress
    CreateComplete
    CreateFailed
    DeleteInProgress
    DeleteComplete
    DeleteFailed

    def self.to_json(e : VirtualEdgeNetworkRouteServerPeerState, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkRouteServerPeerState::CreateInProgress then "create-in-progress"
              when AEC::VirtualEdgeNetworkRouteServerPeerState::CreateComplete   then "create-complete"
              when AEC::VirtualEdgeNetworkRouteServerPeerState::CreateFailed     then "create-failed"
              when AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteInProgress then "delete-in-progress"
              when AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteComplete   then "delete-complete"
              when AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteFailed     then "delete-failed"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkRouteServerPeerState' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkRouteServerPeerState
      value = pull.read_string
      case value
      when "create-in-progress" then AEC::VirtualEdgeNetworkRouteServerPeerState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkRouteServerPeerState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkRouteServerPeerState::CreateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteFailed
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkRouteServerPeerState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkRouteServerPeerState::CreateInProgress then "create-in-progress"
      when AEC::VirtualEdgeNetworkRouteServerPeerState::CreateComplete   then "create-complete"
      when AEC::VirtualEdgeNetworkRouteServerPeerState::CreateFailed     then "create-failed"
      when AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteInProgress then "delete-in-progress"
      when AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteComplete   then "delete-complete"
      when AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteFailed     then "delete-failed"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkRouteServerPeerState' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkRouteServerPeerState?
      case key
      when "create-in-progress" then AEC::VirtualEdgeNetworkRouteServerPeerState::CreateInProgress
      when "create-complete"    then AEC::VirtualEdgeNetworkRouteServerPeerState::CreateComplete
      when "create-failed"      then AEC::VirtualEdgeNetworkRouteServerPeerState::CreateFailed
      when "delete-in-progress" then AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteInProgress
      when "delete-complete"    then AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteComplete
      when "delete-failed"      then AEC::VirtualEdgeNetworkRouteServerPeerState::DeleteFailed
      else
        nil
      end
    end
  end
end
