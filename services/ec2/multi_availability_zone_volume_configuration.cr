private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # The Multi-Availability Zone configuration of a volume.
  class MultiAvailabilityZoneVolumeConfiguration
    # The type of Multi-Availability Zone configuration for the volume.
    #
    # Valid values: `multi-az-1`. For this configuration, the volume is synchronously replicated to a
    # standby replica in a second Availability Zone.
    property configuration_type : MultiAzConfigurationType | Nil

    # The standby Availability Zone of the Multi-Availability Zone volume.
    property standby_availability_zones : Array(StandbyVolumeAvailabilityZone) | Nil

    def initialize(
      @configuration_type : MultiAzConfigurationType | Nil = nil,
      @standby_availability_zones : Array(StandbyVolumeAvailabilityZone) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @configuration_type
        params << {"#{prefix}ConfigurationType", value.to_json_object_key}
      end

      (@standby_availability_zones || [] of StandbyVolumeAvailabilityZone).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}StandbyAvailabilityZone.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        configuration_type: (n = node.xpath_node("*[local-name()='configurationType']")) ? AEC::MultiAzConfigurationType.from_json_object_key?(n.content) : nil,
        standby_availability_zones: node.xpath_nodes("*[local-name()='standbyAvailabilityZoneSet']/*[local-name()='item']").map { |n| StandbyVolumeAvailabilityZone.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @standby_availability_zones
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@configuration_type, @standby_availability_zones)
  end
end
