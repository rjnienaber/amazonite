private alias AI = Amazonite::Iam

module Amazonite::Iam
  enum WorkloadIdentityOutboundSignerStatusType
    InTransition
    Active
    Validating
    Inactive

    def self.to_json(e : WorkloadIdentityOutboundSignerStatusType, json : JSON::Builder) : Nil
      value = case e
              when AI::WorkloadIdentityOutboundSignerStatusType::InTransition then "IN_TRANSITION"
              when AI::WorkloadIdentityOutboundSignerStatusType::Active       then "ACTIVE"
              when AI::WorkloadIdentityOutboundSignerStatusType::Validating   then "VALIDATING"
              when AI::WorkloadIdentityOutboundSignerStatusType::Inactive     then "INACTIVE"
              else
                raise Exception.new("unknown enum value for 'WorkloadIdentityOutboundSignerStatusType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AI::WorkloadIdentityOutboundSignerStatusType
      value = pull.read_string
      case value
      when "IN_TRANSITION" then AI::WorkloadIdentityOutboundSignerStatusType::InTransition
      when "ACTIVE"        then AI::WorkloadIdentityOutboundSignerStatusType::Active
      when "VALIDATING"    then AI::WorkloadIdentityOutboundSignerStatusType::Validating
      when "INACTIVE"      then AI::WorkloadIdentityOutboundSignerStatusType::Inactive
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityOutboundSignerStatusType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AI::WorkloadIdentityOutboundSignerStatusType::InTransition then "IN_TRANSITION"
      when AI::WorkloadIdentityOutboundSignerStatusType::Active       then "ACTIVE"
      when AI::WorkloadIdentityOutboundSignerStatusType::Validating   then "VALIDATING"
      when AI::WorkloadIdentityOutboundSignerStatusType::Inactive     then "INACTIVE"
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityOutboundSignerStatusType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AI::WorkloadIdentityOutboundSignerStatusType?
      case key
      when "IN_TRANSITION" then AI::WorkloadIdentityOutboundSignerStatusType::InTransition
      when "ACTIVE"        then AI::WorkloadIdentityOutboundSignerStatusType::Active
      when "VALIDATING"    then AI::WorkloadIdentityOutboundSignerStatusType::Validating
      when "INACTIVE"      then AI::WorkloadIdentityOutboundSignerStatusType::Inactive
      else
        nil
      end
    end
  end
end
