private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes the Bidirectional Forwarding Detection (BFD) configuration for a virtual edge network
  # route server peer.
  class VirtualEdgeNetworkRouteServerPeerBfdConfigurationRequest
    # The minimum interval, in milliseconds, between BFD control packets. Valid values are from 100 to
    # 30000. The default is 100.
    property duration : Int32 | Nil

    # The number of consecutive BFD control packets that can be missed before the peer is considered
    # unavailable. Valid values are from 3 to 10. The default is 3.
    property multiplier : Int32 | Nil

    def initialize(
      @duration : Int32 | Nil = nil,
      @multiplier : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @duration
        params << {"#{prefix}Duration", value.to_s}
      end

      if value = @multiplier
        params << {"#{prefix}Multiplier", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        duration: Core::XMLValue.i32(node.xpath_node("*[local-name()='Duration']")),
        multiplier: Core::XMLValue.i32(node.xpath_node("*[local-name()='Multiplier']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@duration, @multiplier)
  end
end
