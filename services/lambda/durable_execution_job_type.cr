private alias AL = Amazonite::Lambda

module Amazonite::Lambda
  # The type of job.
  enum DurableExecutionJobType
    StopDurableExecutionsByFunction

    def self.to_json(e : DurableExecutionJobType, json : JSON::Builder) : Nil
      json.string(e.to_s)
    end

    def self.from_json(pull : JSON::PullParser) : AL::DurableExecutionJobType
      value = pull.read_string
      case value
      when "StopDurableExecutionsByFunction" then AL::DurableExecutionJobType::StopDurableExecutionsByFunction
      else
        raise Exception.new("unknown enum value for 'DurableExecutionJobType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      to_s
    end

    def self.from_json_object_key?(key : String) : AL::DurableExecutionJobType?
      case key
      when "StopDurableExecutionsByFunction" then AL::DurableExecutionJobType::StopDurableExecutionsByFunction
      else
        nil
      end
    end
  end
end
