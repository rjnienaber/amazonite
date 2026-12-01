private alias Core = Amazonite::Core

module Amazonite::Iam
  class DeleteWorkloadIdentityProviderResourcePolicyRequest
    # The Amazon Resource Name (ARN) of the provider whose resource policy you want to remove.
    property workload_identity_provider_arn : String

    def initialize(
      @workload_identity_provider_arn : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @workload_identity_provider_arn
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be <= 2048") if value.size > 2048
      end
    end

    def_equals_and_hash(@workload_identity_provider_arn)
  end
end
