private alias Core = Amazonite::Core

module Amazonite::Sts
  # Contains the response to a successful GetCertificate request.
  class GetCertificateResponse
    # The issued X.509 certificate (X509-SVID), PEM-encoded. The certificate has an empty subject
    # distinguished name (DN) and one URI subject alternative name (SAN) that contains the SPIFFE ID
    # of the workload. You can use the certificate for both client and server authentication.
    property certificate : String | Nil

    # The PEM-encoded certificate chain that links the certificate to the root certificate authority
    # (CA), in the same format that Amazon Web Services Private CA returns. The chain can include the
    # root CA certificate. Don't use the chain as a source of trust anchors. To get the trust anchors
    # for the provider, call GetTrustBundles.
    property certificate_chain : String | Nil

    # The date and time, in UTC, when the certificate becomes valid. To allow for differences between
    # clocks, Amazon Web Services STS sets this to five minutes before it issues the certificate.
    property not_before : Time | Nil

    # The date and time, in UTC, when the certificate expires. This is `MaxDurationSeconds` after
    # Amazon Web Services STS issued the certificate, or 12 hours if you didn't specify
    # `MaxDurationSeconds`.
    property not_after : Time | Nil

    # The SPIFFE ID of the workload, for example `spiffe://example.org/payments/checkout`. This is the
    # same value as the URI subject alternative name (SAN) of the certificate, and comes from the
    # calling session.
    property subject : String | Nil

    def initialize(
      @certificate : String | Nil = nil,
      @certificate_chain : String | Nil = nil,
      @not_before : Time | Nil = nil,
      @not_after : Time | Nil = nil,
      @subject : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @certificate
        params << {"#{prefix}Certificate", value}
      end

      if value = @certificate_chain
        params << {"#{prefix}CertificateChain", value}
      end

      if value = @not_before
        params << {"#{prefix}NotBefore", Core::QueryValue.time(value)}
      end

      if value = @not_after
        params << {"#{prefix}NotAfter", Core::QueryValue.time(value)}
      end

      if value = @subject
        params << {"#{prefix}Subject", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        certificate: Core::XMLValue.string(node.xpath_node("*[local-name()='Certificate']")),
        certificate_chain: Core::XMLValue.string(node.xpath_node("*[local-name()='CertificateChain']")),
        not_before: Core::XMLValue.time(node.xpath_node("*[local-name()='NotBefore']")),
        not_after: Core::XMLValue.time(node.xpath_node("*[local-name()='NotAfter']")),
        subject: Core::XMLValue.string(node.xpath_node("*[local-name()='Subject']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@certificate, @certificate_chain, @not_before, @not_after, @subject)
  end
end
