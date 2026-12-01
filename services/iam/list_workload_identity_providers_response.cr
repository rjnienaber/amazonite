private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [ListWorkloadIdentityProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviders.html)
  # request.
  class ListWorkloadIdentityProvidersResponse
    # A list of providers. The list is empty when the collection holds no provider.
    property workload_identity_providers : Array(WorkloadIdentityProviderListEntry) = [] of WorkloadIdentityProviderListEntry

    # A flag that indicates whether there are more items to return. If your results were truncated,
    # you can make a subsequent pagination request using the `Marker` request parameter to retrieve
    # more items. Note that IAM might return fewer than the `MaxItems` number of results even when
    # there are more results available. We recommend that you check `IsTruncated` after every call to
    # ensure that you receive all your results.
    property is_truncated : Bool | Nil

    # When `IsTruncated` is `true`, this element is present and contains the value to use for the
    # `Marker` parameter in a subsequent pagination request.
    property marker : String | Nil

    def initialize(
      @workload_identity_providers : Array(WorkloadIdentityProviderListEntry),
      @is_truncated : Bool | Nil = nil,
      @marker : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      @workload_identity_providers.each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}WorkloadIdentityProviders.member.#{i}."))
      end

      if value = @is_truncated
        params << {"#{prefix}IsTruncated", Core::QueryValue.bool(value)}
      end

      if value = @marker
        params << {"#{prefix}Marker", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_providers: node.xpath_nodes("*[local-name()='WorkloadIdentityProviders']/*[local-name()='member']").map { |n| WorkloadIdentityProviderListEntry.from_xml(n) },
        is_truncated: Core::XMLValue.bool(node.xpath_node("*[local-name()='IsTruncated']")),
        marker: Core::XMLValue.string(node.xpath_node("*[local-name()='Marker']")),
      )
    end

    def validate! : Nil
      if value = @workload_identity_providers
        raise Core::ValidationError.new("WorkloadIdentityProviders must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("WorkloadIdentityProviders must have at most 1000 item(s)") if value.size > 1000
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@workload_identity_providers, @is_truncated, @marker)
  end
end
