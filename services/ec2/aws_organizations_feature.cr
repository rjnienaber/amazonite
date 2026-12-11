private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum AwsOrganizationsFeature
    ImageOrganizationPathStamping

    def self.to_json(e : AwsOrganizationsFeature, json : JSON::Builder) : Nil
      value = case e
              when AEC::AwsOrganizationsFeature::ImageOrganizationPathStamping then "image-organization-path-stamping"
              else
                raise Exception.new("unknown enum value for 'AwsOrganizationsFeature' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::AwsOrganizationsFeature
      value = pull.read_string
      case value
      when "image-organization-path-stamping" then AEC::AwsOrganizationsFeature::ImageOrganizationPathStamping
      else
        raise Exception.new("unknown enum value for 'AwsOrganizationsFeature' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::AwsOrganizationsFeature::ImageOrganizationPathStamping then "image-organization-path-stamping"
      else
        raise Exception.new("unknown enum value for 'AwsOrganizationsFeature' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::AwsOrganizationsFeature?
      case key
      when "image-organization-path-stamping" then AEC::AwsOrganizationsFeature::ImageOrganizationPathStamping
      else
        nil
      end
    end
  end
end
