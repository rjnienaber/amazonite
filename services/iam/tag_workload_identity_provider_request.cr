private alias Core = Amazonite::Core

module Amazonite::Iam
  class TagWorkloadIdentityProviderRequest
    # The Amazon Resource Name (ARN) of the workload identity provider to which you want to add tags.
    property workload_identity_provider_arn : String

    # The tags to add to the workload identity provider. Each tag consists of a key name and an
    # associated value. No member can be null, and IAM rejects a tag key in the reserved `aws:`
    # namespace.
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum number of tags, then the
    # entire request fails and the provider's tags are not changed.
    property tags : Array(Tag) = [] of Tag

    def initialize(
      @workload_identity_provider_arn : String,
      @tags : Array(Tag),
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      @tags.each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Tags.member.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        tags: node.xpath_nodes("*[local-name()='Tags']/*[local-name()='member']").map { |n| Tag.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @workload_identity_provider_arn
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be <= 2048") if value.size > 2048
      end

      if value = @tags
        raise Core::ValidationError.new("Tags must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("Tags must have at most 50 item(s)") if value.size > 50
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@workload_identity_provider_arn, @tags)
  end
end
