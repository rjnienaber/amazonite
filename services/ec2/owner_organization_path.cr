private alias Core = Amazonite::Core

module Amazonite::EC2
  # The organization path of the account that owns an AMI, as it was when the AMI was created.
  class OwnerOrganizationPath
    # The organization path, in the format of the `aws:PrincipalOrgPaths` condition key. The path
    # starts with the organization ID and the root ID, followed by the organizational units (OUs) from
    # the root down to the account's parent, for example `o-123/r-xxx/ou-def/ou-abc/`.
    property path : String | Nil

    def initialize(
      @path : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @path
        params << {"#{prefix}Path", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        path: Core::XMLValue.string(node.xpath_node("*[local-name()='path']")),
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@path)
  end
end
