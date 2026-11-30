private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  class CreateSecondaryNetworkRequest
    # Unique, case-sensitive identifier that you provide to ensure the idempotency of the request. For
    # more information, see [Ensure
    # Idempotency](https://docs.aws.amazon.com/ec2/latest/devguide/ec2-api-idempotency.html).
    property client_token : String | Nil

    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The IPv4 CIDR block for the secondary network. The allowed size for the CIDR block is between
    # /28 netmask (16 IP addresses) and /12 netmask (1,048,576 IP addresses). Required for `rdma`
    # secondary networks, and not supported for `virtual-edge` secondary networks.
    property ipv_4_cidr_block : String | Nil

    # The type of secondary network. To create a virtual edge network, specify `virtual-edge`.
    property network_type : SecondaryNetworkType

    # The VLAN mode of the secondary network. Required for `virtual-edge` secondary networks, and not
    # supported for `rdma` secondary networks.
    property vlan_mode : SecondaryNetworkVlanMode | Nil

    # The tags to assign to the secondary network.
    property tag_specifications : Array(TagSpecification) | Nil

    # The Availability Zone or Local Zone where you run the secondary network. You must specify either
    # `AvailabilityZone` or `AvailabilityZoneId`, but not both. Supported only for `virtual-edge`
    # secondary networks.
    property availability_zone : String | Nil

    # The ID of the Availability Zone or Local Zone where you run the secondary network. You must
    # specify either `AvailabilityZone` or `AvailabilityZoneId`, but not both. This option is
    # preferred over `AvailabilityZone` because it provides a consistent identifier across Amazon Web
    # Services accounts. Supported only for `virtual-edge` secondary networks.
    property availability_zone_id : String | Nil

    # The default native VLAN ID for the secondary network. Secondary subnets that you create in the
    # secondary network use this VLAN. Valid values are from 1 to 4094. The default is 1. Supported
    # only for `virtual-edge` secondary networks.
    property default_native_vlan : Int32 | Nil

    def initialize(
      @network_type : SecondaryNetworkType,
      @client_token : String | Nil = nil,
      @dry_run : Bool | Nil = nil,
      @ipv_4_cidr_block : String | Nil = nil,
      @vlan_mode : SecondaryNetworkVlanMode | Nil = nil,
      @tag_specifications : Array(TagSpecification) | Nil = nil,
      @availability_zone : String | Nil = nil,
      @availability_zone_id : String | Nil = nil,
      @default_native_vlan : Int32 | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @client_token
        params << {"#{prefix}ClientToken", value}
      end

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      if value = @ipv_4_cidr_block
        params << {"#{prefix}Ipv4CidrBlock", value}
      end

      params << {"#{prefix}NetworkType", @network_type.to_json_object_key}

      if value = @vlan_mode
        params << {"#{prefix}VlanMode", value.to_json_object_key}
      end

      (@tag_specifications || [] of TagSpecification).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TagSpecification.#{i}."))
      end

      if value = @availability_zone
        params << {"#{prefix}AvailabilityZone", value}
      end

      if value = @availability_zone_id
        params << {"#{prefix}AvailabilityZoneId", value}
      end

      if value = @default_native_vlan
        params << {"#{prefix}DefaultNativeVlan", value.to_s}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        client_token: Core::XMLValue.string(node.xpath_node("*[local-name()='ClientToken']")),
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        ipv_4_cidr_block: Core::XMLValue.string(node.xpath_node("*[local-name()='Ipv4CidrBlock']")),
        network_type: ((n = node.xpath_node("*[local-name()='NetworkType']")) ? AEC::SecondaryNetworkType.from_json_object_key?(n.content) : nil).not_nil!,
        vlan_mode: (n = node.xpath_node("*[local-name()='VlanMode']")) ? AEC::SecondaryNetworkVlanMode.from_json_object_key?(n.content) : nil,
        tag_specifications: node.xpath_nodes("*[local-name()='TagSpecification']/*[local-name()='item']").map { |n| TagSpecification.from_xml(n) },
        availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='AvailabilityZone']")),
        availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='AvailabilityZoneId']")),
        default_native_vlan: Core::XMLValue.i32(node.xpath_node("*[local-name()='DefaultNativeVlan']")),
      )
    end

    def validate! : Nil
      if value = @tag_specifications
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@client_token, @dry_run, @ipv_4_cidr_block, @network_type, @vlan_mode, @tag_specifications, @availability_zone, @availability_zone_id, @default_native_vlan)
  end
end
