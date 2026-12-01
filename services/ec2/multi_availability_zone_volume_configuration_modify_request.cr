private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # The Multi-Availability Zone configuration to apply when modifying a volume.
  class MultiAvailabilityZoneVolumeConfigurationModifyRequest
    # The type of Multi-Availability Zone configuration for the volume. To change the standby
    # Availability Zone, you do not need to specify this parameter, only `StandbyAvailabilityZones`.
    #
    # Valid values: `multi-az-1`
    property configuration_type : MultiAzConfigurationType | Nil

    # Specifies whether to force-detach the volume from any instance in the current standby
    # Availability Zone as part of relocating the standby replica. Before EBS can relocate the standby
    # replica, the volume must be detached from the current standby Availability Zone. Set this
    # parameter to `true` to have EBS detach it for you instead of detaching it yourself first. If the
    # volume is attached and you do not set this parameter, the request fails. Setting it to `true` is
    # highly recommended when the standby Availability Zone is unavailable, because a normal detach
    # might not complete.
    property force_detach_standby : Bool | Nil

    # The Availability Zone to move the standby replica to. You must specify exactly one.
    property standby_availability_zones : Array(StandbyVolumeAvailabilityZoneRequest) | Nil

    def initialize(
      @configuration_type : MultiAzConfigurationType | Nil = nil,
      @force_detach_standby : Bool | Nil = nil,
      @standby_availability_zones : Array(StandbyVolumeAvailabilityZoneRequest) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @configuration_type
        params << {"#{prefix}ConfigurationType", value.to_json_object_key}
      end

      if value = @force_detach_standby
        params << {"#{prefix}ForceDetachStandby", Core::QueryValue.bool(value)}
      end

      (@standby_availability_zones || [] of StandbyVolumeAvailabilityZoneRequest).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}StandbyAvailabilityZone.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        configuration_type: (n = node.xpath_node("*[local-name()='ConfigurationType']")) ? AEC::MultiAzConfigurationType.from_json_object_key?(n.content) : nil,
        force_detach_standby: Core::XMLValue.bool(node.xpath_node("*[local-name()='ForceDetachStandby']")),
        standby_availability_zones: node.xpath_nodes("*[local-name()='StandbyAvailabilityZone']/*[local-name()='StandbyAvailabilityZone']").map { |n| StandbyVolumeAvailabilityZoneRequest.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @standby_availability_zones
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@configuration_type, @force_detach_standby, @standby_availability_zones)
  end
end
