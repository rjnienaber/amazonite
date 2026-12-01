private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [DeleteWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProvider.html)
  # request.
  class DeleteWorkloadIdentityProviderResponse
    # The identifier of the deletion. Pass it to
    # [GetWorkloadIdentityProviderDeletionStatus](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProviderDeletionStatus.html)
    # to read the deletion's status.
    property deletion_task_id : String | Nil

    def initialize(
      @deletion_task_id : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @deletion_task_id
        params << {"#{prefix}DeletionTaskId", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        deletion_task_id: Core::XMLValue.string(node.xpath_node("*[local-name()='DeletionTaskId']")),
      )
    end

    def validate! : Nil
      if value = @deletion_task_id
        raise Core::ValidationError.new("DeletionTaskId length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("DeletionTaskId length must be <= 1000") if value.size > 1000
      end
    end

    def_equals_and_hash(@deletion_task_id)
  end
end
