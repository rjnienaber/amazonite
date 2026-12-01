private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a single volume that was failed over, including its active and standby Availability
  # Zones before and after the failover.
  class VolumeFailoverInfo
    # The ID of the volume.
    property volume_id : String | Nil

    # The name of the Availability Zone that was active before the failover.
    property source_active_availability_zone : String | Nil

    # The ID of the Availability Zone that was active before the failover.
    property source_active_availability_zone_id : String | Nil

    # The Availability Zone that was standby before the failover. Each entry includes the Availability
    # Zone name and ID.
    property source_standby_availability_zones : Array(FailoverAvailabilityZone) | Nil

    # The name of the Availability Zone that will become active after the failover.
    property target_active_availability_zone : String | Nil

    # The ID of the Availability Zone that will become active after the failover.
    property target_active_availability_zone_id : String | Nil

    # The Availability Zone that will become standby after the failover. Each entry includes the
    # Availability Zone name and ID.
    property target_standby_availability_zones : Array(FailoverAvailabilityZone) | Nil

    def initialize(
      @volume_id : String | Nil = nil,
      @source_active_availability_zone : String | Nil = nil,
      @source_active_availability_zone_id : String | Nil = nil,
      @source_standby_availability_zones : Array(FailoverAvailabilityZone) | Nil = nil,
      @target_active_availability_zone : String | Nil = nil,
      @target_active_availability_zone_id : String | Nil = nil,
      @target_standby_availability_zones : Array(FailoverAvailabilityZone) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @volume_id
        params << {"#{prefix}VolumeId", value}
      end

      if value = @source_active_availability_zone
        params << {"#{prefix}SourceActiveAvailabilityZone", value}
      end

      if value = @source_active_availability_zone_id
        params << {"#{prefix}SourceActiveAvailabilityZoneId", value}
      end

      (@source_standby_availability_zones || [] of FailoverAvailabilityZone).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}SourceStandbyAvailabilityZoneSet.#{i}."))
      end

      if value = @target_active_availability_zone
        params << {"#{prefix}TargetActiveAvailabilityZone", value}
      end

      if value = @target_active_availability_zone_id
        params << {"#{prefix}TargetActiveAvailabilityZoneId", value}
      end

      (@target_standby_availability_zones || [] of FailoverAvailabilityZone).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TargetStandbyAvailabilityZoneSet.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        volume_id: Core::XMLValue.string(node.xpath_node("*[local-name()='volumeId']")),
        source_active_availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='sourceActiveAvailabilityZone']")),
        source_active_availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='sourceActiveAvailabilityZoneId']")),
        source_standby_availability_zones: node.xpath_nodes("*[local-name()='sourceStandbyAvailabilityZoneSet']/*[local-name()='item']").map { |n| FailoverAvailabilityZone.from_xml(n) },
        target_active_availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='targetActiveAvailabilityZone']")),
        target_active_availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='targetActiveAvailabilityZoneId']")),
        target_standby_availability_zones: node.xpath_nodes("*[local-name()='targetStandbyAvailabilityZoneSet']/*[local-name()='item']").map { |n| FailoverAvailabilityZone.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @source_standby_availability_zones
        value.each(&.validate!)
      end

      if value = @target_standby_availability_zones
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@volume_id, @source_active_availability_zone, @source_active_availability_zone_id, @source_standby_availability_zones, @target_active_availability_zone, @target_active_availability_zone_id, @target_standby_availability_zones)
  end
end
