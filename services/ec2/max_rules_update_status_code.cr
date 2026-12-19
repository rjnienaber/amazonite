private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum MaxRulesUpdateStatusCode
    ModifyInProgress
    ModifyComplete
    ModifyFailed

    def self.to_json(e : MaxRulesUpdateStatusCode, json : JSON::Builder) : Nil
      value = case e
              when AEC::MaxRulesUpdateStatusCode::ModifyInProgress then "modify-in-progress"
              when AEC::MaxRulesUpdateStatusCode::ModifyComplete   then "modify-complete"
              when AEC::MaxRulesUpdateStatusCode::ModifyFailed     then "modify-failed"
              else
                raise Exception.new("unknown enum value for 'MaxRulesUpdateStatusCode' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::MaxRulesUpdateStatusCode
      value = pull.read_string
      case value
      when "modify-in-progress" then AEC::MaxRulesUpdateStatusCode::ModifyInProgress
      when "modify-complete"    then AEC::MaxRulesUpdateStatusCode::ModifyComplete
      when "modify-failed"      then AEC::MaxRulesUpdateStatusCode::ModifyFailed
      else
        raise Exception.new("unknown enum value for 'MaxRulesUpdateStatusCode' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::MaxRulesUpdateStatusCode::ModifyInProgress then "modify-in-progress"
      when AEC::MaxRulesUpdateStatusCode::ModifyComplete   then "modify-complete"
      when AEC::MaxRulesUpdateStatusCode::ModifyFailed     then "modify-failed"
      else
        raise Exception.new("unknown enum value for 'MaxRulesUpdateStatusCode' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::MaxRulesUpdateStatusCode?
      case key
      when "modify-in-progress" then AEC::MaxRulesUpdateStatusCode::ModifyInProgress
      when "modify-complete"    then AEC::MaxRulesUpdateStatusCode::ModifyComplete
      when "modify-failed"      then AEC::MaxRulesUpdateStatusCode::ModifyFailed
      else
        nil
      end
    end
  end
end
