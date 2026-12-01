private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  class CreateWorkloadIdentityProviderRequest
    # The friendly name of the provider to create. The name must be unique within the collection the
    # provider is created in, and it becomes the resource name segment of the provider's ARN.
    property provider_name : String

    # A description of the provider. If you omit it, the provider carries no description and responses
    # omit the `Description` element.
    property description : String | Nil

    # The naming scheme of the identifiers minted under the provider.
    #
    # - `SPIFFE` – Renders the identifier in the form defined by SPIFFE (Secure Production Identity
    # Framework For Everyone), an open standard for workload identity, rooted at the provider's
    # `WorkloadIdentityDomain`.
    #
    # - `NONE` – Renders the path alone, with neither the `spiffe://` prefix nor the domain.
    property scheme : WorkloadIdentityProviderSchemeType

    # The domain that roots the identifiers minted under the provider. Use lowercase characters only.
    #
    # This parameter is required when `Scheme` is `SPIFFE`, because the domain is the naming root
    # rendered into every identifier. Do not include it when `Scheme` is `NONE`.
    property workload_identity_domain : String | Nil

    # The scope the provider is created at, which is fixed at creation. `ACCOUNT` creates the provider
    # in your account and `ORGANIZATION` creates it in your organization. If you do not include this
    # parameter, it defaults to `ACCOUNT`.
    property resource_scope : WorkloadIdentityProviderScopeType | Nil

    # A list of tags that you want to attach to the new provider. Each tag consists of a key name and
    # an associated value. Both members of a tag are required. Tag keys are case sensitive, and two
    # tag keys that differ only in case are rejected with `InvalidInputException`. For more
    # information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html) in the *IAM User
    # Guide*.
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum number of tags, then the
    # entire request fails and the resource is not created.
    property tags : Array(Tag) | Nil

    def initialize(
      @provider_name : String,
      @scheme : WorkloadIdentityProviderSchemeType,
      @description : String | Nil = nil,
      @workload_identity_domain : String | Nil = nil,
      @resource_scope : WorkloadIdentityProviderScopeType | Nil = nil,
      @tags : Array(Tag) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}ProviderName", @provider_name}

      if value = @description
        params << {"#{prefix}Description", value}
      end

      params << {"#{prefix}Scheme", @scheme.to_json_object_key}

      if value = @workload_identity_domain
        params << {"#{prefix}WorkloadIdentityDomain", value}
      end

      if value = @resource_scope
        params << {"#{prefix}ResourceScope", value.to_json_object_key}
      end

      (@tags || [] of Tag).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Tags.member.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        provider_name: Core::XMLValue.string(node.xpath_node("*[local-name()='ProviderName']")).not_nil!,
        description: Core::XMLValue.string(node.xpath_node("*[local-name()='Description']")),
        scheme: ((n = node.xpath_node("*[local-name()='Scheme']")) ? AI::WorkloadIdentityProviderSchemeType.from_json_object_key?(n.content) : nil).not_nil!,
        workload_identity_domain: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityDomain']")),
        resource_scope: (n = node.xpath_node("*[local-name()='ResourceScope']")) ? AI::WorkloadIdentityProviderScopeType.from_json_object_key?(n.content) : nil,
        tags: node.xpath_nodes("*[local-name()='Tags']/*[local-name()='member']").map { |n| Tag.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @provider_name
        raise Core::ValidationError.new("ProviderName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("ProviderName length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("ProviderName does not match the required pattern") unless value.matches?(Regex.new("^[A-Za-z0-9_.-]+$"))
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

      if value = @tags
        raise Core::ValidationError.new("Tags must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("Tags must have at most 50 item(s)") if value.size > 50
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@provider_name, @description, @scheme, @workload_identity_domain, @resource_scope, @tags)
  end
end
