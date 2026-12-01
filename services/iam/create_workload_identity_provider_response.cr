private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [CreateWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityProvider.html)
  # request.
  class CreateWorkloadIdentityProviderResponse
    # The Amazon Resource Name (ARN) specifying the provider, for example
    # `arn:aws:iam::111122223333:workload-identity-provider/PaymentsProd`. For more information about
    # ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    property arn : String

    # The resolved scope of the provider, so `ACCOUNT` is reported when the request omitted it.
    property resource_scope : WorkloadIdentityProviderScopeType

    # The friendly name of the provider, as supplied on the request.
    property provider_name : String

    # The unique identifier of the provider, which does not change for the life of the provider. IAM
    # prefixes it with `AWPA` for an account-scoped provider and `AWPO` for an organization-scoped
    # provider.
    property provider_id : String

    # The description of the provider. Present only when the provider carries one.
    property description : String | Nil

    # The naming scheme of the provider. `SPIFFE` roots every identifier at the provider's domain, and
    # `NONE` renders the path alone.
    property scheme : WorkloadIdentityProviderSchemeType

    # The domain that roots the identifiers minted under the provider. Present only when a domain is
    # claimed.
    property workload_identity_domain : String | Nil

    # The provider's outbound signing material. On a create this carries the JWT signers only, one for
    # each supported signing algorithm, plus the publishing endpoints. The `X509` list is empty,
    # because you attach a certificate authority after the provider exists. Present only when the
    # provider holds signing material.
    property outbound_signers : WorkloadIdentityOutboundSigners | Nil

    # The tags attached to the provider. Present only when the provider carries tags. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html) in the *IAM User
    # Guide*.
    property tags : Array(Tag) | Nil

    # The date and time, in ISO 8601 date-time format, when the provider was created.
    property create_date : Time

    def initialize(
      @arn : String,
      @resource_scope : WorkloadIdentityProviderScopeType,
      @provider_name : String,
      @provider_id : String,
      @scheme : WorkloadIdentityProviderSchemeType,
      @create_date : Time,
      @description : String | Nil = nil,
      @workload_identity_domain : String | Nil = nil,
      @outbound_signers : WorkloadIdentityOutboundSigners | Nil = nil,
      @tags : Array(Tag) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}Arn", @arn}

      params << {"#{prefix}ResourceScope", @resource_scope.to_json_object_key}

      params << {"#{prefix}ProviderName", @provider_name}

      params << {"#{prefix}ProviderId", @provider_id}

      if value = @description
        params << {"#{prefix}Description", value}
      end

      params << {"#{prefix}Scheme", @scheme.to_json_object_key}

      if value = @workload_identity_domain
        params << {"#{prefix}WorkloadIdentityDomain", value}
      end

      if value = @outbound_signers
        params.concat(value.to_query_params("#{prefix}OutboundSigners."))
      end

      (@tags || [] of Tag).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Tags.member.#{i}."))
      end

      params << {"#{prefix}CreateDate", Core::QueryValue.time(@create_date)}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        arn: Core::XMLValue.string(node.xpath_node("*[local-name()='Arn']")).not_nil!,
        resource_scope: ((n = node.xpath_node("*[local-name()='ResourceScope']")) ? AI::WorkloadIdentityProviderScopeType.from_json_object_key?(n.content) : nil).not_nil!,
        provider_name: Core::XMLValue.string(node.xpath_node("*[local-name()='ProviderName']")).not_nil!,
        provider_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ProviderId']")).not_nil!,
        description: Core::XMLValue.string(node.xpath_node("*[local-name()='Description']")),
        scheme: ((n = node.xpath_node("*[local-name()='Scheme']")) ? AI::WorkloadIdentityProviderSchemeType.from_json_object_key?(n.content) : nil).not_nil!,
        workload_identity_domain: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityDomain']")),
        outbound_signers: node.xpath_node("*[local-name()='OutboundSigners']").try { |n| WorkloadIdentityOutboundSigners.from_xml(n) },
        tags: node.xpath_nodes("*[local-name()='Tags']/*[local-name()='member']").map { |n| Tag.from_xml(n) },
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

      if value = @outbound_signers
        value.validate!
      end

      if value = @tags
        raise Core::ValidationError.new("Tags must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("Tags must have at most 50 item(s)") if value.size > 50
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@arn, @resource_scope, @provider_name, @provider_id, @description, @scheme, @workload_identity_domain, @outbound_signers, @tags, @create_date)
  end
end
