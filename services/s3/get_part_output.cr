private alias AS = Amazonite::S3

module Amazonite::S3
  class GetPartOutput
    # Part data.
    property body : String | Nil

    # Indicates that a range of bytes was specified in the request.
    property accept_ranges : String | Nil

    # The size of the retrieved part in bytes.
    property content_length : Int64 | Nil

    # The entity tag of the part.
    property e_tag : String | Nil

    # The status of the multipart upload. Possible values are:
    #
    # - `IN_PROGRESS` - `CompleteMultipartUpload` has not been called. The part data exists, and can
    # be overwritten by a subsequent `UploadPart` call with the same part number.
    #
    # - `COMPLETED` - `CompleteMultipartUpload` has been called. The part data is immutable, and the
    # full object exists.
    property multipart_upload_status : MultipartUploadStatus | Nil

    # The Base64 encoded, 32-bit `CRC32` checksum of the part. This checksum is only present if the
    # checksum was uploaded with the object. For more information, see [Checking object
    # integrity](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html)
    # in the *Amazon S3 User Guide*.
    property checksum_crc32 : String | Nil

    # The Base64 encoded, 32-bit `CRC32C` checksum of the part. This checksum is only present if the
    # checksum was uploaded with the object. For more information, see [Checking object
    # integrity](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html)
    # in the *Amazon S3 User Guide*.
    property checksum_crc32c : String | Nil

    # The Base64 encoded, 64-bit `CRC64NVME` checksum of the part. For more information, see [Checking
    # object integrity in the Amazon S3 User
    # Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html).
    property checksum_crc64nvme : String | Nil

    # The Base64 encoded, 160-bit `SHA1` digest of the part. This checksum is only present if the
    # checksum was uploaded with the object. For more information, see [Checking object
    # integrity](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html)
    # in the *Amazon S3 User Guide*.
    property checksum_sha1 : String | Nil

    # The Base64 encoded, 256-bit `SHA256` digest of the part. This checksum is only present if the
    # checksum was uploaded with the object. For more information, see [Checking object
    # integrity](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html)
    # in the *Amazon S3 User Guide*.
    property checksum_sha256 : String | Nil

    # The Base64 encoded, 512-bit `SHA512` digest of the part. For more information, see [Checking
    # object integrity in the Amazon S3 User
    # Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html).
    property checksum_sha512 : String | Nil

    # The Base64 encoded, 128-bit `MD5` digest of the part. For more information, see [Checking object
    # integrity in the Amazon S3 User
    # Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html).
    property checksum_md5 : String | Nil

    # The Base64 encoded, 64-bit `XXHASH64` checksum of the part. For more information, see [Checking
    # object integrity in the Amazon S3 User
    # Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html).
    property checksum_xxhash64 : String | Nil

    # The Base64 encoded, 64-bit `XXHASH3` checksum of the part. For more information, see [Checking
    # object integrity in the Amazon S3 User
    # Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html).
    property checksum_xxhash3 : String | Nil

    # The Base64 encoded, 128-bit `XXHASH128` checksum of the part. For more information, see
    # [Checking object integrity in the Amazon S3 User
    # Guide](https://docs.aws.amazon.com/AmazonS3/latest/userguide/checking-object-integrity.html).
    property checksum_xxhash128 : String | Nil

    # Version ID of the object.
    property version_id : String | Nil

    # The portion of the part that was returned in the response.
    property content_range : String | Nil

    # The server-side encryption algorithm used when storing this multipart upload in Amazon S3.
    property server_side_encryption : ServerSideEncryption | Nil

    # If present, indicates the ID of the KMS key that was used for object encryption.
    property ssekms_key_id : String | Nil

    # Indicates whether the multipart upload uses an S3 Bucket Key for server-side encryption with Key
    # Management Service (KMS) keys (SSE-KMS).
    property bucket_key_enabled : Bool | Nil

    # Provides storage class information about where this part is stored.
    #
    # For in-progress multipart uploads, this header can return any of the valid values listed for
    # this header.
    #
    # For completed multipart uploads, `GetPart` doesn't support the `GLACIER`, `DEEP_ARCHIVE`, or
    # objects in the Archive Access tier or Deep Archive Access tier of the `INTELLIGENT_TIERING`
    # storage classes.
    property storage_class : StorageClass | Nil

    property request_charged : RequestCharged | Nil

    def initialize(
      @body : String | Nil = nil,
      @accept_ranges : String | Nil = nil,
      @content_length : Int64 | Nil = nil,
      @e_tag : String | Nil = nil,
      @multipart_upload_status : MultipartUploadStatus | Nil = nil,
      @checksum_crc32 : String | Nil = nil,
      @checksum_crc32c : String | Nil = nil,
      @checksum_crc64nvme : String | Nil = nil,
      @checksum_sha1 : String | Nil = nil,
      @checksum_sha256 : String | Nil = nil,
      @checksum_sha512 : String | Nil = nil,
      @checksum_md5 : String | Nil = nil,
      @checksum_xxhash64 : String | Nil = nil,
      @checksum_xxhash3 : String | Nil = nil,
      @checksum_xxhash128 : String | Nil = nil,
      @version_id : String | Nil = nil,
      @content_range : String | Nil = nil,
      @server_side_encryption : ServerSideEncryption | Nil = nil,
      @ssekms_key_id : String | Nil = nil,
      @bucket_key_enabled : Bool | Nil = nil,
      @storage_class : StorageClass | Nil = nil,
      @request_charged : RequestCharged | Nil = nil,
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
    end

    def_equals_and_hash(@body, @accept_ranges, @content_length, @e_tag, @multipart_upload_status, @checksum_crc32, @checksum_crc32c, @checksum_crc64nvme, @checksum_sha1, @checksum_sha256, @checksum_sha512, @checksum_md5, @checksum_xxhash64, @checksum_xxhash3, @checksum_xxhash128, @version_id, @content_range, @server_side_encryption, @ssekms_key_id, @bucket_key_enabled, @storage_class, @request_charged)
  end
end
