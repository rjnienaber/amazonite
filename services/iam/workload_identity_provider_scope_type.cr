private alias AI = Amazonite::Iam

module Amazonite::Iam
  # Contains the scope a workload identity provider is created at, which is fixed at creation.
  # `ACCOUNT` is your account and `ORGANIZATION` is your organization.
  enum WorkloadIdentityProviderScopeType
    Account
    Organization

    def self.to_json(e : WorkloadIdentityProviderScopeType, json : JSON::Builder) : Nil
      value = case e
              when AI::WorkloadIdentityProviderScopeType::Account      then "ACCOUNT"
              when AI::WorkloadIdentityProviderScopeType::Organization then "ORGANIZATION"
              else
                raise Exception.new("unknown enum value for 'WorkloadIdentityProviderScopeType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AI::WorkloadIdentityProviderScopeType
      value = pull.read_string
      case value
      when "ACCOUNT"      then AI::WorkloadIdentityProviderScopeType::Account
      when "ORGANIZATION" then AI::WorkloadIdentityProviderScopeType::Organization
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityProviderScopeType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AI::WorkloadIdentityProviderScopeType::Account      then "ACCOUNT"
      when AI::WorkloadIdentityProviderScopeType::Organization then "ORGANIZATION"
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityProviderScopeType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AI::WorkloadIdentityProviderScopeType?
      case key
      when "ACCOUNT"      then AI::WorkloadIdentityProviderScopeType::Account
      when "ORGANIZATION" then AI::WorkloadIdentityProviderScopeType::Organization
      else
        nil
      end
    end
  end
end
