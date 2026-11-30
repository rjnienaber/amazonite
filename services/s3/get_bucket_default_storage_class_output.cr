private alias Core = Amazonite::Core

module Amazonite::S3
  class GetBucketDefaultStorageClassOutput
    # The configuration that specifies the default storage class of the general purpose bucket.
    property default_storage_class_configuration : DefaultStorageClassConfiguration | Nil

    def initialize(
      @default_storage_class_configuration : DefaultStorageClassConfiguration | Nil = nil,
    )
    end

    # `root` is the element this shape is serialized under, which restXml
    # takes from the member binding it as the request payload rather than
    # from the shape's own name - they differ often enough (S3 sends a
    # CompletedMultipartUpload as <CompleteMultipartUpload>) that the caller
    # has to supply it.
    def to_xml(root : String) : String
      XML.build(indent: nil) do |xml|
        xml.element(root) { build_xml(xml) }
      end
    end

    def build_xml(xml : XML::Builder) : Nil
    end

    def self.from_xml(node : XML::Node) : self
      new(
      )
    end

    def validate! : Nil
      if value = @default_storage_class_configuration
        value.validate!
      end
    end

    def_equals_and_hash(@default_storage_class_configuration)
  end
end
