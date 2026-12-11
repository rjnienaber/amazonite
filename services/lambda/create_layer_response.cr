private alias AL = Amazonite::Lambda
private alias Core = Amazonite::Core

module Amazonite::Lambda
  class CreateLayerResponse
    include JSON::Serializable

    # The name of the layer.
    @[JSON::Field(key: "LayerName")]
    property layer_name : String | Nil

    # The ARN of the layer.
    @[JSON::Field(key: "LayerArn")]
    property layer_arn : String | Nil

    # The description of the layer.
    @[JSON::Field(key: "Description")]
    property description : String | Nil

    # The current state of the layer. Possible values are `Pending`, `Active`, `Failed`, and
    # `Deleting`.
    @[JSON::Field(key: "State", converter: AL::LayerState)]
    property state : LayerState | Nil

    # The date and time that the layer was last modified.
    @[JSON::Field(key: "LastModified")]
    property last_modified : String | Nil

    # The reason for the layer's current state. You get this value only when `State` is `Failed`.
    @[JSON::Field(key: "StateReason")]
    property state_reason : String | Nil

    # The reason code for the layer's current state. You get this value only when `State` is `Failed`.
    @[JSON::Field(key: "StateReasonCode", converter: AL::LayerStateReasonCode)]
    property state_reason_code : LayerStateReasonCode | Nil

    # The status of the last update to the layer. CreateLayer doesn't return this value.
    @[JSON::Field(key: "LastUpdateStatus", converter: AL::LastUpdateStatus)]
    property last_update_status : LastUpdateStatus | Nil

    # The reason for the last update to the layer. You get this value only when `LastUpdateStatus` is
    # `Failed`.
    @[JSON::Field(key: "LastUpdateStatusReason")]
    property last_update_status_reason : String | Nil

    # The reason code for the last update to the layer. You get this value only when
    # `LastUpdateStatus` is `Failed`.
    @[JSON::Field(key: "LastUpdateStatusReasonCode", converter: AL::LayerLastUpdateStatusReasonCode)]
    property last_update_status_reason_code : LayerLastUpdateStatusReasonCode | Nil

    def initialize(
      @layer_name : String | Nil = nil,
      @layer_arn : String | Nil = nil,
      @description : String | Nil = nil,
      @state : LayerState | Nil = nil,
      @last_modified : String | Nil = nil,
      @state_reason : String | Nil = nil,
      @state_reason_code : LayerStateReasonCode | Nil = nil,
      @last_update_status : LastUpdateStatus | Nil = nil,
      @last_update_status_reason : String | Nil = nil,
      @last_update_status_reason_code : LayerLastUpdateStatusReasonCode | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @layer_name
        raise Core::ValidationError.new("LayerName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("LayerName length must be <= 140") if value.size > 140
        raise Core::ValidationError.new("LayerName does not match the required pattern") unless value.matches?(Regex.new("^(arn:(aws[a-zA-Z-]*)?:lambda:(eusc-)?[a-z]{2}((-gov)|(-iso([a-z]?)))?-[a-z]+-\\d{1}:\\d{12}:layer:[a-zA-Z0-9-_]+)|[a-zA-Z0-9-_]+$"))
      end

      if value = @layer_arn
        raise Core::ValidationError.new("LayerArn length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("LayerArn length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("LayerArn does not match the required pattern") unless value.matches?(Regex.new("^arn:(aws[a-zA-Z-]*)?:lambda:(eusc-)?[a-z]{2}((-gov)|(-iso([a-z]?)))?-[a-z]+-\\d{1}:\\d{12}:layer:[a-zA-Z0-9-_]+$"))
      end

      if value = @description
        raise Core::ValidationError.new("Description length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("Description length must be <= 256") if value.size > 256
      end

      if value = @last_modified
        raise Core::ValidationError.new("LastModified length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("LastModified length must be <= 100") if value.size > 100
        raise Core::ValidationError.new("LastModified does not match the required pattern") unless value.matches?(Regex.new("^.*$"))
      end
    end

    def_equals_and_hash(@layer_name, @layer_arn, @description, @state, @last_modified, @state_reason, @state_reason_code, @last_update_status, @last_update_status_reason, @last_update_status_reason_code)
  end
end
