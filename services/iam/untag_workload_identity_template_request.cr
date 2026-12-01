private alias Core = Amazonite::Core

module Amazonite::Iam
  class UntagWorkloadIdentityTemplateRequest
    # The Amazon Resource Name (ARN) of the workload identity template from which you want to remove
    # tags.
    property workload_identity_template_arn : String

    # A list of key names as a simple array of strings. The tags with matching keys are removed from
    # the specified workload identity template. No member can be null.
    property tag_keys : Array(String) = [] of String

    def initialize(
      @workload_identity_template_arn : String,
      @tag_keys : Array(String),
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityTemplateArn", @workload_identity_template_arn}

      @tag_keys.each_with_index(1) do |item, i|
        params << {"#{prefix}TagKeys.member.#{i}", item}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_template_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityTemplateArn']")).not_nil!,
        tag_keys: node.xpath_nodes("*[local-name()='TagKeys']/*[local-name()='member']").map { |n| n.content },
      )
    end

    def validate! : Nil
      if value = @workload_identity_template_arn
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be <= 2048") if value.size > 2048
      end

      if value = @tag_keys
        raise Core::ValidationError.new("TagKeys must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("TagKeys must have at most 50 item(s)") if value.size > 50
      end
    end

    def_equals_and_hash(@workload_identity_template_arn, @tag_keys)
  end
end
