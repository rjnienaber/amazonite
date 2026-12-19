private alias AL = Amazonite::Lambda
private alias Core = Amazonite::Core

module Amazonite::Lambda
  class StopDurableExecutionsByFunctionResponse
    include JSON::Serializable

    # The ID of the job. Use this ID to get or cancel the job.
    @[JSON::Field(key: "JobId")]
    property job_id : String

    # The status of the job. A new job has the status `IN_PROGRESS`.
    @[JSON::Field(key: "JobStatus", converter: AL::DurableExecutionJobStatus)]
    property job_status : DurableExecutionJobStatus

    # The type of job.
    @[JSON::Field(key: "JobType", converter: AL::DurableExecutionJobType)]
    property job_type : DurableExecutionJobType

    # The date and time when the job started, in Unix timestamp format.
    @[JSON::Field(key: "StartTimestamp", converter: Core::AWSEpochConverter)]
    property start_timestamp : Time

    def initialize(
      @job_id : String,
      @job_status : DurableExecutionJobStatus,
      @job_type : DurableExecutionJobType,
      @start_timestamp : Time,
    )
    end

    def validate! : Nil
      if value = @job_id
        raise Core::ValidationError.new("JobId length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("JobId length must be <= 64") if value.size > 64
        raise Core::ValidationError.new("JobId does not match the required pattern") unless value.matches?(Regex.new("^[a-zA-Z0-9-_]+$"))
      end
    end

    def_equals_and_hash(@job_id, @job_status, @job_type, @start_timestamp)
  end
end
