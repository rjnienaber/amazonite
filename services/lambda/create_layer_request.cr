private alias Core = Amazonite::Core

module Amazonite::Lambda
  class CreateLayerRequest
    include JSON::Serializable

    # The name or Amazon Resource Name (ARN) of the layer. If you specify only the layer name, it is
    # limited to 140 characters in length.
    @[JSON::Field(key: "LayerName")]
    property layer_name : String

    # A description of the layer.
    @[JSON::Field(key: "Description")]
    property description : String | Nil

    # A list of tags to apply to the layer.
    @[JSON::Field(key: "Tags")]
    property tags : Hash(String, String) | Nil

    def initialize(
      @layer_name : String,
      @description : String | Nil = nil,
      @tags : Hash(String, String) | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @layer_name
        raise Core::ValidationError.new("LayerName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("LayerName length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("LayerName does not match the required pattern") unless value.matches?(Regex.new("^(arn:(aws[a-zA-Z-]*)?:lambda:(eusc-)?[a-z]{2}((-gov)|(-iso([a-z]?)))?-[a-z]+-\\d{1}:\\d{12}:layer:[a-zA-Z0-9-_]{1,140}|[a-zA-Z0-9-_]{1,140})$"))
      end

      if value = @description
        raise Core::ValidationError.new("Description length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("Description length must be <= 256") if value.size > 256
      end
    end

    def_equals_and_hash(@layer_name, @description, @tags)
  end
end
