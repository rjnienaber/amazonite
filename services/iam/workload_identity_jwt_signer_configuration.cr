private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the configuration of an IAM-managed JWT signing key.
  class WorkloadIdentityJwtSignerConfiguration
    # The key's algorithm, for example `ECC_NIST_P384`.
    property key_algorithm : String

    def initialize(
      @key_algorithm : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}KeyAlgorithm", @key_algorithm}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        key_algorithm: Core::XMLValue.string(node.xpath_node("*[local-name()='KeyAlgorithm']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @key_algorithm
        raise Core::ValidationError.new("KeyAlgorithm length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("KeyAlgorithm length must be <= 64") if value.size > 64
        raise Core::ValidationError.new("KeyAlgorithm does not match the required pattern") unless value.matches?(Regex.new("^[A-Z0-9_]+$"))
      end
    end

    def_equals_and_hash(@key_algorithm)
  end
end
