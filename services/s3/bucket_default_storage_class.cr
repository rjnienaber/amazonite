private alias AS = Amazonite::S3

module Amazonite::S3
  enum BucketDefaultStorageClass
    Standard
    IntelligentTiering

    def self.to_json(e : BucketDefaultStorageClass, json : JSON::Builder) : Nil
      value = case e
              when AS::BucketDefaultStorageClass::Standard           then "STANDARD"
              when AS::BucketDefaultStorageClass::IntelligentTiering then "INTELLIGENT_TIERING"
              else
                raise Exception.new("unknown enum value for 'BucketDefaultStorageClass' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AS::BucketDefaultStorageClass
      value = pull.read_string
      case value
      when "STANDARD"            then AS::BucketDefaultStorageClass::Standard
      when "INTELLIGENT_TIERING" then AS::BucketDefaultStorageClass::IntelligentTiering
      else
        raise Exception.new("unknown enum value for 'BucketDefaultStorageClass' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AS::BucketDefaultStorageClass::Standard           then "STANDARD"
      when AS::BucketDefaultStorageClass::IntelligentTiering then "INTELLIGENT_TIERING"
      else
        raise Exception.new("unknown enum value for 'BucketDefaultStorageClass' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AS::BucketDefaultStorageClass?
      case key
      when "STANDARD"            then AS::BucketDefaultStorageClass::Standard
      when "INTELLIGENT_TIERING" then AS::BucketDefaultStorageClass::IntelligentTiering
      else
        nil
      end
    end
  end
end
