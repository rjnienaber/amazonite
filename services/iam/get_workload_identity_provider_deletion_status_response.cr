private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [GetWorkloadIdentityProviderDeletionStatus](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProviderDeletionStatus.html)
  # request.
  class GetWorkloadIdentityProviderDeletionStatusResponse
    # The Amazon Resource Name (ARN) of the provider the deletion applied to.
    property workload_identity_provider_arn : String

    # The state of the deletion. `SUCCEEDED` means the deletion completed.
    property status : DeletionTaskStatusType

    def initialize(
      @workload_identity_provider_arn : String,
      @status : DeletionTaskStatusType,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      params << {"#{prefix}Status", @status.to_json_object_key}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        status: ((n = node.xpath_node("*[local-name()='Status']")) ? AI::DeletionTaskStatusType.from_json_object_key?(n.content) : nil).not_nil!,
      )
    end

    def validate! : Nil
      if value = @workload_identity_provider_arn
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be <= 2048") if value.size > 2048
      end
    end

    def_equals_and_hash(@workload_identity_provider_arn, @status)
  end
end
