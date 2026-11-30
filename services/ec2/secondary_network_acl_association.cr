private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes an association between a secondary network ACL and a secondary subnet.
  class SecondaryNetworkAclAssociation
    # The ID of the association.
    property secondary_network_acl_association_id : String | Nil

    # The Amazon Resource Name (ARN) of the association.
    property secondary_network_acl_association_arn : String | Nil

    # The ID of the secondary network ACL.
    property secondary_network_acl_id : String | Nil

    # The ID of the secondary subnet.
    property secondary_subnet_id : String | Nil

    # The ID of the Amazon Web Services account that owns the association.
    property owner_id : String | Nil

    # The ID of the Availability Zone of the association.
    property availability_zone_id : String | Nil

    # The Availability Zone of the association.
    property availability_zone : String | Nil

    # The state of the association.
    property state : SecondaryNetworkAclAssociationState | Nil

    # The reason for the current state of the association.
    property state_reason : String | Nil

    # The tags assigned to the association.
    property tags : Array(Tag) | Nil

    def initialize(
      @secondary_network_acl_association_id : String | Nil = nil,
      @secondary_network_acl_association_arn : String | Nil = nil,
      @secondary_network_acl_id : String | Nil = nil,
      @secondary_subnet_id : String | Nil = nil,
      @owner_id : String | Nil = nil,
      @availability_zone_id : String | Nil = nil,
      @availability_zone : String | Nil = nil,
      @state : SecondaryNetworkAclAssociationState | Nil = nil,
      @state_reason : String | Nil = nil,
      @tags : Array(Tag) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @secondary_network_acl_association_id
        params << {"#{prefix}SecondaryNetworkAclAssociationId", value}
      end

      if value = @secondary_network_acl_association_arn
        params << {"#{prefix}SecondaryNetworkAclAssociationArn", value}
      end

      if value = @secondary_network_acl_id
        params << {"#{prefix}SecondaryNetworkAclId", value}
      end

      if value = @secondary_subnet_id
        params << {"#{prefix}SecondarySubnetId", value}
      end

      if value = @owner_id
        params << {"#{prefix}OwnerId", value}
      end

      if value = @availability_zone_id
        params << {"#{prefix}AvailabilityZoneId", value}
      end

      if value = @availability_zone
        params << {"#{prefix}AvailabilityZone", value}
      end

      if value = @state
        params << {"#{prefix}State", value.to_json_object_key}
      end

      if value = @state_reason
        params << {"#{prefix}StateReason", value}
      end

      (@tags || [] of Tag).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TagSet.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        secondary_network_acl_association_id: Core::XMLValue.string(node.xpath_node("*[local-name()='secondaryNetworkAclAssociationId']")),
        secondary_network_acl_association_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='secondaryNetworkAclAssociationArn']")),
        secondary_network_acl_id: Core::XMLValue.string(node.xpath_node("*[local-name()='secondaryNetworkAclId']")),
        secondary_subnet_id: Core::XMLValue.string(node.xpath_node("*[local-name()='secondarySubnetId']")),
        owner_id: Core::XMLValue.string(node.xpath_node("*[local-name()='ownerId']")),
        availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='availabilityZoneId']")),
        availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='availabilityZone']")),
        state: (n = node.xpath_node("*[local-name()='state']")) ? AEC::SecondaryNetworkAclAssociationState.from_json_object_key?(n.content) : nil,
        state_reason: Core::XMLValue.string(node.xpath_node("*[local-name()='stateReason']")),
        tags: node.xpath_nodes("*[local-name()='tagSet']/*[local-name()='item']").map { |n| Tag.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @tags
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@secondary_network_acl_association_id, @secondary_network_acl_association_arn, @secondary_network_acl_id, @secondary_subnet_id, @owner_id, @availability_zone_id, @availability_zone, @state, @state_reason, @tags)
  end
end
