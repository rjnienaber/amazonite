private alias AI = Amazonite::Iam

module Amazonite::Iam
  # Contains the scope a workload identity or a workload identity template is created at. `ACCOUNT`
  # is your account and `ORGANIZATION` is your organization.
  enum WorkloadIdentityResourceScopeType
    Account
    Organization

    def self.to_json(e : WorkloadIdentityResourceScopeType, json : JSON::Builder) : Nil
      value = case e
              when AI::WorkloadIdentityResourceScopeType::Account      then "ACCOUNT"
              when AI::WorkloadIdentityResourceScopeType::Organization then "ORGANIZATION"
              else
                raise Exception.new("unknown enum value for 'WorkloadIdentityResourceScopeType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AI::WorkloadIdentityResourceScopeType
      value = pull.read_string
      case value
      when "ACCOUNT"      then AI::WorkloadIdentityResourceScopeType::Account
      when "ORGANIZATION" then AI::WorkloadIdentityResourceScopeType::Organization
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityResourceScopeType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AI::WorkloadIdentityResourceScopeType::Account      then "ACCOUNT"
      when AI::WorkloadIdentityResourceScopeType::Organization then "ORGANIZATION"
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityResourceScopeType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AI::WorkloadIdentityResourceScopeType?
      case key
      when "ACCOUNT"      then AI::WorkloadIdentityResourceScopeType::Account
      when "ORGANIZATION" then AI::WorkloadIdentityResourceScopeType::Organization
      else
        nil
      end
    end
  end
end
