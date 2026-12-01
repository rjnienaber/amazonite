private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [CreateWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityTemplate.html)
  # request.
  class CreateWorkloadIdentityTemplateResponse
    # The name of the template. In template definition mode, the service renders it from the
    # definition.
    property name : String

    # The template's immutable identifier, which is distinct from its ARN. IAM prefixes it with `AWTA`
    # for an account-scoped template and `AWTO` for an organization-scoped template. A template that
    # is deleted and recreated under the same name keeps the ARN but gets a new identifier.
    property template_id : String

    # The description of the template. Omitted when none was supplied.
    property description : String | Nil

    # The resolved scope, so you learn which scope applied even when you omitted the parameter.
    property resource_scope : WorkloadIdentityResourceScopeType

    # The template's own Amazon Resource Name (ARN). `Name` is its leaf. For more information about
    # ARNs, see [Amazon Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    #
    # For an `ORGANIZATION`-scoped template, the account segment of the ARN is the organization ID,
    # for example `arn:aws:iam::o-abc123def4:workload-identity-template/PaymentsFleet`.
    property arn : String

    # The Amazon Resource Name (ARN) of the provider the template was created under. In template
    # definition mode, the service renders it from the definition.
    property workload_identity_provider_arn : String

    # The namespace the pattern sits under. Omitted when none was supplied.
    property path_prefix : String | Nil

    # The pattern that workload identifiers are rendered from.
    property path_pattern : String

    # The attestation policy set by this call. Echoed when a policy was set by this call, and omitted
    # otherwise.
    property attestation_policy : String | Nil

    # The tags attached to the template. Omitted when no tags were supplied. For more information
    # about tagging, see [Tagging IAM
    # resources](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_tags.html) in the *IAM User
    # Guide*.
    property tags : Array(Tag) | Nil

    # The date and time, in ISO 8601 date-time format, when the template was created.
    property create_date : Time

    def initialize(
      @name : String,
      @template_id : String,
      @resource_scope : WorkloadIdentityResourceScopeType,
      @arn : String,
      @workload_identity_provider_arn : String,
      @path_pattern : String,
      @create_date : Time,
      @description : String | Nil = nil,
      @path_prefix : String | Nil = nil,
      @attestation_policy : String | Nil = nil,
      @tags : Array(Tag) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}Name", @name}

      params << {"#{prefix}TemplateId", @template_id}

      if value = @description
        params << {"#{prefix}Description", value}
      end

      params << {"#{prefix}ResourceScope", @resource_scope.to_json_object_key}

      params << {"#{prefix}Arn", @arn}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      if value = @path_prefix
        params << {"#{prefix}PathPrefix", value}
      end

      params << {"#{prefix}PathPattern", @path_pattern}

      if value = @attestation_policy
        params << {"#{prefix}AttestationPolicy", value}
      end

      (@tags || [] of Tag).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Tags.member.#{i}."))
      end

      params << {"#{prefix}CreateDate", Core::QueryValue.time(@create_date)}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        name: Core::XMLValue.string(node.xpath_node("*[local-name()='Name']")).not_nil!,
        template_id: Core::XMLValue.string(node.xpath_node("*[local-name()='TemplateId']")).not_nil!,
        description: Core::XMLValue.string(node.xpath_node("*[local-name()='Description']")),
        resource_scope: ((n = node.xpath_node("*[local-name()='ResourceScope']")) ? AI::WorkloadIdentityResourceScopeType.from_json_object_key?(n.content) : nil).not_nil!,
        arn: Core::XMLValue.string(node.xpath_node("*[local-name()='Arn']")).not_nil!,
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        path_prefix: Core::XMLValue.string(node.xpath_node("*[local-name()='PathPrefix']")),
        path_pattern: Core::XMLValue.string(node.xpath_node("*[local-name()='PathPattern']")).not_nil!,
        attestation_policy: Core::XMLValue.string(node.xpath_node("*[local-name()='AttestationPolicy']")),
        tags: node.xpath_nodes("*[local-name()='Tags']/*[local-name()='member']").map { |n| Tag.from_xml(n) },
        create_date: Core::XMLValue.time(node.xpath_node("*[local-name()='CreateDate']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @name
        raise Core::ValidationError.new("Name length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("Name length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("Name does not match the required pattern") unless value.matches?(Regex.new("^[A-Za-z0-9_-]+$"))
      end

      if value = @template_id
        raise Core::ValidationError.new("TemplateId length must be >= 16") if value.size < 16
        raise Core::ValidationError.new("TemplateId length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("TemplateId does not match the required pattern") unless value.matches?(Regex.new("^[\\w]+$"))
      end

      if value = @description
        raise Core::ValidationError.new("Description length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("Description length must be <= 1000") if value.size > 1000
        raise Core::ValidationError.new("Description does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -~¡-ÿ]*$"))
      end

      if value = @arn
        raise Core::ValidationError.new("Arn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("Arn length must be <= 2048") if value.size > 2048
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
    end

    def_equals_and_hash(@name, @template_id, @description, @resource_scope, @arn, @workload_identity_provider_arn, @path_prefix, @path_pattern, @attestation_policy, @tags, @create_date)
  end
end
