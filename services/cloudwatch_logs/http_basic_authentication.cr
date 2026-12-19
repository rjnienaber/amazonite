private alias Core = Amazonite::Core

module Amazonite::CloudWatchLogs
  # Sends `Authorization: Basic` followed by the Base64 encoding of `username:secret-value`.
  class HttpBasicAuthentication
    include JSON::Serializable

    # The user name for HTTP basic authentication. The user name can't contain a colon (`:`).
    @[JSON::Field(key: "username")]
    property username : String

    # The ARN of the Secrets Manager secret whose value is the password.
    @[JSON::Field(key: "secretArn")]
    property secret_arn : String

    def initialize(
      @username : String,
      @secret_arn : String,
    )
    end

    def validate! : Nil
      if value = @username
        raise Core::ValidationError.new("username length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("username length must be <= 256") if value.size > 256
        raise Core::ValidationError.new("username does not match the required pattern") unless value.matches?(Regex.new("^[^:\\x00-\\x1F\\x7F\\x80-\\x9F\u2028\u2029]+$"))
      end

      if value = @secret_arn
        raise Core::ValidationError.new("secretArn length must be >= 20") if value.size < 20
        raise Core::ValidationError.new("secretArn length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("secretArn does not match the required pattern") unless value.matches?(Regex.new("^arn:aws[a-z\\-]*:secretsmanager:[a-z0-9\\-]+:[0-9]{12}:secret:.+$"))
      end
    end

    def_equals_and_hash(@username, @secret_arn)
  end
end
