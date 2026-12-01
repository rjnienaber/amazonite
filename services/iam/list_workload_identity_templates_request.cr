private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  class ListWorkloadIdentityTemplatesRequest
    # The Amazon Resource Name (ARN) of the workload identity provider whose templates are listed.
    property workload_identity_provider_arn : String

    # The scope to list templates at.
    property resource_scope : WorkloadIdentityResourceScopeType | Nil

    # Use this parameter only when paginating results and only after you receive a response indicating
    # that the results are truncated. Set it to the value of the `Marker` element in the response that
    # you received to indicate where the next call should start.
    property marker : String | Nil

    # Use this only when paginating results to indicate the maximum number of items you want in the
    # response. If additional items exist beyond the maximum you specify, the `IsTruncated` response
    # element is `true`. Note that IAM might return fewer results, even when there are more results
    # available. In that case, the `IsTruncated` response element returns `true`, and `Marker`
    # contains a value to include in the subsequent call that tells the service where to continue
    # from.
    property max_items : Int32 | Nil

    # A filter expression that narrows the page to templates whose attestation policy admits a given
    # service principal.
    #
    # The only supported attribute is `service_principal` and the only supported filter type is `=`,
    # so an expression reads `service_principal = "eks.amazonaws.com"`. The value is the service
    # principal as it is written in a policy, for example `eks.amazonaws.com`. Whitespace around `=`
    # is optional. If you omit the filter, the list is not filtered. A filter that is present but
    # blank is rejected. A value that IAM does not recognize as a service principal returns
    # `InvalidInputException` rather than an empty page.
    property filter : String | Nil

    def initialize(
      @workload_identity_provider_arn : String,
      @resource_scope : WorkloadIdentityResourceScopeType | Nil = nil,
      @marker : String | Nil = nil,
      @max_items : Int32 | Nil = nil,
      @filter : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      if value = @resource_scope
        params << {"#{prefix}ResourceScope", value.to_json_object_key}
      end

      if value = @marker
        params << {"#{prefix}Marker", value}
      end

      if value = @max_items
        params << {"#{prefix}MaxItems", value.to_s}
      end

      if value = @filter
        params << {"#{prefix}Filter", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        resource_scope: (n = node.xpath_node("*[local-name()='ResourceScope']")) ? AI::WorkloadIdentityResourceScopeType.from_json_object_key?(n.content) : nil,
        marker: Core::XMLValue.string(node.xpath_node("*[local-name()='Marker']")),
        max_items: Core::XMLValue.i32(node.xpath_node("*[local-name()='MaxItems']")),
        filter: Core::XMLValue.string(node.xpath_node("*[local-name()='Filter']")),
      )
    end

    def validate! : Nil
      if value = @workload_identity_provider_arn
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be <= 2048") if value.size > 2048
      end

      if value = @marker
        raise Core::ValidationError.new("Marker length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("Marker length must be <= 320") if value.size > 320
        raise Core::ValidationError.new("Marker does not match the required pattern") unless value.matches?(Regex.new("^[ -ÿ]+$"))
      end

      if value = @max_items
        raise Core::ValidationError.new("MaxItems value must be >= 1") if value < 1
        raise Core::ValidationError.new("MaxItems value must be <= 1000") if value > 1000
      end

      if value = @filter
        raise Core::ValidationError.new("Filter length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("Filter length must be <= 256") if value.size > 256
      end
    end

    def_equals_and_hash(@workload_identity_provider_arn, @resource_scope, @marker, @max_items, @filter)
  end
end
