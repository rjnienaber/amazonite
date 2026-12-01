private alias AS = Amazonite::Sts

module Amazonite::Sts
  enum InvalidAttestationDocumentReason
    ProviderNotFound
    CannotParse
    DuplicateKey
    InvalidKey
    InvalidValue
    TooLarge
    UnexpectedAttestation
    UnresolvedTemplateVariable

    def self.to_json(e : InvalidAttestationDocumentReason, json : JSON::Builder) : Nil
      value = case e
              when AS::InvalidAttestationDocumentReason::ProviderNotFound           then "providerNotFound"
              when AS::InvalidAttestationDocumentReason::CannotParse                then "cannotParse"
              when AS::InvalidAttestationDocumentReason::DuplicateKey               then "duplicateKey"
              when AS::InvalidAttestationDocumentReason::InvalidKey                 then "invalidKey"
              when AS::InvalidAttestationDocumentReason::InvalidValue               then "invalidValue"
              when AS::InvalidAttestationDocumentReason::TooLarge                   then "tooLarge"
              when AS::InvalidAttestationDocumentReason::UnexpectedAttestation      then "unexpectedAttestation"
              when AS::InvalidAttestationDocumentReason::UnresolvedTemplateVariable then "unresolvedTemplateVariable"
              else
                raise Exception.new("unknown enum value for 'InvalidAttestationDocumentReason' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AS::InvalidAttestationDocumentReason
      value = pull.read_string
      case value
      when "providerNotFound"           then AS::InvalidAttestationDocumentReason::ProviderNotFound
      when "cannotParse"                then AS::InvalidAttestationDocumentReason::CannotParse
      when "duplicateKey"               then AS::InvalidAttestationDocumentReason::DuplicateKey
      when "invalidKey"                 then AS::InvalidAttestationDocumentReason::InvalidKey
      when "invalidValue"               then AS::InvalidAttestationDocumentReason::InvalidValue
      when "tooLarge"                   then AS::InvalidAttestationDocumentReason::TooLarge
      when "unexpectedAttestation"      then AS::InvalidAttestationDocumentReason::UnexpectedAttestation
      when "unresolvedTemplateVariable" then AS::InvalidAttestationDocumentReason::UnresolvedTemplateVariable
      else
        raise Exception.new("unknown enum value for 'InvalidAttestationDocumentReason' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AS::InvalidAttestationDocumentReason::ProviderNotFound           then "providerNotFound"
      when AS::InvalidAttestationDocumentReason::CannotParse                then "cannotParse"
      when AS::InvalidAttestationDocumentReason::DuplicateKey               then "duplicateKey"
      when AS::InvalidAttestationDocumentReason::InvalidKey                 then "invalidKey"
      when AS::InvalidAttestationDocumentReason::InvalidValue               then "invalidValue"
      when AS::InvalidAttestationDocumentReason::TooLarge                   then "tooLarge"
      when AS::InvalidAttestationDocumentReason::UnexpectedAttestation      then "unexpectedAttestation"
      when AS::InvalidAttestationDocumentReason::UnresolvedTemplateVariable then "unresolvedTemplateVariable"
      else
        raise Exception.new("unknown enum value for 'InvalidAttestationDocumentReason' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AS::InvalidAttestationDocumentReason?
      case key
      when "providerNotFound"           then AS::InvalidAttestationDocumentReason::ProviderNotFound
      when "cannotParse"                then AS::InvalidAttestationDocumentReason::CannotParse
      when "duplicateKey"               then AS::InvalidAttestationDocumentReason::DuplicateKey
      when "invalidKey"                 then AS::InvalidAttestationDocumentReason::InvalidKey
      when "invalidValue"               then AS::InvalidAttestationDocumentReason::InvalidValue
      when "tooLarge"                   then AS::InvalidAttestationDocumentReason::TooLarge
      when "unexpectedAttestation"      then AS::InvalidAttestationDocumentReason::UnexpectedAttestation
      when "unresolvedTemplateVariable" then AS::InvalidAttestationDocumentReason::UnresolvedTemplateVariable
      else
        nil
      end
    end
  end
end
