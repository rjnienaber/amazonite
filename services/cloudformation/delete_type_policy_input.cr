private alias ACF = Amazonite::CloudFormation
private alias Core = Amazonite::Core

module Amazonite::CloudFormation
  class DeleteTypePolicyInput
    # The kind of extension. The only supported value is `RESOURCE`.
    property type : RegistryType

    # The name of the private resource type whose type policy you want to delete, for example
    # `MyOrg::Storage::Bucket`.
    property type_name : String

    def initialize(
      @type : RegistryType,
      @type_name : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}Type", @type.to_json_object_key}

      params << {"#{prefix}TypeName", @type_name}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        type: ((n = node.xpath_node("*[local-name()='Type']")) ? ACF::RegistryType.from_json_object_key?(n.content) : nil).not_nil!,
        type_name: Core::XMLValue.string(node.xpath_node("*[local-name()='TypeName']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @type_name
        raise Core::ValidationError.new("TypeName length must be >= 10") if value.size < 10
        raise Core::ValidationError.new("TypeName length must be <= 204") if value.size > 204
        raise Core::ValidationError.new("TypeName does not match the required pattern") unless value.matches?(Regex.new("^[A-Za-z0-9]{2,64}::[A-Za-z0-9]{2,64}::[A-Za-z0-9]{2,64}(::MODULE){0,1}$"))
      end
    end

    def_equals_and_hash(@type, @type_name)
  end
end
