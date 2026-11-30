private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum SecondaryNetworkVlanMode
    Access

    def self.to_json(e : SecondaryNetworkVlanMode, json : JSON::Builder) : Nil
      value = case e
              when AEC::SecondaryNetworkVlanMode::Access then "access"
              else
                raise Exception.new("unknown enum value for 'SecondaryNetworkVlanMode' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::SecondaryNetworkVlanMode
      value = pull.read_string
      case value
      when "access" then AEC::SecondaryNetworkVlanMode::Access
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkVlanMode' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::SecondaryNetworkVlanMode::Access then "access"
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkVlanMode' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::SecondaryNetworkVlanMode?
      case key
      when "access" then AEC::SecondaryNetworkVlanMode::Access
      else
        nil
      end
    end
  end
end
