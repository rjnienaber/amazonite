private alias AS = Amazonite::S3

module Amazonite::S3
  enum MultipartUploadStatus
    InProgress
    Completed

    def self.to_json(e : MultipartUploadStatus, json : JSON::Builder) : Nil
      value = case e
              when AS::MultipartUploadStatus::InProgress then "IN_PROGRESS"
              when AS::MultipartUploadStatus::Completed  then "COMPLETED"
              else
                raise Exception.new("unknown enum value for 'MultipartUploadStatus' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AS::MultipartUploadStatus
      value = pull.read_string
      case value
      when "IN_PROGRESS" then AS::MultipartUploadStatus::InProgress
      when "COMPLETED"   then AS::MultipartUploadStatus::Completed
      else
        raise Exception.new("unknown enum value for 'MultipartUploadStatus' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AS::MultipartUploadStatus::InProgress then "IN_PROGRESS"
      when AS::MultipartUploadStatus::Completed  then "COMPLETED"
      else
        raise Exception.new("unknown enum value for 'MultipartUploadStatus' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AS::MultipartUploadStatus?
      case key
      when "IN_PROGRESS" then AS::MultipartUploadStatus::InProgress
      when "COMPLETED"   then AS::MultipartUploadStatus::Completed
      else
        nil
      end
    end
  end
end
