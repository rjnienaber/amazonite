private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum SecurityGroupAttributeName
    MaxRules

    def self.to_json(e : SecurityGroupAttributeName, json : JSON::Builder) : Nil
      value = case e
              when AEC::SecurityGroupAttributeName::MaxRules then "maxRules"
              else
                raise Exception.new("unknown enum value for 'SecurityGroupAttributeName' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::SecurityGroupAttributeName
      value = pull.read_string
      case value
      when "maxRules" then AEC::SecurityGroupAttributeName::MaxRules
      else
        raise Exception.new("unknown enum value for 'SecurityGroupAttributeName' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::SecurityGroupAttributeName::MaxRules then "maxRules"
      else
        raise Exception.new("unknown enum value for 'SecurityGroupAttributeName' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::SecurityGroupAttributeName?
      case key
      when "maxRules" then AEC::SecurityGroupAttributeName::MaxRules
      else
        nil
      end
    end
  end
end
