private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum MultiAzConfigurationType
    MultiAz1

    def self.to_json(e : MultiAzConfigurationType, json : JSON::Builder) : Nil
      value = case e
              when AEC::MultiAzConfigurationType::MultiAz1 then "multi-az-1"
              else
                raise Exception.new("unknown enum value for 'MultiAzConfigurationType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::MultiAzConfigurationType
      value = pull.read_string
      case value
      when "multi-az-1" then AEC::MultiAzConfigurationType::MultiAz1
      else
        raise Exception.new("unknown enum value for 'MultiAzConfigurationType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::MultiAzConfigurationType::MultiAz1 then "multi-az-1"
      else
        raise Exception.new("unknown enum value for 'MultiAzConfigurationType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::MultiAzConfigurationType?
      case key
      when "multi-az-1" then AEC::MultiAzConfigurationType::MultiAz1
      else
        nil
      end
    end
  end
end
