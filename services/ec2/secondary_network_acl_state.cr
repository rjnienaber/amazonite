private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum SecondaryNetworkAclState
    CreateInProgress
    CreateComplete
    CreateFailed
    UpdateInProgress
    UpdateComplete
    UpdateFailed
    DeleteInProgress
    DeleteComplete
    DeleteFailed

    def self.to_json(e : SecondaryNetworkAclState, json : JSON::Builder) : Nil
      value = case e
              when AEC::SecondaryNetworkAclState::CreateInProgress then "create-in-progress"
              when AEC::SecondaryNetworkAclState::CreateComplete   then "create-complete"
              when AEC::SecondaryNetworkAclState::CreateFailed     then "create-failed"
              when AEC::SecondaryNetworkAclState::UpdateInProgress then "update-in-progress"
              when AEC::SecondaryNetworkAclState::UpdateComplete   then "update-complete"
              when AEC::SecondaryNetworkAclState::UpdateFailed     then "update-failed"
              when AEC::SecondaryNetworkAclState::DeleteInProgress then "delete-in-progress"
              when AEC::SecondaryNetworkAclState::DeleteComplete   then "delete-complete"
              when AEC::SecondaryNetworkAclState::DeleteFailed     then "delete-failed"
              else
                raise Exception.new("unknown enum value for 'SecondaryNetworkAclState' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::SecondaryNetworkAclState
      value = pull.read_string
      case value
      when "create-in-progress" then AEC::SecondaryNetworkAclState::CreateInProgress
      when "create-complete"    then AEC::SecondaryNetworkAclState::CreateComplete
      when "create-failed"      then AEC::SecondaryNetworkAclState::CreateFailed
      when "update-in-progress" then AEC::SecondaryNetworkAclState::UpdateInProgress
      when "update-complete"    then AEC::SecondaryNetworkAclState::UpdateComplete
      when "update-failed"      then AEC::SecondaryNetworkAclState::UpdateFailed
      when "delete-in-progress" then AEC::SecondaryNetworkAclState::DeleteInProgress
      when "delete-complete"    then AEC::SecondaryNetworkAclState::DeleteComplete
      when "delete-failed"      then AEC::SecondaryNetworkAclState::DeleteFailed
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::SecondaryNetworkAclState::CreateInProgress then "create-in-progress"
      when AEC::SecondaryNetworkAclState::CreateComplete   then "create-complete"
      when AEC::SecondaryNetworkAclState::CreateFailed     then "create-failed"
      when AEC::SecondaryNetworkAclState::UpdateInProgress then "update-in-progress"
      when AEC::SecondaryNetworkAclState::UpdateComplete   then "update-complete"
      when AEC::SecondaryNetworkAclState::UpdateFailed     then "update-failed"
      when AEC::SecondaryNetworkAclState::DeleteInProgress then "delete-in-progress"
      when AEC::SecondaryNetworkAclState::DeleteComplete   then "delete-complete"
      when AEC::SecondaryNetworkAclState::DeleteFailed     then "delete-failed"
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclState' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::SecondaryNetworkAclState?
      case key
      when "create-in-progress" then AEC::SecondaryNetworkAclState::CreateInProgress
      when "create-complete"    then AEC::SecondaryNetworkAclState::CreateComplete
      when "create-failed"      then AEC::SecondaryNetworkAclState::CreateFailed
      when "update-in-progress" then AEC::SecondaryNetworkAclState::UpdateInProgress
      when "update-complete"    then AEC::SecondaryNetworkAclState::UpdateComplete
      when "update-failed"      then AEC::SecondaryNetworkAclState::UpdateFailed
      when "delete-in-progress" then AEC::SecondaryNetworkAclState::DeleteInProgress
      when "delete-complete"    then AEC::SecondaryNetworkAclState::DeleteComplete
      when "delete-failed"      then AEC::SecondaryNetworkAclState::DeleteFailed
      else
        nil
      end
    end
  end
end
