private alias AS = Amazonite::Sts

module Amazonite::Sts
  enum WebIdentityTokenTypeType
    AwsIdentity
    JwtSvid

    def self.to_json(e : WebIdentityTokenTypeType, json : JSON::Builder) : Nil
      value = case e
              when AS::WebIdentityTokenTypeType::AwsIdentity then "AWSIdentity"
              when AS::WebIdentityTokenTypeType::JwtSvid     then "JWT_SVID"
              else
                raise Exception.new("unknown enum value for 'WebIdentityTokenTypeType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AS::WebIdentityTokenTypeType
      value = pull.read_string
      case value
      when "AWSIdentity" then AS::WebIdentityTokenTypeType::AwsIdentity
      when "JWT_SVID"    then AS::WebIdentityTokenTypeType::JwtSvid
      else
        raise Exception.new("unknown enum value for 'WebIdentityTokenTypeType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AS::WebIdentityTokenTypeType::AwsIdentity then "AWSIdentity"
      when AS::WebIdentityTokenTypeType::JwtSvid     then "JWT_SVID"
      else
        raise Exception.new("unknown enum value for 'WebIdentityTokenTypeType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AS::WebIdentityTokenTypeType?
      case key
      when "AWSIdentity" then AS::WebIdentityTokenTypeType::AwsIdentity
      when "JWT_SVID"    then AS::WebIdentityTokenTypeType::JwtSvid
      else
        nil
      end
    end
  end
end
