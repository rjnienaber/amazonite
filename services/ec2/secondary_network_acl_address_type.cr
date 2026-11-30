private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum SecondaryNetworkAclAddressType
    Ipv4
    Ipv6

    def self.to_json(e : SecondaryNetworkAclAddressType, json : JSON::Builder) : Nil
      value = case e
              when AEC::SecondaryNetworkAclAddressType::Ipv4 then "ipv4"
              when AEC::SecondaryNetworkAclAddressType::Ipv6 then "ipv6"
              else
                raise Exception.new("unknown enum value for 'SecondaryNetworkAclAddressType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::SecondaryNetworkAclAddressType
      value = pull.read_string
      case value
      when "ipv4" then AEC::SecondaryNetworkAclAddressType::Ipv4
      when "ipv6" then AEC::SecondaryNetworkAclAddressType::Ipv6
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclAddressType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::SecondaryNetworkAclAddressType::Ipv4 then "ipv4"
      when AEC::SecondaryNetworkAclAddressType::Ipv6 then "ipv6"
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclAddressType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::SecondaryNetworkAclAddressType?
      case key
      when "ipv4" then AEC::SecondaryNetworkAclAddressType::Ipv4
      when "ipv6" then AEC::SecondaryNetworkAclAddressType::Ipv6
      else
        nil
      end
    end
  end
end
