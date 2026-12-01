private alias AEC = Amazonite::EC2

module Amazonite::EC2
  enum ReplicationDataState
    InSync
    OutOfSync
    CatchingUp
    InsufficientData

    def self.to_json(e : ReplicationDataState, json : JSON::Builder) : Nil
      value = case e
              when AEC::ReplicationDataState::InSync           then "in-sync"
              when AEC::ReplicationDataState::OutOfSync        then "out-of-sync"
              when AEC::ReplicationDataState::CatchingUp       then "catching-up"
              when AEC::ReplicationDataState::InsufficientData then "insufficient-data"
              else
                raise Exception.new("unknown enum value for 'ReplicationDataState' when serializing to json: '#{e}'")
              end
      json.string(value)
    end

    def self.from_json(pull : JSON::PullParser) : AEC::ReplicationDataState
      value = pull.read_string
      case value
      when "in-sync"           then AEC::ReplicationDataState::InSync
      when "out-of-sync"       then AEC::ReplicationDataState::OutOfSync
      when "catching-up"       then AEC::ReplicationDataState::CatchingUp
      when "insufficient-data" then AEC::ReplicationDataState::InsufficientData
      else
        raise Exception.new("unknown enum value for 'ReplicationDataState' when deserializing from json: '#{value}'")
      end
    end

    def to_json_object_key : String
      case self
      when AEC::ReplicationDataState::InSync           then "in-sync"
      when AEC::ReplicationDataState::OutOfSync        then "out-of-sync"
      when AEC::ReplicationDataState::CatchingUp       then "catching-up"
      when AEC::ReplicationDataState::InsufficientData then "insufficient-data"
      else
        raise Exception.new("unknown enum value for 'ReplicationDataState' when serializing to json: '#{self}'")
      end
    end

    def self.from_json_object_key?(key : String) : AEC::ReplicationDataState?
      case key
      when "in-sync"           then AEC::ReplicationDataState::InSync
      when "out-of-sync"       then AEC::ReplicationDataState::OutOfSync
      when "catching-up"       then AEC::ReplicationDataState::CatchingUp
      when "insufficient-data" then AEC::ReplicationDataState::InsufficientData
      else
        nil
      end
    end
  end
end
