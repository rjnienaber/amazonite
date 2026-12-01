private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  class CreateWorkloadIdentityTemplateRequest
    # The name of the template. It is the leaf of the template's own resource ARN and it does not
    # appear in any rendered identifier.
    #
    # Required in direct authoring mode, and forbidden in template definition mode.
    property name : String | Nil

    # A description of the template. If you omit it, the template carries no description and responses
    # omit the `Description` element.
    #
    # Forbidden in template definition mode.
    property description : String | Nil

    # The scope the template is created at. An `ORGANIZATION`-scoped template belongs to your
    # organization. If you do not include this parameter, it defaults to `ACCOUNT`.
    #
    # An `ORGANIZATION`-scoped template must reference an organization-scoped provider. An
    # `ACCOUNT`-scoped template can reference an account-scoped provider in your account or an
    # organization-scoped provider in your organization.
    #
    # Forbidden in template definition mode.
    property resource_scope : WorkloadIdentityResourceScopeType | Nil

    # The Amazon Resource Name (ARN) of the workload identity provider to create the template under.
    #
    # Required in direct authoring mode, and forbidden in template definition mode, where the service
    # renders it from the definition.
    property workload_identity_provider_arn : String | Nil

    # The namespace between the provider's naming root and the rendered pattern. Segments only, with
    # no leading slash, no trailing slash and no empty segment.
    #
    # Forbidden in template definition mode.
    property path_prefix : String | Nil

    # The pattern that workload identifiers are rendered from. For the pattern grammar, and for the
    # checks the regular expression cannot express, see
    # [WorkloadIdentityTemplatePathPatternType](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityTemplatePathPatternType.html).
    #
    # Required in direct authoring mode, and forbidden in template definition mode, where the service
    # renders it from the definition.
    property path_pattern : String | Nil

    # The attestation policy that decides which workloads can be attested through the template. A
    # policy supplied here is equivalent to one supplied later by
    # [PutWorkloadIdentityTemplateAttestationPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_PutWorkloadIdentityTemplateAttestationPolicy.html).
    #
    # Forbidden in template definition mode, where the service renders the policy from the definition.
    property attestation_policy : String | Nil

    # A list of tags that you want to attach to the new template. Each tag consists of a key name and
    # an associated value. Tag keys are case sensitive, and two tag keys that differ only in case are
    # rejected with `InvalidInputException`. For more information about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html) in the *IAM User
    # Guide*.
    #
    # `Tags` is accepted in both modes. A template definition never carries tags of its own.
    #
    # If any one of the tags is invalid or if you exceed the allowed maximum number of tags, then the
    # entire request fails and the resource is not created.
    property tags : Array(Tag) | Nil

    # The service-owned definition to render the template from, carrying only the values that
    # definition leaves open. For the values a definition leaves open and the name of each, see
    # [WorkloadIdentityTemplateDefinitionType](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityTemplateDefinitionType.html).
    #
    # Supplying this parameter selects template definition mode. It is forbidden in direct authoring
    # mode.
    property template_definition : WorkloadIdentityTemplateDefinitionType | Nil

    def initialize(
      @name : String | Nil = nil,
      @description : String | Nil = nil,
      @resource_scope : WorkloadIdentityResourceScopeType | Nil = nil,
      @workload_identity_provider_arn : String | Nil = nil,
      @path_prefix : String | Nil = nil,
      @path_pattern : String | Nil = nil,
      @attestation_policy : String | Nil = nil,
      @tags : Array(Tag) | Nil = nil,
      @template_definition : WorkloadIdentityTemplateDefinitionType | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @name
        params << {"#{prefix}Name", value}
      end

      if value = @description
        params << {"#{prefix}Description", value}
      end

      if value = @resource_scope
        params << {"#{prefix}ResourceScope", value.to_json_object_key}
      end

      if value = @workload_identity_provider_arn
        params << {"#{prefix}WorkloadIdentityProviderArn", value}
      end

      if value = @path_prefix
        params << {"#{prefix}PathPrefix", value}
      end

      if value = @path_pattern
        params << {"#{prefix}PathPattern", value}
      end

      if value = @attestation_policy
        params << {"#{prefix}AttestationPolicy", value}
      end

      (@tags || [] of Tag).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Tags.member.#{i}."))
      end

      if value = @template_definition
        params.concat(value.to_query_params("#{prefix}TemplateDefinition."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        name: Core::XMLValue.string(node.xpath_node("*[local-name()='Name']")),
        description: Core::XMLValue.string(node.xpath_node("*[local-name()='Description']")),
        resource_scope: (n = node.xpath_node("*[local-name()='ResourceScope']")) ? AI::WorkloadIdentityResourceScopeType.from_json_object_key?(n.content) : nil,
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")),
        path_prefix: Core::XMLValue.string(node.xpath_node("*[local-name()='PathPrefix']")),
        path_pattern: Core::XMLValue.string(node.xpath_node("*[local-name()='PathPattern']")),
        attestation_policy: Core::XMLValue.string(node.xpath_node("*[local-name()='AttestationPolicy']")),
        tags: node.xpath_nodes("*[local-name()='Tags']/*[local-name()='member']").map { |n| Tag.from_xml(n) },
        template_definition: node.xpath_node("*[local-name()='TemplateDefinition']").try { |n| WorkloadIdentityTemplateDefinitionType.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @name
        raise Core::ValidationError.new("Name length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("Name length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("Name does not match the required pattern") unless value.matches?(Regex.new("^[A-Za-z0-9_-]+$"))
      end

      if value = @description
        raise Core::ValidationError.new("Description length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("Description length must be <= 1000") if value.size > 1000
        raise Core::ValidationError.new("Description does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -~¡-ÿ]*$"))
      end

      if value = @workload_identity_provider_arn
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be <= 2048") if value.size > 2048
      end

      if value = @path_prefix
        raise Core::ValidationError.new("PathPrefix length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("PathPrefix length must be <= 64") if value.size > 64
        raise Core::ValidationError.new("PathPrefix does not match the required pattern") unless value.matches?(Regex.new("^(?!\\.{1,2}(?:/|$))[A-Za-z0-9._-]+(?:/(?!\\.{1,2}(?:/|$))[A-Za-z0-9._-]+)*$"))
      end

      if value = @path_pattern
        raise Core::ValidationError.new("PathPattern length must be >= 3") if value.size < 3
        raise Core::ValidationError.new("PathPattern length must be <= 16384") if value.size > 16384
        raise Core::ValidationError.new("PathPattern does not match the required pattern") unless value.matches?(Regex.new("^(?=.*\\{)(?:\\{[A-Za-z0-9:/._-]+\\}|(?!\\.{1,2}(?:/|$))[A-Za-z0-9._-]+)(?:/(?:\\{[A-Za-z0-9:/._-]+\\}|(?!\\.{1,2}(?:/|$))[A-Za-z0-9._-]+))*$"))
      end

      if value = @attestation_policy
        raise Core::ValidationError.new("AttestationPolicy length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("AttestationPolicy length must be <= 131072") if value.size > 131072
        raise Core::ValidationError.new("AttestationPolicy does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -ÿ]+$"))
      end

      if value = @tags
        raise Core::ValidationError.new("Tags must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("Tags must have at most 50 item(s)") if value.size > 50
        value.each(&.validate!)
      end

      if value = @template_definition
        value.validate!
      end
    end

    def_equals_and_hash(@name, @description, @resource_scope, @workload_identity_provider_arn, @path_prefix, @path_pattern, @attestation_policy, @tags, @template_definition)
  end
end
