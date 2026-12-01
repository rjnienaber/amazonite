private alias Core = Amazonite::Core

module Amazonite::Sts
  # Contains the response to a successful IssueWorkloadIdentityContext request.
  class IssueWorkloadIdentityContextResponse
    # The context to pass to AssumeRole in `ProvidedContexts`. `ProviderArn` is the ARN of the
    # workload identity provider that issued the context. `ContextAssertion` is the signed and
    # encrypted context. It is present only if the request specified `TargetRoleArn`.
    #
    # Pass the context as the only entry in `ProvidedContexts`. Treat the context assertion like a
    # credential until it expires.
    property provided_context : ProvidedContext

    # The identifier of the workload, up to 256 characters. For a workload identity provider that uses
    # the SPIFFE naming scheme, this is the SPIFFE ID of the workload, for example
    # `spiffe://example.org/payments/checkout`. A role session from this context carries this value as
    # the identity of the workload.
    property subject : String

    # The Amazon Web Services service principal that can pass the context to `AssumeRole`. This is the
    # service principal of the caller. Present only if the request specified `TargetRoleArn`.
    property audience : String | Nil

    # The date and time, in UTC, after which `AssumeRole` no longer accepts the context. Present only
    # if the request specified `TargetRoleArn`.
    property expiration : Time | Nil

    # The latest date and time, in UTC, at which a role session from this context can end. Present
    # only if the request specified both `TargetRoleArn` and `SessionDurationSeconds`.
    property session_expiration : Time | Nil

    def initialize(
      @provided_context : ProvidedContext,
      @subject : String,
      @audience : String | Nil = nil,
      @expiration : Time | Nil = nil,
      @session_expiration : Time | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params.concat(@provided_context.to_query_params("#{prefix}ProvidedContext."))

      params << {"#{prefix}Subject", @subject}

      if value = @audience
        params << {"#{prefix}Audience", value}
      end

      if value = @expiration
        params << {"#{prefix}Expiration", Core::QueryValue.time(value)}
      end

      if value = @session_expiration
        params << {"#{prefix}SessionExpiration", Core::QueryValue.time(value)}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        provided_context: node.xpath_node("*[local-name()='ProvidedContext']").try { |n| ProvidedContext.from_xml(n) }.not_nil!,
        subject: Core::XMLValue.string(node.xpath_node("*[local-name()='Subject']")).not_nil!,
        audience: Core::XMLValue.string(node.xpath_node("*[local-name()='Audience']")),
        expiration: Core::XMLValue.time(node.xpath_node("*[local-name()='Expiration']")),
        session_expiration: Core::XMLValue.time(node.xpath_node("*[local-name()='SessionExpiration']")),
      )
    end

    def validate! : Nil
      if value = @provided_context
        value.validate!
      end

      if value = @audience
        raise Core::ValidationError.new("Audience length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("Audience length must be <= 255") if value.size > 255
      end
    end

    def_equals_and_hash(@provided_context, @subject, @audience, @expiration, @session_expiration)
  end
end
