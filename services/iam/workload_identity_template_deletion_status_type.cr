private alias AI = Amazonite::Iam

module Amazonite::Iam
  # Contains the status of a workload identity template deletion, returned as `Status` by the
  # [DeleteWorkloadIdentityTemplate](https://docs.aws.amazon.com/IAM/latest/APIReference/API_DeleteWorkloadIdentityTemplate.html)
  # operation.
  #
  # The deletion is synchronous, so `SUCCEEDED` is the only value a response can carry.
  enum WorkloadIdentityTemplateDeletionStatusType
    Succeeded

    def self.to_json(e : WorkloadIdentityTemplateDeletionStatusType, json : JSON::Builder) : Nil
      value = case e
              when AI::WorkloadIdentityTemplateDeletionStatusType::Succeeded then "SUCCEEDED"
              else
                raise Exception.new("unknown enum value for 'WorkloadIdentityTemplateDeletionStatusType' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AI::WorkloadIdentityTemplateDeletionStatusType
      value = pull.read_string
      case value
      when "SUCCEEDED" then AI::WorkloadIdentityTemplateDeletionStatusType::Succeeded
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityTemplateDeletionStatusType' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AI::WorkloadIdentityTemplateDeletionStatusType::Succeeded then "SUCCEEDED"
      else
        raise Exception.new("unknown enum value for 'WorkloadIdentityTemplateDeletionStatusType' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AI::WorkloadIdentityTemplateDeletionStatusType?
      case key
      when "SUCCEEDED" then AI::WorkloadIdentityTemplateDeletionStatusType::Succeeded
      else
        nil
      end
    end
  end
end
