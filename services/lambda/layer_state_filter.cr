private alias AL = Amazonite::Lambda

module Amazonite::Lambda
  enum LayerStateFilter
    None
    Active
    Deleting
    Failed
    Pending

    def self.to_json(e : LayerStateFilter, json : JSON::Builder) : Nil
      json.string(e.to_s)
    end

    def self.from_json(pull : JSON::PullParser) : AL::LayerStateFilter
      value = pull.read_string
      case value
      when "None"     then AL::LayerStateFilter::None
      when "Active"   then AL::LayerStateFilter::Active
      when "Deleting" then AL::LayerStateFilter::Deleting
      when "Failed"   then AL::LayerStateFilter::Failed
      when "Pending"  then AL::LayerStateFilter::Pending
      else
        raise Exception.new("unknown enum value for 'LayerStateFilter' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      to_s
    end

    def self.from_json_object_key?(key : String) : AL::LayerStateFilter?
      case key
      when "None"     then AL::LayerStateFilter::None
      when "Active"   then AL::LayerStateFilter::Active
      when "Deleting" then AL::LayerStateFilter::Deleting
      when "Failed"   then AL::LayerStateFilter::Failed
      when "Pending"  then AL::LayerStateFilter::Pending
      else
        nil
      end
    end
  end
end
