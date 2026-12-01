private alias Core = Amazonite::Core

module Amazonite::Sts
  class GetCertificateRequest
    # A PEM-encoded PKCS #10 certificate signing request (CSR) that contains the public key for the
    # certificate. The CSR must be signed with the matching private key.
    #
    # Amazon Web Services STS uses only the public key from the CSR. Amazon Web Services STS ignores
    # the subject, subject alternative names (SANs), and requested extensions in the CSR. The signing
    # algorithm of the certificate is set by the signer of the workload identity provider, not by the
    # CSR.
    #
    # The CSR can be up to 32,768 characters long. If the CSR is blank, can't be parsed, has a
    # signature that doesn't verify, or uses a key type or key size that the signer doesn't support,
    # the request fails with `MalformedCertificateSigningRequestException`.
    property certificate_signing_request : String

    # The time, in seconds, that the certificate is valid. The value can range from 3,600 seconds (1
    # hour) to 43,200 seconds (12 hours). If you don't specify a value, the certificate is valid for
    # 43,200 seconds (12 hours).
    #
    # The expiration of the calling session doesn't limit this value. The certificate can remain valid
    # after the session that requested it expires. This differs from `GetWebIdentityToken`, which
    # rejects a token duration that ends after the calling session expires.
    property max_duration_seconds : Int32 | Nil

    def initialize(
      @certificate_signing_request : String,
      @max_duration_seconds : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}CertificateSigningRequest", @certificate_signing_request}

      if value = @max_duration_seconds
        params << {"#{prefix}MaxDurationSeconds", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        certificate_signing_request: Core::XMLValue.string(node.xpath_node("*[local-name()='CertificateSigningRequest']")).not_nil!,
        max_duration_seconds: Core::XMLValue.i32(node.xpath_node("*[local-name()='MaxDurationSeconds']")),
      )
    end

    def validate! : Nil
      if value = @certificate_signing_request
        raise Core::ValidationError.new("CertificateSigningRequest length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("CertificateSigningRequest length must be <= 32768") if value.size > 32768
        raise Core::ValidationError.new("CertificateSigningRequest does not match the required pattern") unless value.matches?(Regex.new("^[\t\n\r -ÿ]+$"))
      end

      if value = @max_duration_seconds
        raise Core::ValidationError.new("MaxDurationSeconds value must be >= 3600") if value < 3600
        raise Core::ValidationError.new("MaxDurationSeconds value must be <= 43200") if value > 43200
      end
    end

    def_equals_and_hash(@certificate_signing_request, @max_duration_seconds)
  end
end
