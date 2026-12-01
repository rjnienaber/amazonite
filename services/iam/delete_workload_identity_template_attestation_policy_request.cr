private alias Core = Amazonite::Core

module Amazonite::Iam
  class DeleteWorkloadIdentityTemplateAttestationPolicyRequest
    # The Amazon Resource Name (ARN) of the template whose policy is removed.
    property workload_identity_template_arn : String

    def initialize(
      @workload_identity_template_arn : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityTemplateArn", @workload_identity_template_arn}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_template_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityTemplateArn']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @workload_identity_template_arn
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be <= 2048") if value.size > 2048
      end
    end

    def_equals_and_hash(@workload_identity_template_arn)
  end
end
