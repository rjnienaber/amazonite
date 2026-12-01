private alias AI = Amazonite::Iam
private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the read-only form of one X.509 outbound signer, as reported in the `X509` member of a
  # [WorkloadIdentityOutboundSigners](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSigners.html)
  # object.
  #
  # The times and the status say the same thing two ways. The times are authoritative, so you can
  # always reconstruct the state by comparing them to the current time. `Status` is IAM's own
  # reading of those times, so the common question of whether a signer is signing does not require
  # the arithmetic.
  class WorkloadIdentityX509OutboundSignerDetail
    # The certificate authority that you attached, read back.
    property configuration : WorkloadIdentityPrivateCa | Nil

    # The signer's status, which IAM derives from the signer's times rather than storing. For what
    # each value means, see
    # [WorkloadIdentityOutboundSignerSummary](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSignerSummary.html).
    property status : WorkloadIdentityOutboundSignerStatusType | Nil

    # The date and time, in ISO 8601 date-time format, when the signer begins or began signing.
    property start_signing_time : Time | Nil

    # The date and time, in ISO 8601 date-time format, when the signer stops or stopped signing.
    # Absent while the signer has no scheduled end, which is the steady state. It is set once a
    # rotation, a disable or a delete takes the signer out of service.
    property end_signing_time : Time | Nil

    # The date and time, in ISO 8601 date-time format, when the signer's trust material stops being
    # published. Absent while the trust material stays published. Once set, it is later than
    # `EndSigningTime`, because the trust material outlives the signing window so that credentials the
    # signer already issued keep verifying until they expire.
    property discovery_expiration_time : Time | Nil

    def initialize(
      @configuration : WorkloadIdentityPrivateCa | Nil = nil,
      @status : WorkloadIdentityOutboundSignerStatusType | Nil = nil,
      @start_signing_time : Time | Nil = nil,
      @end_signing_time : Time | Nil = nil,
      @discovery_expiration_time : Time | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @configuration
        params.concat(value.to_query_params("#{prefix}Configuration."))
      end

      if value = @status
        params << {"#{prefix}Status", value.to_json_object_key}
      end

      if value = @start_signing_time
        params << {"#{prefix}StartSigningTime", Core::QueryValue.time(value)}
      end

      if value = @end_signing_time
        params << {"#{prefix}EndSigningTime", Core::QueryValue.time(value)}
      end

      if value = @discovery_expiration_time
        params << {"#{prefix}DiscoveryExpirationTime", Core::QueryValue.time(value)}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        configuration: node.xpath_node("*[local-name()='Configuration']").try { |n| WorkloadIdentityPrivateCa.from_xml(n) },
        status: (n = node.xpath_node("*[local-name()='Status']")) ? AI::WorkloadIdentityOutboundSignerStatusType.from_json_object_key?(n.content) : nil,
        start_signing_time: Core::XMLValue.time(node.xpath_node("*[local-name()='StartSigningTime']")),
        end_signing_time: Core::XMLValue.time(node.xpath_node("*[local-name()='EndSigningTime']")),
        discovery_expiration_time: Core::XMLValue.time(node.xpath_node("*[local-name()='DiscoveryExpirationTime']")),
      )
    end

    def validate! : Nil
      if value = @configuration
        value.validate!
      end
    end

    def_equals_and_hash(@configuration, @status, @start_signing_time, @end_signing_time, @discovery_expiration_time)
  end
end
