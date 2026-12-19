private alias AL = Amazonite::Lambda
private alias Core = Amazonite::Core

module Amazonite::Lambda
  class ListDurableExecutionJobsRequest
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

    # Return only the jobs that you started for this function version. Specify a version number or
    # `$LATEST`. For a function that uses Lambda Managed Instances, you can also specify
    # `$LATEST.PUBLISHED`. You can't specify an alias. If you also specify a version in
    # `FunctionName`, the two values must match.
    @[JSON::Field(key: "Qualifier", ignore: true)]
    property qualifier : String | Nil

    # Return only the jobs that have one of these statuses. Each status can appear only once. Specify
    # any of the following values:
    #
    # - `IN_PROGRESS` – The job is running. A job is active while its status is `IN_PROGRESS` or
    # `CANCELLING`.
    #
    # - `CANCELLING` – A `CancelDurableExecutionJob` request is cancelling the job. The job then
    # changes to `CANCELLED`, or to `COMPLETED`, `FAILED`, or `TIMED_OUT` if it finishes before Lambda
    # processes the cancellation.
    #
    # - `CANCELLED` – A `CancelDurableExecutionJob` request cancelled the job.
    #
    # - `COMPLETED` – The job processed every matching execution that it found.
    #
    # - `FAILED` – The job failed. For details, see `FailureReason` in the `GetDurableExecutionJob`
    # response.
    #
    # - `TIMED_OUT` – The job didn't finish within 12 hours.
    @[JSON::Field(key: "JobStatuses", converter: Core::ArrayConverter(AL::DurableExecutionJobStatus), ignore: true)]
    property job_statuses : Array(DurableExecutionJobStatus) | Nil

    # Return only the jobs of this type.
    @[JSON::Field(key: "JobType", converter: AL::DurableExecutionJobType, ignore: true)]
    property job_type : DurableExecutionJobType | Nil

    # Specifies whether to return only dry-run jobs (`true`) or only jobs that stop executions
    # (`false`). If you don't specify this parameter, the response includes both.
    @[JSON::Field(key: "DryRun", ignore: true)]
    property dry_run : Bool | Nil

    # Specify the pagination token that's returned by a previous request to retrieve the next page of
    # results. Use the same `FunctionName`, `Qualifier`, and filters as the previous request. A
    # pagination token expires after 24 hours.
    @[JSON::Field(key: "Marker", ignore: true)]
    property marker : String | Nil

    # The maximum number of jobs to return (1-1000). The default is 100.
    @[JSON::Field(key: "MaxItems", ignore: true)]
    property max_items : Int32 | Nil

    def initialize(
      @function_name : String,
      @qualifier : String | Nil = nil,
      @job_statuses : Array(DurableExecutionJobStatus) | Nil = nil,
      @job_type : DurableExecutionJobType | Nil = nil,
      @dry_run : Bool | Nil = nil,
      @marker : String | Nil = nil,
      @max_items : Int32 | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @function_name
        raise Core::ValidationError.new("FunctionName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("FunctionName length must be <= 256") if value.size > 256
        raise Core::ValidationError.new("FunctionName does not match the required pattern") unless value.matches?(Regex.new("^(arn:(aws[a-zA-Z-]*)?:lambda:)?((eusc-)?[a-z]{2}((-gov)|(-iso([a-z]?)))?-[a-z]+-\\d{1}:)?(\\d{12}:)?(function:)?([a-zA-Z0-9-_\\.]+)(:(\\$LATEST(\\.PUBLISHED)?|[a-zA-Z0-9-_]+))?$"))
      end

      if value = @qualifier
        raise Core::ValidationError.new("Qualifier length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("Qualifier length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("Qualifier does not match the required pattern") unless value.matches?(Regex.new("^\\$(LATEST(\\.PUBLISHED)?)|[a-zA-Z0-9-_$]+$"))
      end

      if value = @job_statuses
        raise Core::ValidationError.new("JobStatuses must have at least 1 item(s)") if value.size < 1
        raise Core::ValidationError.new("JobStatuses must have at most 6 item(s)") if value.size > 6
      end

      if value = @max_items
        raise Core::ValidationError.new("MaxItems value must be >= 1") if value < 1
        raise Core::ValidationError.new("MaxItems value must be <= 1000") if value > 1000
      end
    end

    def_equals_and_hash(@function_name, @qualifier, @job_statuses, @job_type, @dry_run, @marker, @max_items)
  end
end
