private alias Core = Amazonite::Core

module Amazonite::Iam
  class DeleteWorkloadIdentityProviderOutboundSignerRequest
    # The Amazon Resource Name (ARN) of the workload identity provider.
    property workload_identity_provider_arn : String

    # The certificate authority of the signer to delete. Specify the `X509` member. `AccountId` must
    # match the account recorded for the signer.
    property outbound_signer : WorkloadIdentityOutboundSignerConfiguration

    def initialize(
      @workload_identity_provider_arn : String,
      @outbound_signer : WorkloadIdentityOutboundSignerConfiguration,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      params.concat(@outbound_signer.to_query_params("#{prefix}OutboundSigner."))
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        outbound_signer: node.xpath_node("*[local-name()='OutboundSigner']").try { |n| WorkloadIdentityOutboundSignerConfiguration.from_xml(n) }.not_nil!,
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

    def_equals_and_hash(@workload_identity_provider_arn, @outbound_signer)
  end
end
