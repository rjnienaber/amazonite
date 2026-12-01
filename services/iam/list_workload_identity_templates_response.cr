private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [ListWorkloadIdentityTemplates](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityTemplates.html)
  # request.
  class ListWorkloadIdentityTemplatesResponse
    # A list of templates. The list is empty when nothing matches.
    property workload_identity_templates : Array(WorkloadIdentityTemplateSummary) = [] of WorkloadIdentityTemplateSummary

    # A flag that indicates whether there are more items to return. If your results were truncated,
    # you can make a subsequent pagination request using the `Marker` request parameter to retrieve
    # more items. Note that IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check `IsTruncated` after every call to
    # ensure that you receive all your results.
    property is_truncated : Bool

    # When `IsTruncated` is `true`, this element is present and contains the value to use for the
    # `Marker` parameter in a subsequent pagination request.
    property marker : String | Nil

    def initialize(
      @workload_identity_templates : Array(WorkloadIdentityTemplateSummary),
      @is_truncated : Bool,
      @marker : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      @workload_identity_templates.each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}WorkloadIdentityTemplates.member.#{i}."))
      end

      params << {"#{prefix}IsTruncated", Core::QueryValue.bool(@is_truncated)}

      if value = @marker
        params << {"#{prefix}Marker", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_templates: node.xpath_nodes("*[local-name()='WorkloadIdentityTemplates']/*[local-name()='member']").map { |n| WorkloadIdentityTemplateSummary.from_xml(n) },
        is_truncated: Core::XMLValue.bool(node.xpath_node("*[local-name()='IsTruncated']")).not_nil!,
        marker: Core::XMLValue.string(node.xpath_node("*[local-name()='Marker']")),
      )
    end

    def validate! : Nil
      if value = @workload_identity_templates
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@workload_identity_templates, @is_truncated, @marker)
  end
end
