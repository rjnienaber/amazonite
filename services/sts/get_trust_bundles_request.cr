private alias Core = Amazonite::Core

module Amazonite::Sts
  class GetTrustBundlesRequest
    # The Amazon Resource Name (ARN) of the workload identity provider. The ARN of a provider that an
    # account owns contains the account ID, and the ARN of a provider that an organization owns
    # contains the organization ID in place of the account ID. For example:
    #
    # - `arn:aws:iam::444455556666:workload-identity-provider/provider-id`
    #
    # - `arn:aws:iam::o-a1b2c3d4e5:workload-identity-provider/provider-id`
    #
    # If the value isn't a valid workload identity provider ARN, the request fails with a validation
    # error.
    property provider_arn : String

    def initialize(
      @provider_arn : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}ProviderArn", @provider_arn}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        provider_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='ProviderArn']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @provider_arn
        raise Core::ValidationError.new("ProviderArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("ProviderArn length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("ProviderArn does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -~\u0085\u00A0-퟿\uE000-�က0-ჿFF]+$"))
      end
    end

    def_equals_and_hash(@provider_arn)
  end
end
