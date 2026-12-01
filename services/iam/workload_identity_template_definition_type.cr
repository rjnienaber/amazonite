private alias Core = Amazonite::Core

module Amazonite::Iam
  # Names a service-owned template definition and carries only the values that definition leaves
  # open.
  #
  # This data type is used as a request parameter in the
  # [CreateWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityTemplate.html)
  # operation, where supplying it selects the template definition mode. In that mode the service
  # renders `PathPattern` and `AttestationPolicy` from the definition, so you author neither.
  #
  # There is no `Tags` member here. Tags are the request's top-level `Tags` parameter in both modes,
  # as on every other create operation, so a definition carries only the values it leaves open and
  # `ReplacementValues` is never a channel for tags.
  class WorkloadIdentityTemplateDefinitionType
    # The Amazon Resource Name (ARN) of the service-owned template definition to render from.
    property template_definition_arn : String

    # The values the definition leaves open, keyed by the name the definition gives each one.
    property replacement_values : Hash(String, WorkloadIdentityReplacementValueEntry) | Nil

    def initialize(
      @template_definition_arn : String,
      @replacement_values : Hash(String, WorkloadIdentityReplacementValueEntry) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}TemplateDefinitionArn", @template_definition_arn}

      (@replacement_values || {} of String => WorkloadIdentityReplacementValueEntry).each_with_index(1) do |(key, value), i|
        params << {"#{prefix}ReplacementValues.entry.#{i}.key", key}
        params.concat(value.to_query_params("#{prefix}ReplacementValues.entry.#{i}.value."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        template_definition_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='TemplateDefinitionArn']")).not_nil!,
        replacement_values: node.xpath_nodes("*[local-name()='ReplacementValues']/*[local-name()='entry']").each_with_object({} of String => WorkloadIdentityReplacementValueEntry) { |entry, hash| hash[entry.xpath_node("*[local-name()='key']").not_nil!.content] = WorkloadIdentityReplacementValueEntry.from_xml(entry.xpath_node("*[local-name()='value']").not_nil!) },
      )
    end

    def validate! : Nil
      if value = @template_definition_arn
        raise Core::ValidationError.new("TemplateDefinitionArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("TemplateDefinitionArn length must be <= 2048") if value.size > 2048
      end

      if value = @replacement_values
        raise Core::ValidationError.new("ReplacementValues must have at least 0 entry(s)") if value.size < 0
        raise Core::ValidationError.new("ReplacementValues must have at most 30 entry(s)") if value.size > 30
        value.each_value(&.validate!)
      end
    end

    def_equals_and_hash(@template_definition_arn, @replacement_values)
  end
end
