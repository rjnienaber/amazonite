private alias Core = Amazonite::Core

module Amazonite::EC2
  # A standby Availability Zone for a Multi-Availability Zone volume.
  class StandbyVolumeAvailabilityZoneRequest
    # The name of the standby Availability Zone. For example, `us-east-1a`.
    #
    # Either `AvailabilityZone` or `AvailabilityZoneId` must be specified, but not both.
    property availability_zone : String | Nil

    # The ID of the standby Availability Zone. For example, `use1-az1`.
    #
    # Either `AvailabilityZone` or `AvailabilityZoneId` must be specified, but not both.
    property availability_zone_id : String | Nil

    def initialize(
      @availability_zone : String | Nil = nil,
      @availability_zone_id : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @availability_zone
        params << {"#{prefix}AvailabilityZone", value}
      end

      if value = @availability_zone_id
        params << {"#{prefix}AvailabilityZoneId", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='AvailabilityZone']")),
        availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='AvailabilityZoneId']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@availability_zone, @availability_zone_id)
  end
end
