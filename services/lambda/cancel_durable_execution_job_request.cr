private alias Core = Amazonite::Core

module Amazonite::Lambda
  class CancelDurableExecutionJobRequest
    include JSON::Serializable

    # The name or ARN of the Lambda durable function. You can specify the function in one of the
    # following formats:
    #
    # - Function name, such as `my-function` or `my-function:1` with a version.
    #
    # - Function ARN, such as `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    #
    # - Partial ARN, such as `123456789012:function:my-function`.
    #
    # You can append a version number or `$LATEST` to any of the formats. For a function that uses
    # Lambda Managed Instances, you can also append `$LATEST.PUBLISHED`. You can't specify an alias.
    # The length constraint applies only to the full ARN. If you specify only the function name, it is
    # limited to 64 characters in length.
    #
    # You don't need to specify a version. If you do, and the job wasn't started for that version or
    # covers all versions, this operation returns a `ResourceNotFoundException`.
    @[JSON::Field(key: "FunctionName", ignore: true)]
    property function_name : String = ""

    # The ID of the job. `StopDurableExecutionsByFunction` returns this ID when it starts the job.
    @[JSON::Field(key: "JobId", ignore: true)]
    property job_id : String = ""

    def initialize(
      @function_name : String,
      @job_id : String,
    )
    end

    def validate! : Nil
      if value = @function_name
        raise Core::ValidationError.new("FunctionName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("FunctionName length must be <= 256") if value.size > 256
        raise Core::ValidationError.new("FunctionName does not match the required pattern") unless value.matches?(Regex.new("^(arn:(aws[a-zA-Z-]*)?:lambda:)?((eusc-)?[a-z]{2}((-gov)|(-iso([a-z]?)))?-[a-z]+-\\d{1}:)?(\\d{12}:)?(function:)?([a-zA-Z0-9-_\\.]+)(:(\\$LATEST(\\.PUBLISHED)?|[a-zA-Z0-9-_]+))?$"))
      end

      if value = @job_id
        raise Core::ValidationError.new("JobId length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("JobId length must be <= 64") if value.size > 64
        raise Core::ValidationError.new("JobId does not match the required pattern") unless value.matches?(Regex.new("^[a-zA-Z0-9-_]+$"))
      end
    end

    def_equals_and_hash(@function_name, @job_id)
  end
end
