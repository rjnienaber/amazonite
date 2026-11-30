private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum SecondaryInterfaceVlanMode
    Access

    def self.to_json(e : SecondaryInterfaceVlanMode, json : JSON::Builder) : Nil
      value = case e
              when AEC::SecondaryInterfaceVlanMode::Access then "access"
              else
                raise Exception.new("unknown enum value for 'SecondaryInterfaceVlanMode' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::SecondaryInterfaceVlanMode
      value = pull.read_string
      case value
      when "access" then AEC::SecondaryInterfaceVlanMode::Access
      else
        raise Exception.new("unknown enum value for 'SecondaryInterfaceVlanMode' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::SecondaryInterfaceVlanMode::Access then "access"
      else
        raise Exception.new("unknown enum value for 'SecondaryInterfaceVlanMode' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::SecondaryInterfaceVlanMode?
      case key
      when "access" then AEC::SecondaryInterfaceVlanMode::Access
      else
        nil
      end
    end
  end
end
