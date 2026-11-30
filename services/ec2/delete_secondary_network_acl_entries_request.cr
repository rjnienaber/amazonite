private alias Core = Amazonite::Core

module Amazonite::EC2
  class DeleteSecondaryNetworkAclEntriesRequest
    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The entries to delete. Each entry must exist in the secondary network ACL.
    property entries : Array(SecondaryNetworkAclEntryKeyRequest) | Nil

    # The ID of the secondary network ACL.
    property secondary_network_acl_id : String

    def initialize(
      @secondary_network_acl_id : String,
      @dry_run : Bool | Nil = nil,
      @entries : Array(SecondaryNetworkAclEntryKeyRequest) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      (@entries || [] of SecondaryNetworkAclEntryKeyRequest).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Entry.#{i}."))
      end

      params << {"#{prefix}SecondaryNetworkAclId", @secondary_network_acl_id}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        entries: node.xpath_nodes("*[local-name()='Entry']/*[local-name()='item']").map { |n| SecondaryNetworkAclEntryKeyRequest.from_xml(n) },
        secondary_network_acl_id: Core::XMLValue.string(node.xpath_node("*[local-name()='SecondaryNetworkAclId']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @entries
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@dry_run, @entries, @secondary_network_acl_id)
  end
end
