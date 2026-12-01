private alias Core = Amazonite::Core

module Amazonite::Sts
  class IssueWorkloadIdentityContextRequest
    # The Amazon Resource Name (ARN) of the workload identity template that Amazon Web Services STS
    # uses to build the identity of the workload from the attested values. The ARN of a template that
    # an organization owns contains the organization ID in place of the account ID.
    #
    # If you don't specify a template, the request fails with a validation error.
    property workload_identity_template_arn : String | Nil

    # The facts that the calling service attests about the workload, as a JSON object. The keys and
    # value types that the document can contain are set for each calling service. The document must be
    # a single JSON object of up to 2,048 characters, with at least one key. Each value is a non-empty
    # string of printable characters.
    #
    # Amazon Web Services STS records the attestation document in the CloudTrail event for the
    # request, so don't put secrets in it. If the document isn't valid, the request fails with
    # `InvalidAttestationDocumentException`.
    property attestation_document : String

    # The Amazon Resource Name (ARN) of the role that the calling service assumes with the context.
    # The role must be in the account that owns the template. For a template that an organization
    # owns, the role must be in the source account. If the role doesn't exist or is in another
    # account, the request fails with `AccessDenied`.
    #
    # If you don't specify a role, the response contains only the `Subject` and the `ProviderArn`,
    # with no context assertion to pass to `AssumeRole`.
    property target_role_arn : String | Nil

    # The time, in seconds, during which the calling service can pass the context to `AssumeRole`. The
    # value can range from 60 seconds (1 minute) to 300 seconds (5 minutes). If you don't specify a
    # value, the value is 60 seconds.
    property duration_seconds : Int32 | Nil

    # The longest time, in seconds, that a role session from this context can last, counted from when
    # Amazon Web Services STS issues the context. The value can range from 900 seconds (15 minutes) to
    # 43,200 seconds (12 hours). The role session that `AssumeRole` returns ends at the earlier of
    # this time and the session duration that the `AssumeRole` request sets.
    #
    # If you don't specify a value, the context doesn't limit the session duration.
    property session_duration_seconds : Int32 | Nil

    def initialize(
      @attestation_document : String,
      @workload_identity_template_arn : String | Nil = nil,
      @target_role_arn : String | Nil = nil,
      @duration_seconds : Int32 | Nil = nil,
      @session_duration_seconds : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @workload_identity_template_arn
        params << {"#{prefix}WorkloadIdentityTemplateArn", value}
      end

      params << {"#{prefix}AttestationDocument", @attestation_document}

      if value = @target_role_arn
        params << {"#{prefix}TargetRoleArn", value}
      end

      if value = @duration_seconds
        params << {"#{prefix}DurationSeconds", value.to_s}
      end

      if value = @session_duration_seconds
        params << {"#{prefix}SessionDurationSeconds", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        workload_identity_template_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='WorkloadIdentityTemplateArn']")),
        attestation_document: Core::XMLValue.string(node.xpath_node("*[local-name()='AttestationDocument']")).not_nil!,
        target_role_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='TargetRoleArn']")),
        duration_seconds: Core::XMLValue.i32(node.xpath_node("*[local-name()='DurationSeconds']")),
        session_duration_seconds: Core::XMLValue.i32(node.xpath_node("*[local-name()='SessionDurationSeconds']")),
      )
    end

    def validate! : Nil
      if value = @workload_identity_template_arn
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("WorkloadIdentityTemplateArn does not match the required pattern") unless value.matches?(Regex.new("^arn:[^:]+:iam::(\\d{12}|o-[a-z0-9]{10,32}):workload-identity-template/[\\w+=,.@/-]+$"))
      end

      if value = @attestation_document
        raise Core::ValidationError.new("AttestationDocument length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("AttestationDocument length must be <= 2048") if value.size > 2048
      end

      if value = @target_role_arn
        raise Core::ValidationError.new("TargetRoleArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("TargetRoleArn length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("TargetRoleArn does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -~\u0085\u00A0-퟿\uE000-�က0-ჿFF]+$"))
      end

      if value = @duration_seconds
        raise Core::ValidationError.new("DurationSeconds value must be >= 60") if value < 60
        raise Core::ValidationError.new("DurationSeconds value must be <= 300") if value > 300
      end

      if value = @session_duration_seconds
        raise Core::ValidationError.new("SessionDurationSeconds value must be >= 900") if value < 900
        raise Core::ValidationError.new("SessionDurationSeconds value must be <= 43200") if value > 43200
      end
    end

    def_equals_and_hash(@workload_identity_template_arn, @attestation_document, @target_role_arn, @duration_seconds, @session_duration_seconds)
  end
end
