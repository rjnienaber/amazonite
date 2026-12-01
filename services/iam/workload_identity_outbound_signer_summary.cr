private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains information about one outbound signer of a workload identity provider.
  #
  # This data type is used as a response element in the
  # [ListWorkloadIdentityProviderOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviderOutboundSigners.html)
  # operation. It is the flat form of what
  # [WorkloadIdentityOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSigners.html)
  # reports per credential format, so `SignerType` tells you an entry's format and which member of
  # `Configuration` is set.
  class WorkloadIdentityOutboundSignerSummary
    # The credential format of the signer. It is also the value you pass to
    # [DisableWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DisableWorkloadIdentityProviderOutboundSigner.html)
    # or
    # [EnableWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_EnableWorkloadIdentityProviderOutboundSigner.html)
    # to act on the signers of that format.
    property signer_type : WorkloadIdentityOutboundSignerTypeType

    # The signer's authority. The `X509` member is set for X.509 signers and the `Jwt` member for JWT
    # signers.
    property configuration : WorkloadIdentityOutboundSignerDetailConfiguration | Nil

    # The signer's status. IAM calculates it from the signer's times rather than storing it. The start
    # time counts as inside the signing window and the end time as outside it. Returned for X.509
    # signers only.
    #
    # - `IN_TRANSITION` – Attached, but `StartSigningTime` has not arrived. IAM publishes the signer's
    # trust material so that verifiers can obtain it before the signer starts signing.
    #
    # - `ACTIVE` – Signing new credentials. This is the only status that issues credentials.
    #
    # - `VALIDATING` – No longer signing, but IAM still publishes the signer's trust material, so
    # credentials it issued still verify.
    #
    # - `INACTIVE` – Retired. The signer neither signs nor verifies.
    property status : WorkloadIdentityOutboundSignerStatusType | Nil

    # The JSON Web Signature (JWS) algorithm, `alg`, that the signer uses. Returned for JWT signers
    # only.
    property signing_algorithm : String | Nil

    # The date and time, in ISO 8601 date-time format, when the signer starts or started signing. For
    # JWT signers, this is when the provider was created.
    property start_signing_time : Time

    # The date and time, in ISO 8601 date-time format, when the signer stops or stopped signing.
    # Absent while there is no end to the signing window. Returned for X.509 signers only.
    property end_signing_time : Time | Nil

    # The date and time, in ISO 8601 date-time format, when the signer's trust material stops being
    # published. Absent while the trust material remains published. Returned for X.509 signers only.
    property discovery_expiration_time : Time | Nil

    def initialize(
      @signer_type : WorkloadIdentityOutboundSignerTypeType,
      @start_signing_time : Time,
      @configuration : WorkloadIdentityOutboundSignerDetailConfiguration | Nil = nil,
      @status : WorkloadIdentityOutboundSignerStatusType | Nil = nil,
      @signing_algorithm : String | Nil = nil,
      @end_signing_time : Time | Nil = nil,
      @discovery_expiration_time : Time | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}SignerType", @signer_type.to_json_object_key}

      if value = @configuration
        params.concat(value.to_query_params("#{prefix}Configuration."))
      end

      if value = @status
        params << {"#{prefix}Status", value.to_json_object_key}
      end

      if value = @signing_algorithm
        params << {"#{prefix}SigningAlgorithm", value}
      end

      params << {"#{prefix}StartSigningTime", Core::QueryValue.time(@start_signing_time)}

      if value = @end_signing_time
        params << {"#{prefix}EndSigningTime", Core::QueryValue.time(value)}
      end

      if value = @discovery_expiration_time
        params << {"#{prefix}DiscoveryExpirationTime", Core::QueryValue.time(value)}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        signer_type: ((n = node.xpath_node("*[local-name()='SignerType']")) ? AI::WorkloadIdentityOutboundSignerTypeType.from_json_object_key?(n.content) : nil).not_nil!,
        configuration: node.xpath_node("*[local-name()='Configuration']").try { |n| WorkloadIdentityOutboundSignerDetailConfiguration.from_xml(n) },
        status: (n = node.xpath_node("*[local-name()='Status']")) ? AI::WorkloadIdentityOutboundSignerStatusType.from_json_object_key?(n.content) : nil,
        signing_algorithm: Core::XMLValue.string(node.xpath_node("*[local-name()='SigningAlgorithm']")),
        start_signing_time: Core::XMLValue.time(node.xpath_node("*[local-name()='StartSigningTime']")).not_nil!,
        end_signing_time: Core::XMLValue.time(node.xpath_node("*[local-name()='EndSigningTime']")),
        discovery_expiration_time: Core::XMLValue.time(node.xpath_node("*[local-name()='DiscoveryExpirationTime']")),
      )
    end

    def validate! : Nil
      if value = @configuration
        value.validate!
      end

      if value = @signing_algorithm
        raise Core::ValidationError.new("SigningAlgorithm length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("SigningAlgorithm length must be <= 64") if value.size > 64
        raise Core::ValidationError.new("SigningAlgorithm does not match the required pattern") unless value.matches?(Regex.new("^[A-Z0-9_]+$"))
      end
    end

    def_equals_and_hash(@signer_type, @configuration, @status, @signing_algorithm, @start_signing_time, @end_signing_time, @discovery_expiration_time)
  end
end
