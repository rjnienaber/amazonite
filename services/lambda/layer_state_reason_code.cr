private alias AL = Amazonite::Lambda

module Amazonite::Lambda
  enum LayerStateReasonCode
    InternalError

    def self.to_json(e : LayerStateReasonCode, json : JSON::Builder) : Nil
      json.string(e.to_s)
    end

    def self.from_json(pull : JSON::PullParser) : AL::LayerStateReasonCode
      value = pull.read_string
      case value
      when "InternalError" then AL::LayerStateReasonCode::InternalError
      else
        raise Exception.new("unknown enum value for 'LayerStateReasonCode' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      to_s
    end

    def self.from_json_object_key?(key : String) : AL::LayerStateReasonCode?
      case key
      when "InternalError" then AL::LayerStateReasonCode::InternalError
      else
        nil
      end
    end
  end
end
