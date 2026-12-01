private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the read-only form of one JWT outbound signer, as reported in the `Jwt` member of a
  # [WorkloadIdentityOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSigners.html)
  # object.
  #
  # IAM creates these keys with the provider and rotates them on its own schedule, so you attach
  # nothing here. What you read back is which algorithm each key signs under, and since when.
  #
  # This data type carries no status and no retirement times, unlike the X.509 signer detail,
  # because these keys are never disabled, deleted or scheduled to stop. Every key reported is
  # signing.
  class WorkloadIdentityJwtOutboundSignerDetail
    # The JSON Web Signature (JWS) algorithm, `alg`, that the key signs under. It matches both the
    # `alg` header of the credentials this key issues and the `alg` of its JWKS entry.
    property signing_algorithm : String | Nil

    # The key's own configuration.
    property configuration : WorkloadIdentityJwtSignerConfiguration | Nil

    # The date and time, in ISO 8601 date-time format, when the provider was created. These keys sign
    # from the moment the provider exists, with no propagation wait.
    property start_signing_time : Time | Nil

    def initialize(
      @signing_algorithm : String | Nil = nil,
      @configuration : WorkloadIdentityJwtSignerConfiguration | Nil = nil,
      @start_signing_time : Time | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @signing_algorithm
        params << {"#{prefix}SigningAlgorithm", value}
      end

      if value = @configuration
        params.concat(value.to_query_params("#{prefix}Configuration."))
      end

      if value = @start_signing_time
        params << {"#{prefix}StartSigningTime", Core::QueryValue.time(value)}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        signing_algorithm: Core::XMLValue.string(node.xpath_node("*[local-name()='SigningAlgorithm']")),
        configuration: node.xpath_node("*[local-name()='Configuration']").try { |n| WorkloadIdentityJwtSignerConfiguration.from_xml(n) },
        start_signing_time: Core::XMLValue.time(node.xpath_node("*[local-name()='StartSigningTime']")),
      )
    end

    def validate! : Nil
      if value = @signing_algorithm
        raise Core::ValidationError.new("SigningAlgorithm length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("SigningAlgorithm length must be <= 64") if value.size > 64
        raise Core::ValidationError.new("SigningAlgorithm does not match the required pattern") unless value.matches?(Regex.new("^[A-Z0-9_]+$"))
      end

      if value = @configuration
        value.validate!
      end
    end

    def_equals_and_hash(@signing_algorithm, @configuration, @start_signing_time)
  end
end
