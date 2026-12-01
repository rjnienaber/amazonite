private alias Core = Amazonite::Core

module Amazonite::Iam
  # Contains an Amazon Web Services Private CA certificate authority, identified by its ID and its
  # owning account.
  class WorkloadIdentityPrivateCa
    # The certificate authority's ID, which is the last segment of its Amazon Resource Name (ARN), for
    # example `a1b2c3d4-5678-90ab-cdef-EXAMPLE11111`. IAM looks the certificate authority up in the
    # Amazon Web Services Region of the IAM endpoint you call.
    property certificate_authority_id : String

    # The account that owns the certificate authority. You must specify it even when the certificate
    # authority is in your own account.
    property account_id : String

    def initialize(
      @certificate_authority_id : String,
      @account_id : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}CertificateAuthorityId", @certificate_authority_id}

      params << {"#{prefix}AccountId", @account_id}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        certificate_authority_id: Core::XMLValue.string(node.xpath_node("*[local-name()='CertificateAuthorityId']")).not_nil!,
        account_id: Core::XMLValue.string(node.xpath_node("*[local-name()='AccountId']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @certificate_authority_id
        raise Core::ValidationError.new("CertificateAuthorityId length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("CertificateAuthorityId length must be <= 256") if value.size > 256
        raise Core::ValidationError.new("CertificateAuthorityId does not match the required pattern") unless value.matches?(Regex.new("^[a-zA-Z0-9_-]+$"))
      end

      if value = @account_id
        raise Core::ValidationError.new("AccountId does not match the required pattern") unless value.matches?(Regex.new("^\\d{12}$"))
      end
    end

    def_equals_and_hash(@certificate_authority_id, @account_id)
  end
end
