private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a secondary interface specification in a launch template.
  class LaunchTemplateInstanceSecondaryInterfaceSpecification
    # Indicates whether the secondary interface is deleted when the instance is terminated.
    #
    # The only supported value for this field is `true`.
    property delete_on_termination : Bool | Nil

    # The device index for the secondary interface attachment.
    property device_index : Int32 | Nil

    # The private IPv4 addresses to assign to the secondary interface.
    #
    # If you specify `privateIpAddresses` you cannot specify `privateIpAddressCount`
    property private_ip_addresses : Array(SecondaryInterfacePrivateIpAddressSpecification) | Nil

    # The number of private IPv4 addresses to assign to the secondary interface.
    #
    # If you specify `privateIpAddressCount` you cannot specify `privateIpAddresses`
    property private_ip_address_count : Int32 | Nil

    # The ID of the secondary subnet.
    property secondary_subnet_id : String | Nil

    # The type of secondary interface.
    property interface_type : SecondaryInterfaceType | Nil

    # The index of the network card.
    property network_card_index : Int32 | Nil

    # The IPv6 addresses to assign to the secondary interface. This value is returned only for
    # secondary interfaces in `virtual-edge` secondary networks.
    property ipv_6_addresses : Array(LaunchTemplateSecondaryInterfaceIpv6Address) | Nil

    # The number of IPv6 addresses to assign to the secondary interface. This value is returned only
    # for secondary interfaces in `virtual-edge` secondary networks.
    property ipv_6_address_count : Int32 | Nil

    # The number of ENA queues to create for the secondary interface. This value is returned only for
    # secondary interfaces in `virtual-edge` secondary networks.
    property ena_queue_count : Int32 | Nil

    # The VLAN mode of the secondary interface. This value is returned only for secondary interfaces
    # in `virtual-edge` secondary networks.
    property vlan_mode : SecondaryInterfaceVlanMode | Nil

    def initialize(
      @delete_on_termination : Bool | Nil = nil,
      @device_index : Int32 | Nil = nil,
      @private_ip_addresses : Array(SecondaryInterfacePrivateIpAddressSpecification) | Nil = nil,
      @private_ip_address_count : Int32 | Nil = nil,
      @secondary_subnet_id : String | Nil = nil,
      @interface_type : SecondaryInterfaceType | Nil = nil,
      @network_card_index : Int32 | Nil = nil,
      @ipv_6_addresses : Array(LaunchTemplateSecondaryInterfaceIpv6Address) | Nil = nil,
      @ipv_6_address_count : Int32 | Nil = nil,
      @ena_queue_count : Int32 | Nil = nil,
      @vlan_mode : SecondaryInterfaceVlanMode | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @delete_on_termination
        params << {"#{prefix}DeleteOnTermination", Core::QueryValue.bool(value)}
      end

      if value = @device_index
        params << {"#{prefix}DeviceIndex", value.to_s}
      end

      (@private_ip_addresses || [] of SecondaryInterfacePrivateIpAddressSpecification).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}PrivateIpAddressesSet.#{i}."))
      end

      if value = @private_ip_address_count
        params << {"#{prefix}PrivateIpAddressCount", value.to_s}
      end

      if value = @secondary_subnet_id
        params << {"#{prefix}SecondarySubnetId", value}
      end

      if value = @interface_type
        params << {"#{prefix}InterfaceType", value.to_json_object_key}
      end

      if value = @network_card_index
        params << {"#{prefix}NetworkCardIndex", value.to_s}
      end

      (@ipv_6_addresses || [] of LaunchTemplateSecondaryInterfaceIpv6Address).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Ipv6AddressSet.#{i}."))
      end

      if value = @ipv_6_address_count
        params << {"#{prefix}Ipv6AddressCount", value.to_s}
      end

      if value = @ena_queue_count
        params << {"#{prefix}EnaQueueCount", value.to_s}
      end

      if value = @vlan_mode
        params << {"#{prefix}VlanMode", value.to_json_object_key}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        delete_on_termination: Core::XMLValue.bool(node.xpath_node("*[local-name()='deleteOnTermination']")),
        device_index: Core::XMLValue.i32(node.xpath_node("*[local-name()='deviceIndex']")),
        private_ip_addresses: node.xpath_nodes("*[local-name()='privateIpAddressesSet']/*[local-name()='item']").map { |n| SecondaryInterfacePrivateIpAddressSpecification.from_xml(n) },
        private_ip_address_count: Core::XMLValue.i32(node.xpath_node("*[local-name()='privateIpAddressCount']")),
        secondary_subnet_id: Core::XMLValue.string(node.xpath_node("*[local-name()='secondarySubnetId']")),
        interface_type: (n = node.xpath_node("*[local-name()='interfaceType']")) ? AEC::SecondaryInterfaceType.from_json_object_key?(n.content) : nil,
        network_card_index: Core::XMLValue.i32(node.xpath_node("*[local-name()='networkCardIndex']")),
        ipv_6_addresses: node.xpath_nodes("*[local-name()='ipv6AddressSet']/*[local-name()='item']").map { |n| LaunchTemplateSecondaryInterfaceIpv6Address.from_xml(n) },
        ipv_6_address_count: Core::XMLValue.i32(node.xpath_node("*[local-name()='ipv6AddressCount']")),
        ena_queue_count: Core::XMLValue.i32(node.xpath_node("*[local-name()='enaQueueCount']")),
        vlan_mode: (n = node.xpath_node("*[local-name()='vlanMode']")) ? AEC::SecondaryInterfaceVlanMode.from_json_object_key?(n.content) : nil,
      )
    end

    def validate! : Nil
      if value = @private_ip_addresses
        value.each(&.validate!)
      end

      if value = @ipv_6_addresses
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@delete_on_termination, @device_index, @private_ip_addresses, @private_ip_address_count, @secondary_subnet_id, @interface_type, @network_card_index, @ipv_6_addresses, @ipv_6_address_count, @ena_queue_count, @vlan_mode)
  end
end
