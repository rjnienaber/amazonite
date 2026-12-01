private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  class DisableWorkloadIdentityProviderOutboundSignerRequest
    # The Amazon Resource Name (ARN) of the workload identity provider.
    property workload_identity_provider_arn : String

    # The credential format to disable. The value must be `X509`. IAM rejects `JWT`, because IAM
    # manages the outbound signers for JWT credentials, and you cannot disable, enable or delete them.
    property signer_type : WorkloadIdentityOutboundSignerTypeType

    def initialize(
      @workload_identity_provider_arn : String,
      @signer_type : WorkloadIdentityOutboundSignerTypeType,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      params << {"#{prefix}SignerType", @signer_type.to_json_object_key}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        signer_type: ((n = node.xpath_node("*[local-name()='SignerType']")) ? AI::WorkloadIdentityOutboundSignerTypeType.from_json_object_key?(n.content) : nil).not_nil!,
      )
    end

    def validate! : Nil
      if value = @workload_identity_provider_arn
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be <= 2048") if value.size > 2048
      end
    end

    def_equals_and_hash(@workload_identity_provider_arn, @signer_type)
  end
end
