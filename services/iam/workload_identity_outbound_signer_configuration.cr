private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains the certificate authority of an X.509 outbound signer, as you specify it on the
  # [CreateWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_CreateWorkloadIdentityProviderOutboundSigner.html),
  # [UpdateWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_UpdateWorkloadIdentityProviderOutboundSigner.html)
  # and
  # [DeleteWorkloadIdentityProviderOutboundSigner](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityProviderOutboundSigner.html)
  # operations.
  #
  # This data type is a union, and `X509` is its only member. There is no JWT member, because IAM
  # manages JWT signing keys itself.
  class WorkloadIdentityOutboundSignerConfiguration
    # The Amazon Web Services Private CA certificate authority of the X.509 signer.
    property x509 : WorkloadIdentityPrivateCa | Nil

    def initialize(
      @x509 : WorkloadIdentityPrivateCa | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @x509
        params.concat(value.to_query_params("#{prefix}X509."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        x509: node.xpath_node("*[local-name()='X509']").try { |n| WorkloadIdentityPrivateCa.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @x509
        value.validate!
      end
    end

    def_equals_and_hash(@x509)
  end
end
