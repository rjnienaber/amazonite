private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [DeleteWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityTemplate.html)
  # request.
  class DeleteWorkloadIdentityTemplateResponse
    # The Amazon Resource Name (ARN) of the deleted template.
    property workload_identity_template_arn : String

    # The status of the deletion.
    property status : WorkloadIdentityTemplateDeletionStatusType

    def initialize(
      @workload_identity_template_arn : String,
      @status : WorkloadIdentityTemplateDeletionStatusType,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityTemplateArn", @workload_identity_template_arn}

      params << {"#{prefix}Status", @status.to_json_object_key}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_template_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityTemplateArn']")).not_nil!,
        status: ((n = node.xpath_node("*[local-name()='Status']")) ? AI::WorkloadIdentityTemplateDeletionStatusType.from_json_object_key?(n.content) : nil).not_nil!,
      )
    end

    def validate! : Nil
      if value = @workload_identity_template_arn
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be <= 2048") if value.size > 2048
      end
    end

    def_equals_and_hash(@workload_identity_template_arn, @status)
  end
end
