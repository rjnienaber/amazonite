private alias AS = Amazonite::S3
private alias Core = Amazonite::Core

module Amazonite::S3
  class GetPartRequest
    # The name of the bucket containing the part to retrieve.
    property bucket : String = ""

    # Object key for which the multipart upload was initiated.
    property key : String = ""

    # Downloads the specified byte range of a part. For more information about the HTTP Range header,
    # see
    # [https://www.rfc-editor.org/rfc/rfc9110.html#name-range](https://www.rfc-editor.org/rfc/rfc9110.html#name-range).
    #
    # Amazon S3 doesn't support retrieving multiple ranges of data per `GetPart` request.
    property range : String | Nil

    property request_payer : RequestPayer | Nil

    # Upload ID identifying the multipart upload to retrieve the specified part from.
    property upload_id : String = ""

    # Part number of the part to retrieve. This is a positive integer between 1 and 10,000.
    property part_number : Int32 = 0

    # The account ID of the expected bucket owner. If the account ID that you provide does not match
    # the actual owner of the bucket, the request fails with the HTTP status code `403 Forbidden`
    # (access denied).
    property expected_bucket_owner : String | Nil

    # To retrieve the checksum, this mode must be enabled.
    property checksum_mode : ChecksumMode | Nil

    def initialize(
      @bucket : String,
      @key : String,
      @upload_id : String,
      @part_number : Int32,
      @range : String | Nil = nil,
      @request_payer : RequestPayer | Nil = nil,
      @expected_bucket_owner : String | Nil = nil,
      @checksum_mode : ChecksumMode | Nil = nil,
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
      if value = @key
        raise Core::ValidationError.new("Key length must be >= 1") if value.size < 1
      end
    end

    def_equals_and_hash(@bucket, @key, @range, @request_payer, @upload_id, @part_number, @expected_bucket_owner, @checksum_mode)
  end
end
