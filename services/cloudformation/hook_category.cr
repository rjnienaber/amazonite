private alias ACF = Amazonite::CloudFormation

module Amazonite::CloudFormation
  enum HookCategory
    Managed
    Custom

    def self.to_json(e : HookCategory, json : JSON::Builder) : Nil
      value = case e
              when ACF::HookCategory::Managed then "MANAGED"
              when ACF::HookCategory::Custom  then "CUSTOM"
              else
                raise Exception.new("unknown enum value for 'HookCategory' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : ACF::HookCategory
      value = pull.read_string
      case value
      when "MANAGED" then ACF::HookCategory::Managed
      when "CUSTOM"  then ACF::HookCategory::Custom
      else
        raise Exception.new("unknown enum value for 'HookCategory' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when ACF::HookCategory::Managed then "MANAGED"
      when ACF::HookCategory::Custom  then "CUSTOM"
      else
        raise Exception.new("unknown enum value for 'HookCategory' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : ACF::HookCategory?
      case key
      when "MANAGED" then ACF::HookCategory::Managed
      when "CUSTOM"  then ACF::HookCategory::Custom
      else
        nil
      end
    end
  end
end
