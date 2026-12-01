private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [GetWorkloadIdentityTemplateAttestationPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityTemplateAttestationPolicy.html)
  # request.
  class GetWorkloadIdentityTemplateAttestationPolicyResponse
    # The Amazon Resource Name (ARN) of the template, echoed from the request.
    property workload_identity_template_arn : String

    # The template's attestation policy. A success always carries a policy.
    property attestation_policy : String

    def initialize(
      @workload_identity_template_arn : String,
      @attestation_policy : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityTemplateArn", @workload_identity_template_arn}

      params << {"#{prefix}AttestationPolicy", @attestation_policy}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_template_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityTemplateArn']")).not_nil!,
        attestation_policy: Core::XMLValue.string(node.xpath_node("*[local-name()='AttestationPolicy']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @workload_identity_template_arn
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be <= 2048") if value.size > 2048
      end

      if value = @attestation_policy
        raise Core::ValidationError.new("AttestationPolicy length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("AttestationPolicy length must be <= 131072") if value.size > 131072
        raise Core::ValidationError.new("AttestationPolicy does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -ÿ]+$"))
      end
    end

    def_equals_and_hash(@workload_identity_template_arn, @attestation_policy)
  end
end
