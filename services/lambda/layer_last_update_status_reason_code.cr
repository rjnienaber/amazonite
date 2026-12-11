private alias AL = Amazonite::Lambda

module Amazonite::Lambda
  enum LayerLastUpdateStatusReasonCode
    InternalError

    def self.to_json(e : LayerLastUpdateStatusReasonCode, json : JSON::Builder) : Nil
      json.string(e.to_s)
    end

    def self.from_json(pull : JSON::PullParser) : AL::LayerLastUpdateStatusReasonCode
      value = pull.read_string
      case value
      when "InternalError" then AL::LayerLastUpdateStatusReasonCode::InternalError
      else
        raise Exception.new("unknown enum value for 'LayerLastUpdateStatusReasonCode' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      to_s
    end

    def self.from_json_object_key?(key : String) : AL::LayerLastUpdateStatusReasonCode?
      case key
      when "InternalError" then AL::LayerLastUpdateStatusReasonCode::InternalError
      else
        nil
      end
    end
  end
end
