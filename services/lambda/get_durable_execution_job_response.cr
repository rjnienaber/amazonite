private alias AL = Amazonite::Lambda
private alias Core = Amazonite::Core

module Amazonite::Lambda
  class GetDurableExecutionJobResponse
    include JSON::Serializable

    # The ID of the job.
    @[JSON::Field(key: "JobId")]
    property job_id : String

    # The job has one of the following statuses:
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
    @[JSON::Field(key: "JobStatus", converter: AL::DurableExecutionJobStatus)]
    property job_status : DurableExecutionJobStatus

    # The type of job.
    @[JSON::Field(key: "JobType", converter: AL::DurableExecutionJobType)]
    property job_type : DurableExecutionJobType

    # The date and time when the job started, in Unix timestamp format.
    @[JSON::Field(key: "StartTimestamp", converter: Core::AWSEpochConverter)]
    property start_timestamp : Time

    # The date and time when the job finished, in Unix timestamp format. This field isn't present
    # until the job reaches a final status.
    @[JSON::Field(key: "EndTimestamp", converter: Core::AWSEpochConverter)]
    property end_timestamp : Time | Nil

    # The reason that the job failed or timed out. This field is only present when the job status is
    # `FAILED` or `TIMED_OUT`. For more information, see [Find out why a job
    # failed](https://docs.aws.amazon.com/lambda/latest/dg/durable-execution-jobs-stop.html#durable-execution-jobs-stop-why-failed).
    @[JSON::Field(key: "FailureReason")]
    property failure_reason : String | Nil

    # The filters and progress of a `StopDurableExecutionsByFunction` job.
    @[JSON::Field(key: "StopDurableExecutionsByFunctionDetails")]
    property stop_durable_executions_by_function_details : StopDurableExecutionsByFunctionDetails | Nil

    def initialize(
      @job_id : String,
      @job_status : DurableExecutionJobStatus,
      @job_type : DurableExecutionJobType,
      @start_timestamp : Time,
      @end_timestamp : Time | Nil = nil,
      @failure_reason : String | Nil = nil,
      @stop_durable_executions_by_function_details : StopDurableExecutionsByFunctionDetails | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @job_id
        raise Core::ValidationError.new("JobId length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("JobId length must be <= 64") if value.size > 64
        raise Core::ValidationError.new("JobId does not match the required pattern") unless value.matches?(Regex.new("^[a-zA-Z0-9-_]+$"))
      end

      if value = @failure_reason
        raise Core::ValidationError.new("FailureReason length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("FailureReason length must be <= 1024") if value.size > 1024
      end

      if value = @stop_durable_executions_by_function_details
        value.validate!
      end
    end

    def_equals_and_hash(@job_id, @job_status, @job_type, @start_timestamp, @end_timestamp, @failure_reason, @stop_durable_executions_by_function_details)
  end
end
