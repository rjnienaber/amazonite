private alias AL = Amazonite::Lambda
private alias Core = Amazonite::Core

module Amazonite::Lambda
  class StopDurableExecutionsByFunctionRequest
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
    @[JSON::Field(key: "FunctionName", ignore: true)]
    property function_name : String = ""

    # The statuses of the executions to stop. Specify `RUNNING`, `PAUSED`, or both. Each status can
    # appear only once. The job doesn't stop executions in other statuses, including `PAUSING`.
    @[JSON::Field(key: "ExecutionStatuses", converter: Core::ArrayConverter(AL::StopDurableExecutionsByFunctionStatusFilter))]
    property execution_statuses : Array(StopDurableExecutionsByFunctionStatusFilter) = [] of StopDurableExecutionsByFunctionStatusFilter

    # The function version whose executions to stop. Specify a version number or `$LATEST`. For a
    # function that uses Lambda Managed Instances, you can also specify `$LATEST.PUBLISHED`. You can't
    # specify an alias. If you also specify a version in `FunctionName`, the two values must match. If
    # you don't specify a version, the job stops the executions of all versions.
    @[JSON::Field(key: "Qualifier", ignore: true)]
    property qualifier : String | Nil

    # Stop only executions that started before this time. The default is the time when Lambda receives
    # the request, so the job doesn't stop executions that start after you call this operation.
    # Specify the time in Unix timestamp format. To allow for clock differences, the value can be up
    # to 15 minutes later than the current time.
    @[JSON::Field(key: "StartedBefore", converter: Core::AWSEpochConverter)]
    property started_before : Time | Nil

    # A description of why you're stopping the executions. `GetDurableExecutionJob` returns this
    # value. Lambda doesn't add it to the stopped executions. Don't include sensitive information.
    @[JSON::Field(key: "StopReason")]
    property stop_reason : String | Nil

    # Specifies whether to count the executions that match the filters without stopping them.
    # `GetDurableExecutionJob` returns the count in `ApproximateExecutionsToStopCount`. A dry-run job
    # counts toward the same job limits as a job that stops executions. The default value is `false`.
    # For more information, see [Preview a stop job with a dry
    # run](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs-stop.html#durable-execution-jobs-stop-dry-run).
    @[JSON::Field(key: "DryRun")]
    property dry_run : Bool | Nil

    def initialize(
      @function_name : String,
      @execution_statuses : Array(StopDurableExecutionsByFunctionStatusFilter),
      @qualifier : String | Nil = nil,
      @started_before : Time | Nil = nil,
      @stop_reason : String | Nil = nil,
      @dry_run : Bool | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @function_name
        raise Core::ValidationError.new("FunctionName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("FunctionName length must be <= 256") if value.size > 256
        raise Core::ValidationError.new("FunctionName does not match the required pattern") unless value.matches?(Regex.new("^(arn:(aws[a-zA-Z-]*)?:lambda:)?((eusc-)?[a-z]{2}((-gov)|(-iso([a-z]?)))?-[a-z]+-\\d{1}:)?(\\d{12}:)?(function:)?([a-zA-Z0-9-_\\.]+)(:(\\$LATEST(\\.PUBLISHED)?|[a-zA-Z0-9-_]+))?$"))
      end

      if value = @execution_statuses
        raise Core::ValidationError.new("ExecutionStatuses must have at least 1 item(s)") if value.size < 1
        raise Core::ValidationError.new("ExecutionStatuses must have at most 2 item(s)") if value.size > 2
      end

      if value = @qualifier
        raise Core::ValidationError.new("Qualifier length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("Qualifier length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("Qualifier does not match the required pattern") unless value.matches?(Regex.new("^\\$(LATEST(\\.PUBLISHED)?)|[a-zA-Z0-9-_$]+$"))
      end

      if value = @stop_reason
        raise Core::ValidationError.new("StopReason length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("StopReason length must be <= 1024") if value.size > 1024
      end
    end

    def_equals_and_hash(@function_name, @execution_statuses, @qualifier, @started_before, @stop_reason, @dry_run)
  end
end
