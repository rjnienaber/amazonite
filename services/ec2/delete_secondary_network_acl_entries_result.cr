private alias Core = Amazonite::Core

module Amazonite::EC2
  class DeleteSecondaryNetworkAclEntriesResult
    # Information about the entries that were deleted.
    property secondary_network_acl_entries : Array(SecondaryNetworkAclEntry) | Nil

    def initialize(
      @secondary_network_acl_entries : Array(SecondaryNetworkAclEntry) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      (@secondary_network_acl_entries || [] of SecondaryNetworkAclEntry).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}SecondaryNetworkAclEntrySet.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        secondary_network_acl_entries: node.xpath_nodes("*[local-name()='secondaryNetworkAclEntrySet']/*[local-name()='item']").map { |n| SecondaryNetworkAclEntry.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @secondary_network_acl_entries
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@secondary_network_acl_entries)
  end
end
