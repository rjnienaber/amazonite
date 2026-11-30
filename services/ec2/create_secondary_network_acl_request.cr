private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  class CreateSecondaryNetworkAclRequest
    # The address family of the secondary network ACL.
    property address_type : SecondaryNetworkAclAddressType | Nil

    # Unique, case-sensitive identifier that you provide to ensure the idempotency of the request. For
    # more information, see [Ensure
    # Idempotency](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    property client_token : String | Nil

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The ID of the secondary network in which to create the secondary network ACL.
    property secondary_network_id : String

    # The tags to assign to the secondary network ACL.
    property tag_specifications : Array(TagSpecification) | Nil

    def initialize(
      @secondary_network_id : String,
      @address_type : SecondaryNetworkAclAddressType | Nil = nil,
      @client_token : String | Nil = nil,
      @dry_run : Bool | Nil = nil,
      @tag_specifications : Array(TagSpecification) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @address_type
        params << {"#{prefix}AddressType", value.to_json_object_key}
      end

      if value = @client_token
        params << {"#{prefix}ClientToken", value}
      end

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      params << {"#{prefix}SecondaryNetworkId", @secondary_network_id}

      (@tag_specifications || [] of TagSpecification).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TagSpecification.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        address_type: (n = node.xpath_node("*[local-name()='AddressType']")) ? AEC::SecondaryNetworkAclAddressType.from_json_object_key?(n.content) : nil,
        client_token: Core::XMLValue.string(node.xpath_node("*[local-name()='ClientToken']")),
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        secondary_network_id: Core::XMLValue.string(node.xpath_node("*[local-name()='SecondaryNetworkId']")).not_nil!,
        tag_specifications: node.xpath_nodes("*[local-name()='TagSpecification']/*[local-name()='item']").map { |n| TagSpecification.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @tag_specifications
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@address_type, @client_token, @dry_run, @secondary_network_id, @tag_specifications)
  end
end
