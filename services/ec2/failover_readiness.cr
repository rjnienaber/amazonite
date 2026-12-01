private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum FailoverReadiness
    Ready
    NotReady
    InsufficientData

    def self.to_json(e : FailoverReadiness, json : JSON::Builder) : Nil
      value = case e
              when AEC::FailoverReadiness::Ready            then "ready"
              when AEC::FailoverReadiness::NotReady         then "not-ready"
              when AEC::FailoverReadiness::InsufficientData then "insufficient-data"
              else
                raise Exception.new("unknown enum value for 'FailoverReadiness' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::FailoverReadiness
      value = pull.read_string
      case value
      when "ready"             then AEC::FailoverReadiness::Ready
      when "not-ready"         then AEC::FailoverReadiness::NotReady
      when "insufficient-data" then AEC::FailoverReadiness::InsufficientData
      else
        raise Exception.new("unknown enum value for 'FailoverReadiness' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::FailoverReadiness::Ready            then "ready"
      when AEC::FailoverReadiness::NotReady         then "not-ready"
      when AEC::FailoverReadiness::InsufficientData then "insufficient-data"
      else
        raise Exception.new("unknown enum value for 'FailoverReadiness' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::FailoverReadiness?
      case key
      when "ready"             then AEC::FailoverReadiness::Ready
      when "not-ready"         then AEC::FailoverReadiness::NotReady
      when "insufficient-data" then AEC::FailoverReadiness::InsufficientData
      else
        nil
      end
    end
  end
end
