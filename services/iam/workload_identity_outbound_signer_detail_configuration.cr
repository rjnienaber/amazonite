private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the authority of a listed outbound signer.
  #
  # This data type is a union: only one member is set, and `SignerType` on the enclosing
  # [WorkloadIdentityOutboundSignerSummary](https://docs.aws.amazon.com/IAM/latest/APIReference/API_WorkloadIdentityOutboundSignerSummary.html)
  # says which one.
  class WorkloadIdentityOutboundSignerDetailConfiguration
    # The Amazon Web Services Private CA certificate authority of the signer. Set when `SignerType` is
    # `X509`.
    property x509 : WorkloadIdentityPrivateCa | Nil

    # The IAM-managed signing key of the signer. Set when `SignerType` is `JWT`.
    property jwt : WorkloadIdentityJwtSignerConfiguration | Nil

    def initialize(
      @x509 : WorkloadIdentityPrivateCa | Nil = nil,
      @jwt : WorkloadIdentityJwtSignerConfiguration | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @x509
        params.concat(value.to_query_params("#{prefix}X509."))
      end

      if value = @jwt
        params.concat(value.to_query_params("#{prefix}Jwt."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        x509: node.xpath_node("*[local-name()='X509']").try { |n| WorkloadIdentityPrivateCa.from_xml(n) },
        jwt: node.xpath_node("*[local-name()='Jwt']").try { |n| WorkloadIdentityJwtSignerConfiguration.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @x509
        value.validate!
      end

      if value = @jwt
        value.validate!
      end
    end

    def_equals_and_hash(@x509, @jwt)
  end
end
