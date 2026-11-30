private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes the BGP options for a virtual edge network route server peer.
  class VirtualEdgeNetworkRouteServerPeerBgpOptionsRequest
    # The autonomous system number (ASN) of the peer. The ASN must be a private ASN in the range
    # 64512-65534 or 4200000000-4294967294.
    property peer_asn : Int64

    # The method used to detect whether the peer is available. The default is `bgp-keepalive`.
    property peer_liveness_detection : VirtualEdgeNetworkRouteServerPeerLivenessDetection | Nil

    # The BFD configuration for the peer. You can specify this only when `PeerLivenessDetection` is
    # `bfd`.
    property bfd_configuration : VirtualEdgeNetworkRouteServerPeerBfdConfigurationRequest | Nil

    def initialize(
      @peer_asn : Int64,
      @peer_liveness_detection : VirtualEdgeNetworkRouteServerPeerLivenessDetection | Nil = nil,
      @bfd_configuration : VirtualEdgeNetworkRouteServerPeerBfdConfigurationRequest | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}PeerAsn", @peer_asn.to_s}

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
        peer_asn: Core::XMLValue.i64(node.xpath_node("*[local-name()='PeerAsn']")).not_nil!,
        peer_liveness_detection: (n = node.xpath_node("*[local-name()='PeerLivenessDetection']")) ? AEC::VirtualEdgeNetworkRouteServerPeerLivenessDetection.from_json_object_key?(n.content) : nil,
        bfd_configuration: node.xpath_node("*[local-name()='BfdConfiguration']").try { |n| VirtualEdgeNetworkRouteServerPeerBfdConfigurationRequest.from_xml(n) },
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
