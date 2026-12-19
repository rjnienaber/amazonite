private alias AL = Amazonite::Lambda
private alias Core = Amazonite::Core

module Amazonite::Lambda
  # The filters and progress of a job that `StopDurableExecutionsByFunction` started. For more
  # information, see [Stop job
  # progress](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs-stop.html#durable-execution-jobs-stop-progress).
  class StopDurableExecutionsByFunctionDetails
    include JSON::Serializable

    # The function version whose executions the job stops. This field isn't present for a job that
    # covers all versions.
    @[JSON::Field(key: "Qualifier")]
    property qualifier : String | Nil

    # The statuses of the executions that the job stops.
    @[JSON::Field(key: "ExecutionStatuses", converter: Core::ArrayConverter(AL::StopDurableExecutionsByFunctionStatusFilter))]
    property execution_statuses : Array(StopDurableExecutionsByFunctionStatusFilter) | Nil

    # The job stops only executions that started before this time. If you didn't specify
    # `StartedBefore` in the request, this is the time when Lambda received the request.
    @[JSON::Field(key: "StartedBefore", converter: Core::AWSEpochConverter)]
    property started_before : Time | Nil

    # Specifies whether the job is a dry run, which counts the matching executions without stopping
    # them.
    @[JSON::Field(key: "DryRun")]
    property dry_run : Bool | Nil

    # The approximate number of executions that matched the filters when the job counted them, before
    # it started stopping executions. While the job is counting, this value increases. Because
    # executions can start, finish, or change status while the job runs, the number of executions that
    # the job stops can differ from this count.
    @[JSON::Field(key: "ApproximateExecutionsToStopCount")]
    property approximate_executions_to_stop_count : Int64 | Nil

    # The number of executions that the job has stopped. This count also includes executions that had
    # already finished when the job reached them, so it can be higher than the number of executions
    # that the job changed to `STOPPED`. For a dry run, this value is 0.
    @[JSON::Field(key: "StoppedExecutionCount")]
    property stopped_execution_count : Int64 | Nil

    # The reason that you specified when you started the job.
    @[JSON::Field(key: "StopReason")]
    property stop_reason : String | Nil

    def initialize(
      @qualifier : String | Nil = nil,
      @execution_statuses : Array(StopDurableExecutionsByFunctionStatusFilter) | Nil = nil,
      @started_before : Time | Nil = nil,
      @dry_run : Bool | Nil = nil,
      @approximate_executions_to_stop_count : Int64 | Nil = nil,
      @stopped_execution_count : Int64 | Nil = nil,
      @stop_reason : String | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @qualifier
        raise Core::ValidationError.new("Qualifier length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("Qualifier length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("Qualifier does not match the required pattern") unless value.matches?(Regex.new("^\\$(LATEST(\\.PUBLISHED)?)|[a-zA-Z0-9-_$]+$"))
      end

      if value = @execution_statuses
        raise Core::ValidationError.new("ExecutionStatuses must have at least 1 item(s)") if value.size < 1
        raise Core::ValidationError.new("ExecutionStatuses must have at most 2 item(s)") if value.size > 2
      end

      if value = @stop_reason
        raise Core::ValidationError.new("StopReason length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("StopReason length must be <= 1024") if value.size > 1024
      end
    end

    def_equals_and_hash(@qualifier, @execution_statuses, @started_before, @dry_run, @approximate_executions_to_stop_count, @stopped_execution_count, @stop_reason)
  end
end
