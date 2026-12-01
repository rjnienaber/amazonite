private alias Core = Amazonite::Core

module Amazonite::EC2
  class FailoverVolumesRequest
    # The ID of the Multi-AZ volume to fail over. The Multi-AZ volume's active replica must be in the
    # Availability Zone specified by `SourceActiveAvailabilityZone` or
    # `SourceActiveAvailabilityZoneId`.
    #
    # Either `VolumeId` or `InstanceId` must be specified, but not both.
    property volume_id : String | Nil

    # The ID of the instance. The instance must be in the Availability Zone specified by
    # `SourceActiveAvailabilityZone` or `SourceActiveAvailabilityZoneId`. EBS fails over all Multi-AZ
    # volumes that are attached to the instance and have their active replica in the specified
    # Availability Zone.
    #
    # Either `VolumeId` or `InstanceId` must be specified, but not both.
    property instance_id : String | Nil

    # The name of the Availability Zone that the volume's active replica is in, or that the instance
    # is in. For example, `us-east-1a`.
    #
    # Either `SourceActiveAvailabilityZone` or `SourceActiveAvailabilityZoneId` must be specified, but
    # not both.
    property source_active_availability_zone : String | Nil

    # The ID of the Availability Zone that the volume's active replica is in, or that the instance is
    # in. For example, `use1-az1`.
    #
    # Either `SourceActiveAvailabilityZone` or `SourceActiveAvailabilityZoneId` must be specified, but
    # not both.
    property source_active_availability_zone_id : String | Nil

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    def initialize(
      @volume_id : String | Nil = nil,
      @instance_id : String | Nil = nil,
      @source_active_availability_zone : String | Nil = nil,
      @source_active_availability_zone_id : String | Nil = nil,
      @dry_run : Bool | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @volume_id
        params << {"#{prefix}VolumeId", value}
      end

      if value = @instance_id
        params << {"#{prefix}InstanceId", value}
      end

      if value = @source_active_availability_zone
        params << {"#{prefix}SourceActiveAvailabilityZone", value}
      end

      if value = @source_active_availability_zone_id
        params << {"#{prefix}SourceActiveAvailabilityZoneId", value}
      end

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        volume_id: Core::XMLValue.string(node.xpath_node("*[local-name()='VolumeId']")),
        instance_id: Core::XMLValue.string(node.xpath_node("*[local-name()='InstanceId']")),
        source_active_availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='SourceActiveAvailabilityZone']")),
        source_active_availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='SourceActiveAvailabilityZoneId']")),
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@volume_id, @instance_id, @source_active_availability_zone, @source_active_availability_zone_id, @dry_run)
  end
end
