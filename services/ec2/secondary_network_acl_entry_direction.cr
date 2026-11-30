private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum SecondaryNetworkAclEntryDirection
    Ingress
    Egress

    def self.to_json(e : SecondaryNetworkAclEntryDirection, json : JSON::Builder) : Nil
      value = case e
              when AEC::SecondaryNetworkAclEntryDirection::Ingress then "ingress"
              when AEC::SecondaryNetworkAclEntryDirection::Egress  then "egress"
              else
                raise Exception.new("unknown enum value for 'SecondaryNetworkAclEntryDirection' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::SecondaryNetworkAclEntryDirection
      value = pull.read_string
      case value
      when "ingress" then AEC::SecondaryNetworkAclEntryDirection::Ingress
      when "egress"  then AEC::SecondaryNetworkAclEntryDirection::Egress
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclEntryDirection' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::SecondaryNetworkAclEntryDirection::Ingress then "ingress"
      when AEC::SecondaryNetworkAclEntryDirection::Egress  then "egress"
      else
        raise Exception.new("unknown enum value for 'SecondaryNetworkAclEntryDirection' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::SecondaryNetworkAclEntryDirection?
      case key
      when "ingress" then AEC::SecondaryNetworkAclEntryDirection::Ingress
      when "egress"  then AEC::SecondaryNetworkAclEntryDirection::Egress
      else
        nil
      end
    end
  end
end
