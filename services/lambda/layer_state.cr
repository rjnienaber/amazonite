private alias AL = Amazonite::Lambda

module Amazonite::Lambda
  enum LayerState
    Active
    Deleting
    Failed
    Pending

    def self.to_json(e : LayerState, json : JSON::Builder) : Nil
      json.string(e.to_s)
    end

    def self.from_json(pull : JSON::PullParser) : AL::LayerState
      value = pull.read_string
      case value
      when "Active"   then AL::LayerState::Active
      when "Deleting" then AL::LayerState::Deleting
      when "Failed"   then AL::LayerState::Failed
      when "Pending"  then AL::LayerState::Pending
      else
        raise Exception.new("unknown enum value for 'LayerState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      to_s
    end

    def self.from_json_object_key?(key : String) : AL::LayerState?
      case key
      when "Active"   then AL::LayerState::Active
      when "Deleting" then AL::LayerState::Deleting
      when "Failed"   then AL::LayerState::Failed
      when "Pending"  then AL::LayerState::Pending
      else
        nil
      end
    end
  end
end
