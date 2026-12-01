private alias Core = Amazonite::Core

module Amazonite::Iam
  class CreateWorkloadIdentityProviderOutboundSignerRequest
    # The Amazon Resource Name (ARN) of the workload identity provider.
    property workload_identity_provider_arn : String

    # The certificate authority to attach. Specify the `X509` member.
    property outbound_signer : WorkloadIdentityOutboundSignerConfiguration

    # The number of hours before the new signer starts signing. During that time IAM publishes the
    # signer's trust material, so verifiers can obtain it before the signer starts signing.
    #
    # Default: 1.
    property signing_delay_in_hours : Int32 | Nil

    def initialize(
      @workload_identity_provider_arn : String,
      @outbound_signer : WorkloadIdentityOutboundSignerConfiguration,
      @signing_delay_in_hours : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      params.concat(@outbound_signer.to_query_params("#{prefix}OutboundSigner."))

      if value = @signing_delay_in_hours
        params << {"#{prefix}SigningDelayInHours", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        outbound_signer: node.xpath_node("*[local-name()='OutboundSigner']").try { |n| WorkloadIdentityOutboundSignerConfiguration.from_xml(n) }.not_nil!,
        signing_delay_in_hours: Core::XMLValue.i32(node.xpath_node("*[local-name()='SigningDelayInHours']")),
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

      if value = @signing_delay_in_hours
        raise Core::ValidationError.new("SigningDelayInHours value must be >= 1") if value < 1
        raise Core::ValidationError.new("SigningDelayInHours value must be <= 48") if value > 48
      end
    end

    def_equals_and_hash(@workload_identity_provider_arn, @outbound_signer, @signing_delay_in_hours)
  end
end
