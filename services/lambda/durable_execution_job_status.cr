private alias AL = Amazonite::Lambda

module Amazonite::Lambda
  enum DurableExecutionJobStatus
    InProgress
    Cancelling
    Cancelled
    Completed
    Failed
    TimedOut

    def self.to_json(e : DurableExecutionJobStatus, json : JSON::Builder) : Nil
      value = case e
              when AL::DurableExecutionJobStatus::InProgress then "IN_PROGRESS"
              when AL::DurableExecutionJobStatus::Cancelling then "CANCELLING"
              when AL::DurableExecutionJobStatus::Cancelled  then "CANCELLED"
              when AL::DurableExecutionJobStatus::Completed  then "COMPLETED"
              when AL::DurableExecutionJobStatus::Failed     then "FAILED"
              when AL::DurableExecutionJobStatus::TimedOut   then "TIMED_OUT"
              else
                raise Exception.new("unknown enum value for 'DurableExecutionJobStatus' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AL::DurableExecutionJobStatus
      value = pull.read_string
      case value
      when "IN_PROGRESS" then AL::DurableExecutionJobStatus::InProgress
      when "CANCELLING"  then AL::DurableExecutionJobStatus::Cancelling
      when "CANCELLED"   then AL::DurableExecutionJobStatus::Cancelled
      when "COMPLETED"   then AL::DurableExecutionJobStatus::Completed
      when "FAILED"      then AL::DurableExecutionJobStatus::Failed
      when "TIMED_OUT"   then AL::DurableExecutionJobStatus::TimedOut
      else
        raise Exception.new("unknown enum value for 'DurableExecutionJobStatus' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AL::DurableExecutionJobStatus::InProgress then "IN_PROGRESS"
      when AL::DurableExecutionJobStatus::Cancelling then "CANCELLING"
      when AL::DurableExecutionJobStatus::Cancelled  then "CANCELLED"
      when AL::DurableExecutionJobStatus::Completed  then "COMPLETED"
      when AL::DurableExecutionJobStatus::Failed     then "FAILED"
      when AL::DurableExecutionJobStatus::TimedOut   then "TIMED_OUT"
      else
        raise Exception.new("unknown enum value for 'DurableExecutionJobStatus' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AL::DurableExecutionJobStatus?
      case key
      when "IN_PROGRESS" then AL::DurableExecutionJobStatus::InProgress
      when "CANCELLING"  then AL::DurableExecutionJobStatus::Cancelling
      when "CANCELLED"   then AL::DurableExecutionJobStatus::Cancelled
      when "COMPLETED"   then AL::DurableExecutionJobStatus::Completed
      when "FAILED"      then AL::DurableExecutionJobStatus::Failed
      when "TIMED_OUT"   then AL::DurableExecutionJobStatus::TimedOut
      else
        nil
      end
    end
  end
end
