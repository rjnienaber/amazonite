private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum AwsOrganizationsFeatureStateValue
    Enabled
    Disabled

    def self.to_json(e : AwsOrganizationsFeatureStateValue, json : JSON::Builder) : Nil
      value = case e
              when AEC::AwsOrganizationsFeatureStateValue::Enabled  then "enabled"
              when AEC::AwsOrganizationsFeatureStateValue::Disabled then "disabled"
              else
                raise Exception.new("unknown enum value for 'AwsOrganizationsFeatureStateValue' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::AwsOrganizationsFeatureStateValue
      value = pull.read_string
      case value
      when "enabled"  then AEC::AwsOrganizationsFeatureStateValue::Enabled
      when "disabled" then AEC::AwsOrganizationsFeatureStateValue::Disabled
      else
        raise Exception.new("unknown enum value for 'AwsOrganizationsFeatureStateValue' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::AwsOrganizationsFeatureStateValue::Enabled  then "enabled"
      when AEC::AwsOrganizationsFeatureStateValue::Disabled then "disabled"
      else
        raise Exception.new("unknown enum value for 'AwsOrganizationsFeatureStateValue' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::AwsOrganizationsFeatureStateValue?
      case key
      when "enabled"  then AEC::AwsOrganizationsFeatureStateValue::Enabled
      when "disabled" then AEC::AwsOrganizationsFeatureStateValue::Disabled
      else
        nil
      end
    end
  end
end
