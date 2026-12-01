private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum TrimOnAttach
    Enabled
    Disabled

    def self.to_json(e : TrimOnAttach, json : JSON::Builder) : Nil
      value = case e
              when AEC::TrimOnAttach::Enabled  then "enabled"
              when AEC::TrimOnAttach::Disabled then "disabled"
              else
                raise Exception.new("unknown enum value for 'TrimOnAttach' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::TrimOnAttach
      value = pull.read_string
      case value
      when "enabled"  then AEC::TrimOnAttach::Enabled
      when "disabled" then AEC::TrimOnAttach::Disabled
      else
        raise Exception.new("unknown enum value for 'TrimOnAttach' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::TrimOnAttach::Enabled  then "enabled"
      when AEC::TrimOnAttach::Disabled then "disabled"
      else
        raise Exception.new("unknown enum value for 'TrimOnAttach' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::TrimOnAttach?
      case key
      when "enabled"  then AEC::TrimOnAttach::Enabled
      when "disabled" then AEC::TrimOnAttach::Disabled
      else
        nil
      end
    end
  end
end
