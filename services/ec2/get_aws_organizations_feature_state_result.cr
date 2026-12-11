private alias AEC = Amazonite::EC2

module Amazonite::EC2
  class GetAwsOrganizationsFeatureStateResult
    # The feature whose state is returned.
    property feature : AwsOrganizationsFeature | Nil

    # The state of the feature in the specified Amazon Web Services Region.
    property state : AwsOrganizationsFeatureStateValue | Nil

    def initialize(
      @feature : AwsOrganizationsFeature | Nil = nil,
      @state : AwsOrganizationsFeatureStateValue | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @feature
        params << {"#{prefix}Feature", value.to_json_object_key}
      end

      if value = @state
        params << {"#{prefix}State", value.to_json_object_key}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        feature: (n = node.xpath_node("*[local-name()='feature']")) ? AEC::AwsOrganizationsFeature.from_json_object_key?(n.content) : nil,
        state: (n = node.xpath_node("*[local-name()='state']")) ? AEC::AwsOrganizationsFeatureStateValue.from_json_object_key?(n.content) : nil,
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@feature, @state)
  end
end
