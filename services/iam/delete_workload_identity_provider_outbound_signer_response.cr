private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [DeleteWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProviderOutboundSigner.html)
  # request.
  class DeleteWorkloadIdentityProviderOutboundSignerResponse
    # The provider's Amazon Resource Name (ARN), exactly as specified in the request.
    property workload_identity_provider_arn : String

    # The certificate authority whose signer was removed, exactly as specified in the request.
    property outbound_signer : WorkloadIdentityOutboundSignerConfiguration

    # The status of the deletion. The value is `SUCCEEDED`.
    property status : WorkloadIdentityOutboundSignerDeletionStatusType

    def initialize(
      @workload_identity_provider_arn : String,
      @outbound_signer : WorkloadIdentityOutboundSignerConfiguration,
      @status : WorkloadIdentityOutboundSignerDeletionStatusType,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      params.concat(@outbound_signer.to_query_params("#{prefix}OutboundSigner."))

      params << {"#{prefix}Status", @status.to_json_object_key}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        outbound_signer: node.xpath_node("*[local-name()='OutboundSigner']").try { |n| WorkloadIdentityOutboundSignerConfiguration.from_xml(n) }.not_nil!,
        status: ((n = node.xpath_node("*[local-name()='Status']")) ? AI::WorkloadIdentityOutboundSignerDeletionStatusType.from_json_object_key?(n.content) : nil).not_nil!,
      )
    end

    def validate! : Nil
      if value = @workload_identity_provider_arn
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be <= 2048") if value.size > 2048
      end

      if value = @outbound_signer
        value.validate!
      end
    end

    def_equals_and_hash(@workload_identity_provider_arn, @outbound_signer, @status)
  end
end
