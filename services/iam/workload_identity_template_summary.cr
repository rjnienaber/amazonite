private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains information about one workload identity template, as the template appears on a
  # [ListWorkloadIdentityTemplates](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityTemplates.html)
  # page.
  #
  # The summary does not carry the attestation policy or the tags. Both are read through their own
  # operations,
  # [GetWorkloadIdentityTemplateAttestationPolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityTemplateAttestationPolicy.html)
  # and
  # [ListWorkloadIdentityTemplateTags](https://docs.aws.amazon.com/IAM/latest/APIReference/API_ListWorkloadIdentityTemplateTags.html).
  class WorkloadIdentityTemplateSummary
    # The name of the template, and the leaf of its own resource ARN.
    property name : String

    # The template's own Amazon Resource Name (ARN). For more information about ARNs, see [Amazon
    # Resource Names
    # (ARNs)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html) in the
    # *Amazon Web Services General Reference*.
    property arn : String

    # The Amazon Resource Name (ARN) of the provider the template was created under.
    property workload_identity_provider_arn : String

    # The scope the template is stored at.
    property resource_scope : WorkloadIdentityResourceScopeType

    # The description of the template.
    property description : String | Nil

    # The namespace the pattern sits under.
    property path_prefix : String | Nil

    # The pattern that workload identifiers are rendered from.
    property path_pattern : String

    # The date and time, in ISO 8601 date-time format, when the template was created.
    property create_date : Time

    def initialize(
      @name : String,
      @arn : String,
      @workload_identity_provider_arn : String,
      @resource_scope : WorkloadIdentityResourceScopeType,
      @path_pattern : String,
      @create_date : Time,
      @description : String | Nil = nil,
      @path_prefix : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}Name", @name}

      params << {"#{prefix}Arn", @arn}

      params << {"#{prefix}WorkloadIdentityProviderArn", @workload_identity_provider_arn}

      params << {"#{prefix}ResourceScope", @resource_scope.to_json_object_key}

      if value = @description
        params << {"#{prefix}Description", value}
      end

      if value = @path_prefix
        params << {"#{prefix}PathPrefix", value}
      end

      params << {"#{prefix}PathPattern", @path_pattern}

      params << {"#{prefix}CreateDate", Core::QueryValue.time(@create_date)}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        name: Core::XMLValue.string(node.xpath_node("*[local-name()='Name']")).not_nil!,
        arn: Core::XMLValue.string(node.xpath_node("*[local-name()='Arn']")).not_nil!,
        workload_identity_provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityProviderArn']")).not_nil!,
        resource_scope: ((n = node.xpath_node("*[local-name()='ResourceScope']")) ? AI::WorkloadIdentityResourceScopeType.from_json_object_key?(n.content) : nil).not_nil!,
        description: Core::XMLValue.string(node.xpath_node("*[local-name()='Description']")),
        path_prefix: Core::XMLValue.string(node.xpath_node("*[local-name()='PathPrefix']")),
        path_pattern: Core::XMLValue.string(node.xpath_node("*[local-name()='PathPattern']")).not_nil!,
        create_date: Core::XMLValue.time(node.xpath_node("*[local-name()='CreateDate']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @name
        raise Core::ValidationError.new("Name length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("Name length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("Name does not match the required pattern") unless value.matches?(Regex.new("^[A-Za-z0-9_-]+$"))
      end

      if value = @arn
        raise Core::ValidationError.new("Arn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("Arn length must be <= 2048") if value.size > 2048
      end

      if value = @workload_identity_provider_arn
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityProviderArn length must be <= 2048") if value.size > 2048
      end

      if value = @description
        raise Core::ValidationError.new("Description length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("Description length must be <= 1000") if value.size > 1000
        raise Core::ValidationError.new("Description does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -~¡-ÿ]*$"))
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
    end

    def_equals_and_hash(@name, @arn, @workload_identity_provider_arn, @resource_scope, @description, @path_prefix, @path_pattern, @create_date)
  end
end
