private alias Core = Amazonite::Core

module Amazonite::EC2
  class DescribeSecondaryNetworkAclEntriesResult
    # Information about the secondary network ACL entries.
    property secondary_network_acl_entries : Array(SecondaryNetworkAclEntry) | Nil

    # The token to use to retrieve the next page of results. This value is `null` when there are no
    # more results to return.
    property next_token : String | Nil

    def initialize(
      @secondary_network_acl_entries : Array(SecondaryNetworkAclEntry) | Nil = nil,
      @next_token : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      (@secondary_network_acl_entries || [] of SecondaryNetworkAclEntry).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}SecondaryNetworkAclEntrySet.#{i}."))
      end

      if value = @next_token
        params << {"#{prefix}NextToken", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        secondary_network_acl_entries: node.xpath_nodes("*[local-name()='secondaryNetworkAclEntrySet']/*[local-name()='item']").map { |n| SecondaryNetworkAclEntry.from_xml(n) },
        next_token: Core::XMLValue.string(node.xpath_node("*[local-name()='nextToken']")),
      )
    end

    def validate! : Nil
      if value = @secondary_network_acl_entries
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@secondary_network_acl_entries, @next_token)
  end
end
