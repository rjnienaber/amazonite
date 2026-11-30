private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes the BGP options for a virtual edge network route server peer.
  class VirtualEdgeNetworkRouteServerPeerBgpOptions
    # The autonomous system number (ASN) of the peer.
    property peer_asn : Int64 | Nil

    # The method used to detect whether the peer is available.
    property peer_liveness_detection : VirtualEdgeNetworkRouteServerPeerLivenessDetection | Nil

    # The BFD configuration for the peer.
    property bfd_configuration : VirtualEdgeNetworkRouteServerPeerBfdConfiguration | Nil

    def initialize(
      @peer_asn : Int64 | Nil = nil,
      @peer_liveness_detection : VirtualEdgeNetworkRouteServerPeerLivenessDetection | Nil = nil,
      @bfd_configuration : VirtualEdgeNetworkRouteServerPeerBfdConfiguration | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @peer_asn
        params << {"#{prefix}PeerAsn", value.to_s}
      end

      if value = @peer_liveness_detection
        params << {"#{prefix}PeerLivenessDetection", value.to_json_object_key}
      end

      if value = @bfd_configuration
        params.concat(value.to_query_params("#{prefix}BfdConfiguration."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        peer_asn: Core::XMLValue.i64(node.xpath_node("*[local-name()='peerAsn']")),
        peer_liveness_detection: (n = node.xpath_node("*[local-name()='peerLivenessDetection']")) ? AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection.from_json_object_key?(n.content) : nil,
        bfd_configuration: node.xpath_node("*[local-name()='bfdConfiguration']").try { |n| VirtualEdgeNetworkRouteServerPeerBfdConfiguration.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @bfd_configuration
        value.validate!
      end
    end

    def_equals_and_hash(@peer_asn, @peer_liveness_detection, @bfd_configuration)
  end
end
