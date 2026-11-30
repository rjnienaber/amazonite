private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum SecondaryNetworkAclEntryAction
    Allow
    Deny

    def self.to_json(e : SecondaryNetworkAclEntryAction, json : JSON::Builder) : Nil
      value = case e
              when AEC::SecondaryNetworkAclEntryAction::Allow then "allow"
              when AEC::SecondaryNetworkAclEntryAction::Deny  then "deny"
              else
                raise Exception.new("unknown enum value for 'SecondaryNetworkAclEntryAction' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::SecondaryNetworkAclEntryAction
      value = pull.read_string
      case value
      when "allow" then AEC::SecondaryNetworkAclEntryAction::Allow
      when "deny"  then AEC::SecondaryNetworkAclEntryAction::Deny
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclEntryAction' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::SecondaryNetworkAclEntryAction::Allow then "allow"
      when AEC::SecondaryNetworkAclEntryAction::Deny  then "deny"
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclEntryAction' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::SecondaryNetworkAclEntryAction?
      case key
      when "allow" then AEC::SecondaryNetworkAclEntryAction::Allow
      when "deny"  then AEC::SecondaryNetworkAclEntryAction::Deny
      else
        nil
      end
    end
  end
end
