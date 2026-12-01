private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  class EnableWorkloadIdentityProviderOutboundSignerRequest
    # The Amazon Resource Name (ARN) of the workload identity provider.
    property workload_identity_provider_arn : String

    # The credential format to resume. The value must be `X509`. IAM rejects `JWT`, because IAM
    # manages the outbound signers for JWT credentials, and you cannot disable, enable or delete them.
    property signer_type : WorkloadIdentityOutboundSignerTypeType

    # The number of hours before each resumed signer starts signing.
    #
    # Default: 1.
    property signing_delay_in_hours : Int32 | Nil

    def initialize(
      @workload_identity_provider_arn : String,
      @signer_type : WorkloadIdentityOutboundSignerTypeType,
      @signing_delay_in_hours : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      params << {"#{prefix}SignerType", @signer_type.to_json_object_key}

      if value = @signing_delay_in_hours
        params << {"#{prefix}SigningDelayInHours", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        signer_type: ((n = node.xpath_node("*[local-name()='SignerType']")) ? AI::WorkloadIdentityOutboundSignerTypeType.from_json_object_key?(n.content) : nil).not_nil!,
        signing_delay_in_hours: Core::XMLValue.i32(node.xpath_node("*[local-name()='SigningDelayInHours']")),
      )
    end

    def validate! : Nil
      if value = @workload_identity_provider_arn
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be <= 2048") if value.size > 2048
      end

      if value = @signing_delay_in_hours
        raise Core::ValidationError.new("SigningDelayInHours value must be >= 1") if value < 1
        raise Core::ValidationError.new("SigningDelayInHours value must be <= 48") if value > 48
      end
    end

    def_equals_and_hash(@workload_identity_provider_arn, @signer_type, @signing_delay_in_hours)
  end
end
