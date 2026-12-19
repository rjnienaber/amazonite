private alias AL = Amazonite::Lambda

module Amazonite::Lambda
  # An execution status that `StopDurableExecutionsByFunction` can stop.
  enum StopDurableExecutionsByFunctionStatusFilter
    Running
    Paused

    def self.to_json(e : StopDurableExecutionsByFunctionStatusFilter, json : JSON::Builder) : Nil
      value = case e
              when AL::StopDurableExecutionsByFunctionStatusFilter::Running then "RUNNING"
              when AL::StopDurableExecutionsByFunctionStatusFilter::Paused  then "PAUSED"
              else
                raise Exception.new("unknown enum value for 'StopDurableExecutionsByFunctionStatusFilter' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AL::StopDurableExecutionsByFunctionStatusFilter
      value = pull.read_string
      case value
      when "RUNNING" then AL::StopDurableExecutionsByFunctionStatusFilter::Running
      when "PAUSED"  then AL::StopDurableExecutionsByFunctionStatusFilter::Paused
      else
        raise Exception.new("unknown enum value for 'StopDurableExecutionsByFunctionStatusFilter' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AL::StopDurableExecutionsByFunctionStatusFilter::Running then "RUNNING"
      when AL::StopDurableExecutionsByFunctionStatusFilter::Paused  then "PAUSED"
      else
        raise Exception.new("unknown enum value for 'StopDurableExecutionsByFunctionStatusFilter' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AL::StopDurableExecutionsByFunctionStatusFilter?
      case key
      when "RUNNING" then AL::StopDurableExecutionsByFunctionStatusFilter::Running
      when "PAUSED"  then AL::StopDurableExecutionsByFunctionStatusFilter::Paused
      else
        nil
      end
    end
  end
end
