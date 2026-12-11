private alias Core = Amazonite::Core

module Amazonite::CloudFormation
  class GetTypePolicyOutput
    # The type policy document, in JSON format. CloudFormation returns the policy in a normalized
    # form, so key order and whitespace might differ from the document that you specified in
    # PutTypePolicy.
    property policy_document : String | Nil

    # The ID of the organization in Organizations that the type policy applies to.
    property organization_id : String | Nil

    # The ID of the Amazon Web Services account that owns the resource type and the type policy. This
    # is the management account of the organization.
    property owner_account_id : String | Nil

    # The date and time when the type policy was created or last updated.
    property updated_at : Time | Nil

    def initialize(
      @policy_document : String | Nil = nil,
      @organization_id : String | Nil = nil,
      @owner_account_id : String | Nil = nil,
      @updated_at : Time | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @policy_document
        params << {"#{prefix}PolicyDocument", value}
      end

      if value = @organization_id
        params << {"#{prefix}OrganizationId", value}
      end

      if value = @owner_account_id
        params << {"#{prefix}OwnerAccountId", value}
      end

      if value = @updated_at
        params << {"#{prefix}UpdatedAt", Core::QueryValue.time(value)}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        policy_document: Core::XMLValue.string(node.xpath_node("*[local-name()='PolicyDocument']")),
        organization_id: Core::XMLValue.string(node.xpath_node("*[local-name()='OrganizationId']")),
        owner_account_id: Core::XMLValue.string(node.xpath_node("*[local-name()='OwnerAccountId']")),
        updated_at: Core::XMLValue.time(node.xpath_node("*[local-name()='UpdatedAt']")),
      )
    end

    def validate! : Nil
      if value = @policy_document
        raise Core::ValidationError.new("PolicyDocument length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("PolicyDocument length must be <= 8192") if value.size > 8192
      end

      if value = @organization_id
        raise Core::ValidationError.new("OrganizationId length must be >= 12") if value.size < 12
        raise Core::ValidationError.new("OrganizationId length must be <= 34") if value.size > 34
        raise Core::ValidationError.new("OrganizationId does not match the required pattern") unless value.matches?(Regex.new("^o-[a-z0-9]{10,32}$"))
      end

      if value = @owner_account_id
        raise Core::ValidationError.new("OwnerAccountId length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("OwnerAccountId length must be <= 12") if value.size > 12
      end
    end

    def_equals_and_hash(@policy_document, @organization_id, @owner_account_id, @updated_at)
  end
end
