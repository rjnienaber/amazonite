private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # The status information related to a Multi-Availability Zone volume.
  class MultiAvailabilityZoneStatusDetails
    # The state of data replication between the active and standby replicas of the volume.
    #
    # Valid values:
    #
    # - `in-sync`: The standby replica maintains the same data as the active replica.
    #
    # - `catching-up`: Replication has resumed and is catching up on data that was written to the
    # active replica while the volume was out-of-sync.
    #
    # - `out-of-sync`: Replication has stopped and the volume was out-of-sync.
    #
    # - `insufficient-data`: There is not enough data to determine the replication data state.
    property replication_data_state : ReplicationDataState | Nil

    # The readiness of the volume to fail over to its standby Availability Zone. Failover readiness
    # reflects both the health of the standby Availability Zone infrastructure and the data
    # replication state. This value is based on the most recent metric view and might not reflect the
    # real-time state. If you need to fail over, call `FailoverVolumes`, which performs a real-time
    # readiness check.
    #
    # Valid values:
    #
    # - `ready`: The volume can fail over to its standby Availability Zone.
    #
    # - `not-ready`: The volume cannot fail over at this time.
    #
    # - `insufficient-data`: There is not enough data to determine failover readiness.
    property failover_readiness : FailoverReadiness | Nil

    # When `replicationDataState` is `catching-up`, the data that was written to the active replica
    # while the volume was out-of-sync is being replicated to the standby replica. This value is the
    # percentage of that data that has been replicated, from 0 to 100.
    property catchup_progress : Int32 | Nil

    # When `replicationDataState` is `catching-up`, the total number of bytes that were written to the
    # active replica while the volume was out-of-sync and must be replicated to the standby replica.
    # This value does not change during the catch-up. Use `catchupProgress` to monitor how much has
    # been replicated.
    property catchup_total_bytes : Int64 | Nil

    def initialize(
      @replication_data_state : ReplicationDataState | Nil = nil,
      @failover_readiness : FailoverReadiness | Nil = nil,
      @catchup_progress : Int32 | Nil = nil,
      @catchup_total_bytes : Int64 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @replication_data_state
        params << {"#{prefix}ReplicationDataState", value.to_json_object_key}
      end

      if value = @failover_readiness
        params << {"#{prefix}FailoverReadiness", value.to_json_object_key}
      end

      if value = @catchup_progress
        params << {"#{prefix}CatchupProgress", value.to_s}
      end

      if value = @catchup_total_bytes
        params << {"#{prefix}CatchupTotalBytes", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        replication_data_state: (n = node.xpath_node("*[local-name()='replicationDataState']")) ? AEC::ReplicationDataState.from_json_object_key?(n.content) : nil,
        failover_readiness: (n = node.xpath_node("*[local-name()='failoverReadiness']")) ? AEC::FailoverReadiness.from_json_object_key?(n.content) : nil,
        catchup_progress: Core::XMLValue.i32(node.xpath_node("*[local-name()='catchupProgress']")),
        catchup_total_bytes: Core::XMLValue.i64(node.xpath_node("*[local-name()='catchupTotalBytes']")),
      )
    end

    def validate! : Nil
      if value = @catchup_progress
        raise Core::ValidationError.new("CatchupProgress value must be >= 0") if value < 0
        raise Core::ValidationError.new("CatchupProgress value must be <= 100") if value > 100
      end
    end

    def_equals_and_hash(@replication_data_state, @failover_readiness, @catchup_progress, @catchup_total_bytes)
  end
end
