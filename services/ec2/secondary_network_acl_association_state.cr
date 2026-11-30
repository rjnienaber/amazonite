private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum SecondaryNetworkAclAssociationState
    CreateInProgress
    CreateComplete
    CreateFailed
    UpdateInProgress
    UpdateComplete
    UpdateFailed
    DeleteInProgress
    DeleteComplete
    DeleteFailed

    def self.to_json(e : SecondaryNetworkAclAssociationState, json : JSON::Builder) : Nil
      value = case e
              when AEC::SecondaryNetworkAclAssociationState::CreateInProgress then "create-in-progress"
              when AEC::SecondaryNetworkAclAssociationState::CreateComplete   then "create-complete"
              when AEC::SecondaryNetworkAclAssociationState::CreateFailed     then "create-failed"
              when AEC::SecondaryNetworkAclAssociationState::UpdateInProgress then "update-in-progress"
              when AEC::SecondaryNetworkAclAssociationState::UpdateComplete   then "update-complete"
              when AEC::SecondaryNetworkAclAssociationState::UpdateFailed     then "update-failed"
              when AEC::SecondaryNetworkAclAssociationState::DeleteInProgress then "delete-in-progress"
              when AEC::SecondaryNetworkAclAssociationState::DeleteComplete   then "delete-complete"
              when AEC::SecondaryNetworkAclAssociationState::DeleteFailed     then "delete-failed"
              else
                raise Exception.new("unknown enum value for 'SecondaryNetworkAclAssociationState' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::SecondaryNetworkAclAssociationState
      value = pull.read_string
      case value
      when "create-in-progress" then AEC::SecondaryNetworkAclAssociationState::CreateInProgress
      when "create-complete"    then AEC::SecondaryNetworkAclAssociationState::CreateComplete
      when "create-failed"      then AEC::SecondaryNetworkAclAssociationState::CreateFailed
      when "update-in-progress" then AEC::SecondaryNetworkAclAssociationState::UpdateInProgress
      when "update-complete"    then AEC::SecondaryNetworkAclAssociationState::UpdateComplete
      when "update-failed"      then AEC::SecondaryNetworkAclAssociationState::UpdateFailed
      when "delete-in-progress" then AEC::SecondaryNetworkAclAssociationState::DeleteInProgress
      when "delete-complete"    then AEC::SecondaryNetworkAclAssociationState::DeleteComplete
      when "delete-failed"      then AEC::SecondaryNetworkAclAssociationState::DeleteFailed
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclAssociationState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::SecondaryNetworkAclAssociationState::CreateInProgress then "create-in-progress"
      when AEC::SecondaryNetworkAclAssociationState::CreateComplete   then "create-complete"
      when AEC::SecondaryNetworkAclAssociationState::CreateFailed     then "create-failed"
      when AEC::SecondaryNetworkAclAssociationState::UpdateInProgress then "update-in-progress"
      when AEC::SecondaryNetworkAclAssociationState::UpdateComplete   then "update-complete"
      when AEC::SecondaryNetworkAclAssociationState::UpdateFailed     then "update-failed"
      when AEC::SecondaryNetworkAclAssociationState::DeleteInProgress then "delete-in-progress"
      when AEC::SecondaryNetworkAclAssociationState::DeleteComplete   then "delete-complete"
      when AEC::SecondaryNetworkAclAssociationState::DeleteFailed     then "delete-failed"
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclAssociationState' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::SecondaryNetworkAclAssociationState?
      case key
      when "create-in-progress" then AEC::SecondaryNetworkAclAssociationState::CreateInProgress
      when "create-complete"    then AEC::SecondaryNetworkAclAssociationState::CreateComplete
      when "create-failed"      then AEC::SecondaryNetworkAclAssociationState::CreateFailed
      when "update-in-progress" then AEC::SecondaryNetworkAclAssociationState::UpdateInProgress
      when "update-complete"    then AEC::SecondaryNetworkAclAssociationState::UpdateComplete
      when "update-failed"      then AEC::SecondaryNetworkAclAssociationState::UpdateFailed
      when "delete-in-progress" then AEC::SecondaryNetworkAclAssociationState::DeleteInProgress
      when "delete-complete"    then AEC::SecondaryNetworkAclAssociationState::DeleteComplete
      when "delete-failed"      then AEC::SecondaryNetworkAclAssociationState::DeleteFailed
      else
        nil
      end
    end
  end
end
