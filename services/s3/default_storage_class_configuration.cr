private alias AS = Amazonite::S3

module Amazonite::S3
  # The configuration that specifies the default storage class of the general purpose bucket. Amazon
  # S3 applies the default storage class to new objects that you write to the bucket without the
  # `x-amz-storage-class` request header. For more information, see [Setting the default storage
  # class for a
  # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucket-default-storage-class.html)
  # in the *Amazon S3 User Guide*.
  class DefaultStorageClassConfiguration
    # The default storage class of the general purpose bucket. Valid values are `STANDARD` and
    # `INTELLIGENT_TIERING`.
    property default_storage_class : BucketDefaultStorageClass

    def initialize(
      @default_storage_class : BucketDefaultStorageClass,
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
      xml.element("DefaultStorageClass") { xml.text @default_storage_class.to_json_object_key }
    end

    def self.from_xml(node : XML::Node) : self
      new(
        default_storage_class: ((n = node.xpath_node("*[local-name()='DefaultStorageClass']")) ? AS::BucketDefaultStorageClass.from_json_object_key?(n.content) : nil).not_nil!,
      )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@default_storage_class)
  end
end
