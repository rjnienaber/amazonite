private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [ListWorkloadIdentityProviderOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviderOutboundSigners.html)
  # request.
  class ListWorkloadIdentityProviderOutboundSignersResponse
    # The outbound signers on this page. The list is empty when the provider has no signers.
    property outbound_signers : Array(WorkloadIdentityOutboundSignerSummary) = [] of WorkloadIdentityOutboundSignerSummary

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
      @outbound_signers : Array(WorkloadIdentityOutboundSignerSummary),
      @is_truncated : Bool,
      @marker : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      @outbound_signers.each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}OutboundSigners.member.#{i}."))
      end

      params << {"#{prefix}IsTruncated", Core::QueryValue.bool(@is_truncated)}

      if value = @marker
        params << {"#{prefix}Marker", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        outbound_signers: node.xpath_nodes("*[local-name()='OutboundSigners']/*[local-name()='member']").map { |n| WorkloadIdentityOutboundSignerSummary.from_xml(n) },
        is_truncated: Core::XMLValue.bool(node.xpath_node("*[local-name()='IsTruncated']")).not_nil!,
        marker: Core::XMLValue.string(node.xpath_node("*[local-name()='Marker']")),
      )
    end

    def validate! : Nil
      if value = @outbound_signers
        raise Core::ValidationError.new("OutboundSigners must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("OutboundSigners must have at most 1000 item(s)") if value.size > 1000
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@outbound_signers, @is_truncated, @marker)
  end
end
