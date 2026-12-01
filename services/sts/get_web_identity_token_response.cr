private alias Core = Amazonite::Core

module Amazonite::Sts
  class GetWebIdentityTokenResponse
    # A signed JSON Web Token (JWT) that represents the caller's Amazon Web Services identity or, if
    # you set `SubjectMode` to `OriginIdentity`, the human user or workload on whose behalf the
    # calling session acts. The token contains standard JWT claims such as subject, audience,
    # expiration time, and additional identity attributes added by STS as custom claims. These can
    # include the `principal_id` claim, which contains the ARN of the principal that requested the
    # token, whichever subject mode you use. You can also add your own custom claims to the token by
    # passing tags as request parameters to the `GetWebIdentityToken` API. The token is signed using
    # the specified signing algorithm and can be verified using the verification keys available at the
    # issuer's JWKS endpoint.
    #
    # If you set `TokenType` to `JWT_SVID`, the token is a SPIFFE JWT-SVID instead. A JWT-SVID
    # contains only the `sub` (the SPIFFE ID of the workload), `aud`, `iss`, `iat`, `exp`, and `jti`
    # claims. You can verify it through OIDC discovery from its `iss` claim, or with the trust bundle
    # that `GetTrustBundles` returns.
    property web_identity_token : String | Nil

    # The date and time when the web identity token expires, in UTC. The expiration is determined by
    # adding the `DurationSeconds` value to the time the token was issued. After this time, the token
    # should no longer be considered valid.
    property expiration : Time | Nil

    def initialize(
      @web_identity_token : String | Nil = nil,
      @expiration : Time | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @web_identity_token
        params << {"#{prefix}WebIdentityToken", value}
      end

      if value = @expiration
        params << {"#{prefix}Expiration", Core::QueryValue.time(value)}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        web_identity_token: Core::XMLValue.string(node.xpath_node("*[local-name()='WebIdentityToken']")),
        expiration: Core::XMLValue.time(node.xpath_node("*[local-name()='Expiration']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@web_identity_token, @expiration)
  end
end
