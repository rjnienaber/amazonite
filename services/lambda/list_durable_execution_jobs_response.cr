private alias Core = Amazonite::Core

module Amazonite::Lambda
  class ListDurableExecutionJobsResponse
    include JSON::Serializable

    # A list of jobs.
    @[JSON::Field(key: "Jobs")]
    property jobs : Array(DurableExecutionJob) = [] of DurableExecutionJob

    # The pagination token that's included if more results are available.
    @[JSON::Field(key: "NextMarker")]
    property next_marker : String | Nil

    def initialize(
      @jobs : Array(DurableExecutionJob),
      @next_marker : String | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @jobs
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@jobs, @next_marker)
  end
end
