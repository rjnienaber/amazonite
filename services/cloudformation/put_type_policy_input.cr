private alias ACF = Amazonite::CloudFormation
private alias Core = Amazonite::Core

module Amazonite::CloudFormation
  class PutTypePolicyInput
    # The kind of extension. The only supported value is `RESOURCE`.
    property type : RegistryType

    # The name of the private resource type to share, for example `MyOrg::Storage::Bucket`. The
    # resource type must be registered in the management account in the current Region and must not be
    # deprecated.
    property type_name : String

    # The type policy document, in JSON format, that specifies which accounts in your organization can
    # use the resource type. The document can be up to 8,192 characters.
    #
    # Each statement's `Resource` must be exactly the unversioned ARN of the resource type, for
    # example `arn:aws:cloudformation:us-east-1:123456789012:type/resource/MyOrg-Storage-Bucket`, with
    # no version ID and no trailing wildcard. For the full list of policy requirements, see
    # PutTypePolicy.
    property policy_document : String

    def initialize(
      @type : RegistryType,
      @type_name : String,
      @policy_document : String,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      params << {"#{prefix}Type", @type.to_json_object_key}

      params << {"#{prefix}TypeName", @type_name}

      params << {"#{prefix}PolicyDocument", @policy_document}
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        type: ((n = node.xpath_node("*[local-name()='Type']")) ? ACF::RegistryType.from_json_object_key?(n.content) : nil).not_nil!,
        type_name: Core::XMLValue.string(node.xpath_node("*[local-name()='TypeName']")).not_nil!,
        policy_document: Core::XMLValue.string(node.xpath_node("*[local-name()='PolicyDocument']")).not_nil!,
      )
    end

    def validate! : Nil
      if value = @type_name
        raise Core::ValidationError.new("TypeName length must be >= 10") if value.size < 10
        raise Core::ValidationError.new("TypeName length must be <= 204") if value.size > 204
        raise Core::ValidationError.new("TypeName does not match the required pattern") unless value.matches?(Regex.new("^[A-Za-z0-9]{2,64}::[A-Za-z0-9]{2,64}::[A-Za-z0-9]{2,64}(::MODULE){0,1}$"))
      end

      if value = @policy_document
        raise Core::ValidationError.new("PolicyDocument length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("PolicyDocument length must be <= 8192") if value.size > 8192
      end
    end

    def_equals_and_hash(@type, @type_name, @policy_document)
  end
end
