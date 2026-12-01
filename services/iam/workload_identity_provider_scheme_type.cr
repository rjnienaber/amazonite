private alias AI = Amazonite::Iam

module Amazonite::Iam
  # Contains the naming scheme of the identifiers minted under a workload identity provider.
  #
  # - `SPIFFE` – Renders the identifier in the form defined by SPIFFE (Secure Production Identity
  # Framework For Everyone), an open standard for workload identity, rooted at the provider's
  # `WorkloadIdentityDomain`.
  #
  # - `NONE` – Renders the path alone, with neither the `spiffe://` prefix nor the domain.
  enum WorkloadIdentityProviderSchemeType
    None
    Spiffe

    def self.to_json(e : WorkloadIdentityProviderSchemeType, json : JSON::Builder) : Nil
      value = case e
              when AI::WorkloadIdentityProviderSchemeType::None   then "NONE"
              when AI::WorkloadIdentityProviderSchemeType::Spiffe then "SPIFFE"
              else
                raise Exception.new("unknown enum value for 'WorkloadIdentityProviderSchemeType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AI::WorkloadIdentityProviderSchemeType
      value = pull.read_string
      case value
      when "NONE"   then AI::WorkloadIdentityProviderSchemeType::None
      when "SPIFFE" then AI::WorkloadIdentityProviderSchemeType::Spiffe
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityProviderSchemeType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AI::WorkloadIdentityProviderSchemeType::None   then "NONE"
      when AI::WorkloadIdentityProviderSchemeType::Spiffe then "SPIFFE"
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityProviderSchemeType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AI::WorkloadIdentityProviderSchemeType?
      case key
      when "NONE"   then AI::WorkloadIdentityProviderSchemeType::None
      when "SPIFFE" then AI::WorkloadIdentityProviderSchemeType::Spiffe
      else
        nil
      end
    end
  end
end
