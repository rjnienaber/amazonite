private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum TrimState
    Enabled
    Disabled

    def self.to_json(e : TrimState, json : JSON::Builder) : Nil
      value = case e
              when AEC::TrimState::Enabled  then "enabled"
              when AEC::TrimState::Disabled then "disabled"
              else
                raise Exception.new("unknown enum value for 'TrimState' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::TrimState
      value = pull.read_string
      case value
      when "enabled"  then AEC::TrimState::Enabled
      when "disabled" then AEC::TrimState::Disabled
      else
        raise Exception.new("unknown enum value for 'TrimState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::TrimState::Enabled  then "enabled"
      when AEC::TrimState::Disabled then "disabled"
      else
        raise Exception.new("unknown enum value for 'TrimState' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::TrimState?
      case key
      when "enabled"  then AEC::TrimState::Enabled
      when "disabled" then AEC::TrimState::Disabled
      else
        nil
      end
    end
  end
end
