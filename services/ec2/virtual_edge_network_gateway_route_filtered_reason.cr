private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum VirtualEdgeNetworkGatewayRouteFilteredReason
    RoutePropagationDisabled
    PrefixNotAllowed
    BogonOrMartian
    PrefixLengthExceeded
    PrefixLimitExceeded
    TransitViolation
    Dampened
    AnotherRoutePreferred
    PrivatePrefixRequiresCommunity
    InvalidPrependValue
    InvalidScopeCommunityValue
    InternalError

    def self.to_json(e : VirtualEdgeNetworkGatewayRouteFilteredReason, json : JSON::Builder) : Nil
      value = case e
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::RoutePropagationDisabled       then "route-propagation-disabled"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixNotAllowed               then "prefix-not-allowed"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::BogonOrMartian                 then "bogon-or-martian"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixLengthExceeded           then "prefix-length-exceeded"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixLimitExceeded            then "prefix-limit-exceeded"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::TransitViolation               then "transit-violation"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::Dampened                       then "dampened"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::AnotherRoutePreferred          then "another-route-preferred"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrivatePrefixRequiresCommunity then "private-prefix-requires-community"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InvalidPrependValue            then "invalid-prepend-value"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InvalidScopeCommunityValue     then "invalid-scope-community-value"
              when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InternalError                  then "internal-error"
              else
                raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteFilteredReason' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::VirtualEdgeNetworkGatewayRouteFilteredReason
      value = pull.read_string
      case value
      when "route-propagation-disabled"        then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::RoutePropagationDisabled
      when "prefix-not-allowed"                then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixNotAllowed
      when "bogon-or-martian"                  then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::BogonOrMartian
      when "prefix-length-exceeded"            then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixLengthExceeded
      when "prefix-limit-exceeded"             then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixLimitExceeded
      when "transit-violation"                 then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::TransitViolation
      when "dampened"                          then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::Dampened
      when "another-route-preferred"           then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::AnotherRoutePreferred
      when "private-prefix-requires-community" then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrivatePrefixRequiresCommunity
      when "invalid-prepend-value"             then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InvalidPrependValue
      when "invalid-scope-community-value"     then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InvalidScopeCommunityValue
      when "internal-error"                    then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InternalError
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteFilteredReason' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::RoutePropagationDisabled       then "route-propagation-disabled"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixNotAllowed               then "prefix-not-allowed"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::BogonOrMartian                 then "bogon-or-martian"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixLengthExceeded           then "prefix-length-exceeded"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixLimitExceeded            then "prefix-limit-exceeded"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::TransitViolation               then "transit-violation"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::Dampened                       then "dampened"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::AnotherRoutePreferred          then "another-route-preferred"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrivatePrefixRequiresCommunity then "private-prefix-requires-community"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InvalidPrependValue            then "invalid-prepend-value"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InvalidScopeCommunityValue     then "invalid-scope-community-value"
      when AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InternalError                  then "internal-error"
      else
        raise Exception.new("unknown enum value for 'VirtualEdgeNetworkGatewayRouteFilteredReason' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::VirtualEdgeNetworkGatewayRouteFilteredReason?
      case key
      when "route-propagation-disabled"        then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::RoutePropagationDisabled
      when "prefix-not-allowed"                then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixNotAllowed
      when "bogon-or-martian"                  then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::BogonOrMartian
      when "prefix-length-exceeded"            then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixLengthExceeded
      when "prefix-limit-exceeded"             then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrefixLimitExceeded
      when "transit-violation"                 then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::TransitViolation
      when "dampened"                          then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::Dampened
      when "another-route-preferred"           then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::AnotherRoutePreferred
      when "private-prefix-requires-community" then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::PrivatePrefixRequiresCommunity
      when "invalid-prepend-value"             then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InvalidPrependValue
      when "invalid-scope-community-value"     then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InvalidScopeCommunityValue
      when "internal-error"                    then AEC::VirtualEdgeNetworkGatewayRouteFilteredReason::InternalError
      else
        nil
      end
    end
  end
end
