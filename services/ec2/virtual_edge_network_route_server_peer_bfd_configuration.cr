private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes the Bidirectional Forwarding Detection (BFD) configuration for a virtual edge network
  # route server peer.
  class VirtualEdgeNetworkRouteServerPeerBfdConfiguration
    # The minimum interval, in milliseconds, between BFD control packets.
    property duration : Int32 | Nil

    # The number of consecutive BFD control packets that can be missed before the peer is considered
    # unavailable.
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
        duration: Core::XMLValue.i32(node.xpath_node("*[local-name()='duration']")),
        multiplier: Core::XMLValue.i32(node.xpath_node("*[local-name()='multiplier']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@duration, @multiplier)
  end
end
