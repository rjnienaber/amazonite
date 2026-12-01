private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains a workload identity provider's outbound signing material. An outbound signer is the
  # signing authority a provider uses to issue credentials of one format.
  #
  # This data type is used as a response element in the
  # [CreateWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityProvider.html)
  # and
  # [GetWorkloadIdentityProvider](https://docs.aws.amazon.com/IAM/latest/APIReference/API_GetWorkloadIdentityProvider.html)
  # operations. None of the outbound signer operations returns it.
  #
  # The two format members are named `X509` and `Jwt`, after the credential the signers under them
  # issue, and they are spelled the way the `SignerType` enumeration spells them. A format with no
  # signer reports an empty list, a format in the middle of a rotation reports both entries, and
  # retired entries are omitted. There is one `OidcIssuerUri` and one `BundleEndpointUrl` per
  # provider, covering every signer reported here.
  class WorkloadIdentityOutboundSigners
    # The provider's X.509 outbound signers. The list is empty until a certificate authority is
    # attached.
    property x509 : Array(WorkloadIdentityX509OutboundSignerDetail) | Nil

    # The provider's JSON Web Token (JWT) outbound signers, one for each supported signing algorithm,
    # created with the provider.
    property jwt : Array(WorkloadIdentityJwtOutboundSignerDetail) | Nil

    # The issuer URI of the provider. It matches the `iss` claim of the JWT SPIFFE Verifiable Identity
    # Document (SVID) credentials that the provider issues, and it is the OpenID Connect (OIDC)
    # discovery root for the provider's JSON Web Key Set (JWKS).
    property oidc_issuer_uri : String | Nil

    # The SPIFFE trust bundle endpoint for the provider's trust domain.
    property bundle_endpoint_url : String | Nil

    def initialize(
      @x509 : Array(WorkloadIdentityX509OutboundSignerDetail) | Nil = nil,
      @jwt : Array(WorkloadIdentityJwtOutboundSignerDetail) | Nil = nil,
      @oidc_issuer_uri : String | Nil = nil,
      @bundle_endpoint_url : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      (@x509 || [] of WorkloadIdentityX509OutboundSignerDetail).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}X509.member.#{i}."))
      end

      (@jwt || [] of WorkloadIdentityJwtOutboundSignerDetail).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Jwt.member.#{i}."))
      end

      if value = @oidc_issuer_uri
        params << {"#{prefix}OidcIssuerUri", value}
      end

      if value = @bundle_endpoint_url
        params << {"#{prefix}BundleEndpointUrl", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        x509: node.xpath_nodes("*[local-name()='X509']/*[local-name()='member']").map { |n| WorkloadIdentityX509OutboundSignerDetail.from_xml(n) },
        jwt: node.xpath_nodes("*[local-name()='Jwt']/*[local-name()='member']").map { |n| WorkloadIdentityJwtOutboundSignerDetail.from_xml(n) },
        oidc_issuer_uri: Core::XMLValue.string(node.xpath_node("*[local-name()='OidcIssuerUri']")),
        bundle_endpoint_url: Core::XMLValue.string(node.xpath_node("*[local-name()='BundleEndpointUrl']")),
      )
    end

    def validate! : Nil
      if value = @x509
        raise Core::ValidationError.new("X509 must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("X509 must have at most 10 item(s)") if value.size > 10
        value.each(&.validate!)
      end

      if value = @jwt
        raise Core::ValidationError.new("Jwt must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("Jwt must have at most 10 item(s)") if value.size > 10
        value.each(&.validate!)
      end

      if value = @oidc_issuer_uri
        raise Core::ValidationError.new("OidcIssuerUri length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("OidcIssuerUri length must be <= 255") if value.size > 255
      end

      if value = @bundle_endpoint_url
        raise Core::ValidationError.new("BundleEndpointUrl length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("BundleEndpointUrl length must be <= 255") if value.size > 255
      end
    end

    def_equals_and_hash(@x509, @jwt, @oidc_issuer_uri, @bundle_endpoint_url)
  end
end
