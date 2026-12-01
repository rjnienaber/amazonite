private alias AS = Amazonite::Sts

module Amazonite::Sts
  enum InvalidWorkloadIdentityConfigurationReason
    UnrenderableTemplate
    IdentifierTooLarge
    CaseOnlyDuplicateTagKeys
    UnsupportedTagKeyCharacters

    def self.to_json(e : InvalidWorkloadIdentityConfigurationReason, json : JSON::Builder) : Nil
      value = case e
              when AS::InvalidWorkloadIdentityConfigurationReason::UnrenderableTemplate        then "unrenderableTemplate"
              when AS::InvalidWorkloadIdentityConfigurationReason::IdentifierTooLarge          then "identifierTooLarge"
              when AS::InvalidWorkloadIdentityConfigurationReason::CaseOnlyDuplicateTagKeys    then "caseOnlyDuplicateTagKeys"
              when AS::InvalidWorkloadIdentityConfigurationReason::UnsupportedTagKeyCharacters then "unsupportedTagKeyCharacters"
              else
                raise Exception.new("unknown enum value for 'InvalidWorkloadIdentityConfigurationReason' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AS::InvalidWorkloadIdentityConfigurationReason
      value = pull.read_string
      case value
      when "unrenderableTemplate"        then AS::InvalidWorkloadIdentityConfigurationReason::UnrenderableTemplate
      when "identifierTooLarge"          then AS::InvalidWorkloadIdentityConfigurationReason::IdentifierTooLarge
      when "caseOnlyDuplicateTagKeys"    then AS::InvalidWorkloadIdentityConfigurationReason::CaseOnlyDuplicateTagKeys
      when "unsupportedTagKeyCharacters" then AS::InvalidWorkloadIdentityConfigurationReason::UnsupportedTagKeyCharacters
      else
        raise Exception.new("unknown enum value for 'InvalidWorkloadIdentityConfigurationReason' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AS::InvalidWorkloadIdentityConfigurationReason::UnrenderableTemplate        then "unrenderableTemplate"
      when AS::InvalidWorkloadIdentityConfigurationReason::IdentifierTooLarge          then "identifierTooLarge"
      when AS::InvalidWorkloadIdentityConfigurationReason::CaseOnlyDuplicateTagKeys    then "caseOnlyDuplicateTagKeys"
      when AS::InvalidWorkloadIdentityConfigurationReason::UnsupportedTagKeyCharacters then "unsupportedTagKeyCharacters"
      else
        raise Exception.new("unknown enum value for 'InvalidWorkloadIdentityConfigurationReason' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AS::InvalidWorkloadIdentityConfigurationReason?
      case key
      when "unrenderableTemplate"        then AS::InvalidWorkloadIdentityConfigurationReason::UnrenderableTemplate
      when "identifierTooLarge"          then AS::InvalidWorkloadIdentityConfigurationReason::IdentifierTooLarge
      when "caseOnlyDuplicateTagKeys"    then AS::InvalidWorkloadIdentityConfigurationReason::CaseOnlyDuplicateTagKeys
      when "unsupportedTagKeyCharacters" then AS::InvalidWorkloadIdentityConfigurationReason::UnsupportedTagKeyCharacters
      else
        nil
      end
    end
  end
end
