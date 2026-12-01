private alias Core = Amazonite::Core

module Amazonite::EC2
  class FailoverVolumesResult
    # The failover details for each volume that was failed over, including its volume ID and the
    # Availability Zones that it failed over from and to.
    property volume_failovers : Array(VolumeFailoverInfo) | Nil

    def initialize(
      @volume_failovers : Array(VolumeFailoverInfo) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      (@volume_failovers || [] of VolumeFailoverInfo).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}VolumeFailoverSet.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        volume_failovers: node.xpath_nodes("*[local-name()='volumeFailoverSet']/*[local-name()='item']").map { |n| VolumeFailoverInfo.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @volume_failovers
        raise Core::ValidationError.new("VolumeFailovers must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("VolumeFailovers must have at most 64 item(s)") if value.size > 64
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@volume_failovers)
  end
end
