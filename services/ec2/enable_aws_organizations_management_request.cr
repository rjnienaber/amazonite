private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  class EnableAwsOrganizationsManagementRequest
    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The features to enable in the specified Amazon Web Services Region when you turn on the
    # integration. Features that you pass here need no further enablement in that Region. To enable a
    # feature later in the same Region, use
    # [EnableAwsOrganizationsFeature](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_EnableAwsOrganizationsFeature.html).
    property features : Array(AwsOrganizationsFeature) | Nil

    def initialize(
      @dry_run : Bool | Nil = nil,
      @features : Array(AwsOrganizationsFeature) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      (@features || [] of AwsOrganizationsFeature).each_with_index(1) do |item, i|
        params << {"#{prefix}Feature.#{i}", item.to_json_object_key}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        features: node.xpath_nodes("*[local-name()='Feature']/*[local-name()='item']").compact_map { |n| AEC::AwsOrganizationsFeature.from_json_object_key?(n.content) },
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@dry_run, @features)
  end
end
