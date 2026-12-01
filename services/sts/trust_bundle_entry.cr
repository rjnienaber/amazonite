private alias Core = Amazonite::Core

module Amazonite::Sts
  # A SPIFFE trust bundle and the trust domain that it belongs to.
  class TrustBundleEntry
    # The SPIFFE trust domain that the trust bundle is for, for example `example.org`. The SPIFFE IDs
    # of workloads in this trust domain begin with `spiffe://` followed by the trust domain.
    property trust_domain : String

    # The SPIFFE trust bundle for the trust domain, as a JSON document. The document is a JSON Web Key
    # (JWK) Set, as defined in [RFC 7517](https://tools.ietf.org/html/rfc7517), with the following
    # members:
    #
    # - `spiffe_refresh_hint` – How often, in seconds, to get the trust bundle again.
    #
    # - `keys` – The public keys for the trust domain. A key with a `use` value of `x509-svid`
    # verifies X509-SVIDs, and its `x5c` member contains the root certificate authority (CA)
    # certificate. A key with a `use` value of `jwt-svid` verifies JWT-SVIDs, and its `kid` member
    # matches the `kid` header of the JWT-SVIDs that it signs.
    #
    # For more information, see [SPIFFE Trust Domain and
    # Bundle](https://github.com/spiffe/spiffe/blob/main/standards/SPIFFE_Trust_Domain_and_Bundle.md).
    property bundle : String

    def initialize(
      @trust_domain : String,
      @bundle : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}TrustDomain", @trust_domain}

      params << {"#{prefix}Bundle", @bundle}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        trust_domain: Core::XMLValue.string(node.xpath_node("*[local-name()='TrustDomain']")).not_nil!,
        bundle: Core::XMLValue.string(node.xpath_node("*[local-name()='Bundle']")).not_nil!,
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@trust_domain, @bundle)
  end
end
