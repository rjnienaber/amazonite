private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the response to a successful
  # [GetWorkloadIdentityProviderResourcePolicy](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProviderResourcePolicy.html)
  # request.
  class GetWorkloadIdentityProviderResourcePolicyResponse
    # The provider's Amazon Resource Name (ARN). Note that this element is named `Arn`, not
    # `WorkloadIdentityProviderArn` as on the request.
    property arn : String

    # The resource policy attached to the provider, returned exactly as stored.
    property policy_document : String

    def initialize(
      @arn : String,
      @policy_document : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}Arn", @arn}

      params << {"#{prefix}PolicyDocument", @policy_document}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        arn: Core::XMLValue.string(node.xpath_node("*[local-name()='Arn']")).not_nil!,
        policy_document: Core::XMLValue.string(node.xpath_node("*[local-name()='PolicyDocument']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @arn
        raise Core::ValidationError.new("Arn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("Arn length must be <= 2048") if value.size > 2048
      end

      if value = @policy_document
        raise Core::ValidationError.new("PolicyDocument length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("PolicyDocument length must be <= 131072") if value.size > 131072
        raise Core::ValidationError.new("PolicyDocument does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -ÿ]+$"))
      end
    end

    def_equals_and_hash(@arn, @policy_document)
  end
end
