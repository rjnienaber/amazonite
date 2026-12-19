private alias Core = Amazonite::Core

module Amazonite::CloudWatchLogs
  # Use this processor to parse RDS for PostgreSQL vended logs, extract fields, and and convert them
  # into a JSON format. This processor always processes the entire log event message. For more
  # information about this processor including examples, see [
  # parsePostGres](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation-BuiltIn.html#CloudWatch-Logs-Transformation-parsePostGres).
  #
  # For more information about RDS for PostgreSQL log format, see [ RDS for PostgreSQL database log
  # filesTCP flag
  # sequence](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/USER_LogAccess.Concepts.PostgreSQL.html#USER_LogAccess.Concepts.PostgreSQL.Log_Format.log-line-prefix).
  #
  # If you use this processor, it must be the first processor in your transformer.
  class ParsePostgres
    include JSON::Serializable

    # Omit this parameter and the whole log message will be processed by this processor. No other
    # value than `@message` is allowed for `source`.
    @[JSON::Field(key: "source")]
    property source : String | Nil

    def initialize(
      @source : String | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @source
        raise Core::ValidationError.new("source length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("source length must be <= 128") if value.size > 128
      end
    end

    def_equals_and_hash(@source)
  end
end
