private alias Core = Amazonite::Core

module Amazonite::CloudWatchLogs
  # Sends `Authorization: Bearer secret-value`.
  class BearerTokenAuthentication
    include JSON::Serializable

    # The ARN of the Secrets Manager secret whose value is the bearer token.
    @[JSON::Field(key: "secretArn")]
    property secret_arn : String

    def initialize(
      @secret_arn : String,
    )
    end

    def validate! : Nil
      if value = @secret_arn
        raise Core::ValidationError.new("secretArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("secretArn length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("secretArn does not match the required pattern") unless value.matches?(Regex.new("^arn:aws[a-z\\-]*:secretsmanager:[a-z0-9\\-]+:[0-9]{12}:secret:.+$"))
      end
    end

    def_equals_and_hash(@secret_arn)
  end
end
