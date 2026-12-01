private alias AI = Amazonite::Iam

module Amazonite::Iam
  enum WorkloadIdentityOutboundSignerDeletionStatusType
    Succeeded

    def self.to_json(e : WorkloadIdentityOutboundSignerDeletionStatusType, json : JSON::Builder) : Nil
      value = case e
              when AI::WorkloadIdentityOutboundSignerDeletionStatusType::Succeeded then "SUCCEEDED"
              else
                raise Exception.new("unknown enum value for 'WorkloadIdentityOutboundSignerDeletionStatusType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AI::WorkloadIdentityOutboundSignerDeletionStatusType
      value = pull.read_string
      case value
      when "SUCCEEDED" then AI::WorkloadIdentityOutboundSignerDeletionStatusType::Succeeded
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityOutboundSignerDeletionStatusType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AI::WorkloadIdentityOutboundSignerDeletionStatusType::Succeeded then "SUCCEEDED"
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityOutboundSignerDeletionStatusType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AI::WorkloadIdentityOutboundSignerDeletionStatusType?
      case key
      when "SUCCEEDED" then AI::WorkloadIdentityOutboundSignerDeletionStatusType::Succeeded
      else
        nil
      end
    end
  end
end
