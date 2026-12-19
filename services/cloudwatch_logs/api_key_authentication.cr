private alias Core = Amazonite::Core

module Amazonite::CloudWatchLogs
  # Sends the secret value in the header named by `headerName`, for example `x-api-key:
  # secret-value`.
  class ApiKeyAuthentication
    include JSON::Serializable

    # The name of the HTTP header that carries the API key. The name can't start with `x-amz-` or
    # `proxy-`.
    @[JSON::Field(key: "headerName")]
    property header_name : String

    # The ARN of the Secrets Manager secret whose value is the API key, exactly as the endpoint
    # expects it.
    @[JSON::Field(key: "secretArn")]
    property secret_arn : String

    def initialize(
      @header_name : String,
      @secret_arn : String,
    )
    end

    def validate! : Nil
      if value = @header_name
        raise Core::ValidationError.new("headerName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("headerName length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("headerName does not match the required pattern") unless value.matches?(Regex.new("^[!#$%&'*+.^_`|~0-9A-Za-z\\-]+$"))
      end

      if value = @secret_arn
        raise Core::ValidationError.new("secretArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("secretArn length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("secretArn does not match the required pattern") unless value.matches?(Regex.new("^arn:aws[a-z\\-]*:secretsmanager:[a-z0-9\\-]+:[0-9]{12}:secret:.+$"))
      end
    end

    def_equals_and_hash(@header_name, @secret_arn)
  end
end
