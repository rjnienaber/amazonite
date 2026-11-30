private alias Core = Amazonite::Core

module Amazonite::EC2
  class DescribeSecondaryNetworkAclAssociationsResult
    # Information about the secondary network ACL associations.
    property secondary_network_acl_associations : Array(SecondaryNetworkAclAssociation) | Nil

    # The token to use to retrieve the next page of results. This value is `null` when there are no
    # more results to return.
    property next_token : String | Nil

    def initialize(
      @secondary_network_acl_associations : Array(SecondaryNetworkAclAssociation) | Nil = nil,
      @next_token : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      (@secondary_network_acl_associations || [] of SecondaryNetworkAclAssociation).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}SecondaryNetworkAclAssociationSet.#{i}."))
      end

      if value = @next_token
        params << {"#{prefix}NextToken", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        secondary_network_acl_associations: node.xpath_nodes("*[local-name()='secondaryNetworkAclAssociationSet']/*[local-name()='item']").map { |n| SecondaryNetworkAclAssociation.from_xml(n) },
        next_token: Core::XMLValue.string(node.xpath_node("*[local-name()='nextToken']")),
      )
    end

    def validate! : Nil
      if value = @secondary_network_acl_associations
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@secondary_network_acl_associations, @next_token)
  end
end
