private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains information about one workload identity provider. This data type is used as a response
  # element in the
  # [ListWorkloadIdentityProviders](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityProviders.html)
  # operation.
  #
  # The entry is trimmed for enumeration, so a principal that is granted the list operation does not
  # thereby read every provider's full configuration. To read a provider whole, call
  # [GetWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProvider.html).
  class WorkloadIdentityProviderListEntry
    # The Amazon Resource Name (ARN) specifying the provider. For more information about ARNs, see
    # [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    property arn : String

    # The friendly name that identifies the provider.
    property provider_name : String

    # The unique identifier of the provider, which does not change for the life of the provider. IAM
    # prefixes it with `AWPA` for an account-scoped provider and `AWPO` for an organization-scoped
    # provider.
    property provider_id : String

    # The scope the provider was created at.
    property resource_scope : WorkloadIdentityProviderScopeType

    # The naming scheme of the identifiers minted under the provider. `SPIFFE` roots every identifier
    # at the provider's domain, and `NONE` renders the path alone.
    property scheme : WorkloadIdentityProviderSchemeType

    # The description of the provider. Present only when the provider carries one.
    property description : String | Nil

    # The rendered naming root of the provider. Present only when a domain is claimed.
    property workload_identity_domain : String | Nil

    # The date and time, in ISO 8601 date-time format, when the provider was created.
    property create_date : Time

    def initialize(
      @arn : String,
      @provider_name : String,
      @provider_id : String,
      @resource_scope : WorkloadIdentityProviderScopeType,
      @scheme : WorkloadIdentityProviderSchemeType,
      @create_date : Time,
      @description : String | Nil = nil,
      @workload_identity_domain : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}Arn", @arn}

      params << {"#{prefix}ProviderName", @provider_name}

      params << {"#{prefix}ProviderId", @provider_id}

      params << {"#{prefix}ResourceScope", @resource_scope.to_json_object_key}

      params << {"#{prefix}Scheme", @scheme.to_json_object_key}

      if value = @description
        params << {"#{prefix}Description", value}
      end

      if value = @workload_identity_domain
        params << {"#{prefix}WorkloadIdentityDomain", value}
      end

      params << {"#{prefix}CreateDate", Core::QueryValue.time(@create_date)}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        arn: Core::XMLValue.string(node.xpath_node("*[local-name()='Arn']")).not_nil!,
        provider_name: Core::XMLValue.string(node.xpath_node("*[local-name()='ProviderName']")).not_nil!,
        provider_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ProviderId']")).not_nil!,
        resource_scope: ((n = node.xpath_node("*[local-name()='ResourceScope']")) ? AI::WorkloadIdentityProviderScopeType.from_json_object_key?(n.content) : nil).not_nil!,
        scheme: ((n = node.xpath_node("*[local-name()='Scheme']")) ? AI::WorkloadIdentityProviderSchemeType.from_json_object_key?(n.content) : nil).not_nil!,
        description: Core::XMLValue.string(node.xpath_node("*[local-name()='Description']")),
        workload_identity_domain: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityDomain']")),
        create_date: Core::XMLValue.time(node.xpath_node("*[local-name()='CreateDate']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @arn
        raise Core::ValidationError.new("Arn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("Arn length must be <= 2048") if value.size > 2048
      end

      if value = @provider_name
        raise Core::ValidationError.new("ProviderName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("ProviderName length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("ProviderName does not match the required pattern") unless value.matches?(Regex.new("^[A-Za-z0-9_.-]+$"))
      end

      if value = @provider_id
        raise Core::ValidationError.new("ProviderId length must be >= 16") if value.size < 16
        raise Core::ValidationError.new("ProviderId length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("ProviderId does not match the required pattern") unless value.matches?(Regex.new("^[\\w]+$"))
      end

      if value = @description
        raise Core::ValidationError.new("Description length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("Description length must be <= 255") if value.size > 255
        raise Core::ValidationError.new("Description does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -~¡-ÿ]*$"))
      end

      if value = @workload_identity_domain
        raise Core::ValidationError.new("WorkloadIdentityDomain length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("WorkloadIdentityDomain length must be <= 64") if value.size > 64
        raise Core::ValidationError.new("WorkloadIdentityDomain does not match the required pattern") unless value.matches?(Regex.new("^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?(?:\\.[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?){0,31}$"))
      end
    end

    def_equals_and_hash(@arn, @provider_name, @provider_id, @resource_scope, @scheme, @description, @workload_identity_domain, @create_date)
  end
end
