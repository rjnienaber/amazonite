private alias Core = Amazonite::Core

module Amazonite::CloudWatchLogs
  # The credential that CloudWatch Logs sends to an OTLP endpoint. Specify exactly one of `apiKey`,
  # `bearerToken`, and `httpBasic`.
  #
  # Each method references a secret in Secrets Manager in the same account and Region as the
  # subscription filter. The entire secret string is sent as the credential, so store it as plain
  # text, not as a JSON key-value pair.
  #
  # You must have `secretsmanager:GetSecretValue` permission on the secret and `kms:Decrypt`
  # permission on its key. The secret's resource policy must allow the `logs.amazonaws.com` service
  # principal to call `secretsmanager:GetSecretValue`. The key policy of the customer managed KMS
  # key that encrypts the secret must allow the same principal to call `kms:Decrypt`. You can't use
  # the Amazon Web Services managed key `aws/secretsmanager`. When you update the secret value,
  # CloudWatch Logs uses the new value without any change to the subscription filter.
  class HttpAuthentication
    include JSON::Serializable

    # Sends the secret value in a header that you name.
    @[JSON::Field(key: "apiKey")]
    property api_key : ApiKeyAuthentication | Nil

    # Sends the secret value as a bearer token in the `Authorization` header.
    @[JSON::Field(key: "bearerToken")]
    property bearer_token : BearerTokenAuthentication | Nil

    # Sends HTTP Basic authentication, with a user name that you specify and the secret value as the
    # password.
    @[JSON::Field(key: "httpBasic")]
    property http_basic : HttpBasicAuthentication | Nil

    def initialize(
      @api_key : ApiKeyAuthentication | Nil = nil,
      @bearer_token : BearerTokenAuthentication | Nil = nil,
      @http_basic : HttpBasicAuthentication | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @api_key
        value.validate!
      end

      if value = @bearer_token
        value.validate!
      end

      if value = @http_basic
        value.validate!
      end
    end

    def_equals_and_hash(@api_key, @bearer_token, @http_basic)
  end
end
