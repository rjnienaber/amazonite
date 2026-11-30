private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a route filter for a virtual edge network gateway route table association.
  class VirtualEdgeNetworkGatewayRouteTableAssociationRouteFilter
    # The maximum prefix length of routes that route server peers can advertise. Routes that are more
    # specific are filtered out of the forwarding information base (FIB).
    property max_prefix_length : Int32 | Nil

    def initialize(
      @max_prefix_length : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @max_prefix_length
        params << {"#{prefix}MaxPrefixLength", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        max_prefix_length: Core::XMLValue.i32(node.xpath_node("*[local-name()='maxPrefixLength']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@max_prefix_length)
  end
end
