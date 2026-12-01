private alias AI = Amazonite::Iam

module Amazonite::Iam
  enum WorkloadIdentityOutboundSignerTypeType
    X509
    Jwt

    def self.to_json(e : WorkloadIdentityOutboundSignerTypeType, json : JSON::Builder) : Nil
      value = case e
              when AI::WorkloadIdentityOutboundSignerTypeType::X509 then "X509"
              when AI::WorkloadIdentityOutboundSignerTypeType::Jwt  then "JWT"
              else
                raise Exception.new("unknown enum value for 'WorkloadIdentityOutboundSignerTypeType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AI::WorkloadIdentityOutboundSignerTypeType
      value = pull.read_string
      case value
      when "X509" then AI::WorkloadIdentityOutboundSignerTypeType::X509
      when "JWT"  then AI::WorkloadIdentityOutboundSignerTypeType::Jwt
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityOutboundSignerTypeType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AI::WorkloadIdentityOutboundSignerTypeType::X509 then "X509"
      when AI::WorkloadIdentityOutboundSignerTypeType::Jwt  then "JWT"
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityOutboundSignerTypeType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AI::WorkloadIdentityOutboundSignerTypeType?
      case key
      when "X509" then AI::WorkloadIdentityOutboundSignerTypeType::X509
      when "JWT"  then AI::WorkloadIdentityOutboundSignerTypeType::Jwt
      else
        nil
      end
    end
  end
end
