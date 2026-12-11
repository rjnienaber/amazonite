private alias AEC = Amazonite::EC2
private alias Core = Amazonite::Core

module Amazonite::EC2
  # Describes a block device for an EBS volume.
  class EbsBlockDevice
    # Indicates whether the EBS volume is deleted on instance termination. For more information, see
    # [Preserving Amazon EBS volumes on instance
    # termination](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/terminating-instances.html#preserving-volumes-on-termination)
    # in the *Amazon EC2 User Guide*.
    property delete_on_termination : Bool | Nil

    # The number of I/O operations per second (IOPS). For `gp3`, `gp3a`, `io1`, `io2`, and `io2a`
    # volumes, this represents the number of IOPS that are provisioned for the volume. For `gp2`
    # volumes, this represents the baseline performance of the volume and the rate at which the volume
    # accumulates I/O credits for bursting.
    #
    # The following are the supported values for each volume type:
    #
    # - `gp3`: 3,000 - 80,000 IOPS
    #
    # - `gp3a`: 1,000 - 80,000 IOPS
    #
    # - `io1`: 100 - 64,000 IOPS
    #
    # - `io2`: 100 - 256,000 IOPS
    #
    # - `io2a`: 100 - 256,000 IOPS
    #
    # For `io2` and `io2a` volumes, you can achieve up to 256,000 IOPS on [instances built on the
    # Nitro
    # System](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html#ec2-nitro-instances).
    # On other instances, you can achieve performance up to 32,000 IOPS.
    #
    # This parameter is required for `io1`, `io2`, and `io2a` volumes. The default for `gp3` and
    # `gp3a` volumes is 3,000 IOPS.
    property iops : Int32 | Nil

    # The ID of the snapshot.
    property snapshot_id : String | Nil

    # The size of the volume, in GiBs. You must specify either a snapshot ID or a volume size. If you
    # specify a snapshot, the default is the snapshot size. You can specify a volume size that is
    # equal to or larger than the snapshot size.
    #
    # The following are the supported sizes for each volume type:
    #
    # - `gp2`: 1 - 16,384 GiB
    #
    # - `gp3`: 1 - 65,536 GiB
    #
    # - `gp3a`: 1 - 65,536 GiB
    #
    # - `io1`: 4 - 16,384 GiB
    #
    # - `io2`: 4 - 65,536 GiB
    #
    # - `io2a`: 4 - 65,536 GiB
    #
    # - `st1` and `sc1`: 125 - 16,384 GiB
    #
    # - `standard`: 1 - 1024 GiB
    property volume_size : Int32 | Nil

    # The volume type. For more information, see [Amazon EBS volume
    # types](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volume-types.html) in the *Amazon
    # EBS User Guide*.
    property volume_type : VolumeType | Nil

    # Identifier (key ID, key alias, key ARN, or alias ARN) of the customer managed KMS key to use for
    # EBS encryption.
    #
    # This parameter is only supported on `BlockDeviceMapping` objects called by
    # [RunInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RunInstances.html),
    # [RequestSpotFleet](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RequestSpotFleet.html),
    # and
    # [RequestSpotInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RequestSpotInstances.html).
    property kms_key_id : String | Nil

    # The throughput that the volume supports, in MiB/s.
    #
    # This parameter is valid only for `gp3` and `gp3a` volumes.
    #
    # Valid Range: Minimum value of 125. Maximum value of 2,000.
    property throughput : Int32 | Nil

    # The ARN of the Outpost on which the snapshot is stored.
    #
    # This parameter is not supported when using
    # [CreateImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateImage.html).
    property outpost_arn : String | Nil

    # The Availability Zone where the EBS volume will be created (for example, `us-east-1a`).
    #
    # Either `AvailabilityZone` or `AvailabilityZoneId` can be specified, but not both. If neither is
    # specified, Amazon EC2 automatically selects an Availability Zone within the Region.
    #
    # This parameter is not supported when using
    # [CreateFleet](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateFleet.html),
    # [CreateImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateImage.html),
    # [DescribeImages](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeImages.html),
    # [RequestSpotFleet](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RequestSpotFleet.html),
    # [RequestSpotInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RequestSpotInstances.html),
    # and
    # [RunInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RunInstances.html).
    property availability_zone : String | Nil

    # The Multi-Availability Zone configuration for the volume. To create a Multi-Availability Zone
    # volume, specify the configuration type and the standby Availability Zone.
    property multi_availability_zone_configuration : MultiAvailabilityZoneVolumeConfiguration | Nil

    # Indicates whether the encryption state of an EBS volume is changed while being restored from a
    # backing snapshot. The effect of setting the encryption state to `true` depends on the volume
    # origin (new or from a snapshot), starting encryption state, ownership, and whether encryption by
    # default is enabled. For more information, see [Amazon EBS
    # encryption](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption.html#encryption-parameters)
    # in the *Amazon EBS User Guide*.
    #
    # In no case can you remove encryption from an encrypted volume.
    #
    # Encrypted volumes can only be attached to instances that support Amazon EBS encryption. For more
    # information, see [Supported instance
    # types](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-encryption-requirements.html#ebs-encryption_supported_instances).
    #
    # This parameter is not returned by DescribeImageAttribute.
    #
    # For CreateImage and RegisterImage, whether you can include this parameter, and the allowed
    # values differ depending on the type of block device mapping you are creating.
    #
    # - If you are creating a block device mapping for a **new (empty) volume**, you can include this
    # parameter, and specify either `true` for an encrypted volume, or `false` for an unencrypted
    # volume. If you omit this parameter, it defaults to `false` (unencrypted).
    #
    # - If you are creating a block device mapping from an **existing encrypted or unencrypted
    # snapshot**, you must omit this parameter. If you include this parameter, the request will fail,
    # regardless of the value that you specify.
    #
    # - If you are creating a block device mapping from an **existing unencrypted volume**, you can
    # include this parameter, but you must specify `false`. If you specify `true`, the request will
    # fail. In this case, we recommend that you omit the parameter.
    #
    # - If you are creating a block device mapping from an **existing encrypted volume**, you can
    # include this parameter, and specify either `true` or `false`. However, if you specify `false`,
    # the parameter is ignored and the block device mapping is always encrypted. In this case, we
    # recommend that you omit the parameter.
    property encrypted : Bool | Nil

    # Specifies the Amazon EBS Provisioned Rate for Volume Initialization (volume initialization
    # rate), in MiB/s, at which to download the snapshot blocks from Amazon S3 to the volume. This is
    # also known as *volume initialization*. Specifying a volume initialization rate ensures that the
    # volume is initialized at a predictable and consistent rate after creation. For more information,
    # see [Initialize Amazon EBS
    # volumes](https://docs.aws.amazon.com/ebs/latest/userguide/initalize-volume.html) in the *Amazon
    # EC2 User Guide*.
    #
    # This parameter is supported only for volumes created from snapshots. Omit this parameter if:
    #
    # - You want to create the volume using fast snapshot restore. You must specify a snapshot that is
    # enabled for fast snapshot restore. In this case, the volume is fully initialized at creation.
    #
    # If you specify a snapshot that is enabled for fast snapshot restore and a volume initialization
    # rate, the volume will be initialized at the specified rate instead of fast snapshot restore.
    #
    # - You want to create a volume that is initialized at the default rate.
    #
    # This parameter is not supported when using
    # [CreateImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateImage.html) and
    # [DescribeImages](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeImages.html).
    #
    # Valid range: 100 - 300 MiB/s
    property volume_initialization_rate : Int32 | Nil

    # The ID of the Availability Zone where the EBS volume will be created (for example, `use1-az1`).
    #
    # Either `AvailabilityZone` or `AvailabilityZoneId` can be specified, but not both. If neither is
    # specified, Amazon EC2 automatically selects an Availability Zone within the Region.
    #
    # This parameter is not supported when using
    # [CreateFleet](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateFleet.html),
    # [CreateImage](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateImage.html),
    # [DescribeImages](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeImages.html),
    # [RequestSpotFleet](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RequestSpotFleet.html),
    # [RequestSpotInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RequestSpotInstances.html),
    # and
    # [RunInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_RunInstances.html).
    property availability_zone_id : String | Nil

    # The index of the EBS card. Some instance types support multiple EBS cards. The default EBS card
    # index is 0.
    property ebs_card_index : Int32 | Nil

    # Reserved for future use.
    property volume_placement : VolumePlacement | Nil

    def initialize(
      @delete_on_termination : Bool | Nil = nil,
      @iops : Int32 | Nil = nil,
      @snapshot_id : String | Nil = nil,
      @volume_size : Int32 | Nil = nil,
      @volume_type : VolumeType | Nil = nil,
      @kms_key_id : String | Nil = nil,
      @throughput : Int32 | Nil = nil,
      @outpost_arn : String | Nil = nil,
      @availability_zone : String | Nil = nil,
      @multi_availability_zone_configuration : MultiAvailabilityZoneVolumeConfiguration | Nil = nil,
      @encrypted : Bool | Nil = nil,
      @volume_initialization_rate : Int32 | Nil = nil,
      @availability_zone_id : String | Nil = nil,
      @ebs_card_index : Int32 | Nil = nil,
      @volume_placement : VolumePlacement | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @delete_on_termination
        params << {"#{prefix}DeleteOnTermination", Core::QueryValue.bool(value)}
      end

      if value = @iops
        params << {"#{prefix}Iops", value.to_s}
      end

      if value = @snapshot_id
        params << {"#{prefix}SnapshotId", value}
      end

      if value = @volume_size
        params << {"#{prefix}VolumeSize", value.to_s}
      end

      if value = @volume_type
        params << {"#{prefix}VolumeType", value.to_json_object_key}
      end

      if value = @kms_key_id
        params << {"#{prefix}KmsKeyId", value}
      end

      if value = @throughput
        params << {"#{prefix}Throughput", value.to_s}
      end

      if value = @outpost_arn
        params << {"#{prefix}OutpostArn", value}
      end

      if value = @availability_zone
        params << {"#{prefix}AvailabilityZone", value}
      end

      if value = @multi_availability_zone_configuration
        params.concat(value.to_query_params("#{prefix}MultiAvailabilityZoneConfiguration."))
      end

      if value = @encrypted
        params << {"#{prefix}Encrypted", Core::QueryValue.bool(value)}
      end

      if value = @volume_initialization_rate
        params << {"#{prefix}VolumeInitializationRate", value.to_s}
      end

      if value = @availability_zone_id
        params << {"#{prefix}AvailabilityZoneId", value}
      end

      if value = @ebs_card_index
        params << {"#{prefix}EbsCardIndex", value.to_s}
      end

      if value = @volume_placement
        params.concat(value.to_query_params("#{prefix}VolumePlacement."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        delete_on_termination: Core::XMLValue.bool(node.xpath_node("*[local-name()='deleteOnTermination']")),
        iops: Core::XMLValue.i32(node.xpath_node("*[local-name()='iops']")),
        snapshot_id: Core::XMLValue.string(node.xpath_node("*[local-name()='snapshotId']")),
        volume_size: Core::XMLValue.i32(node.xpath_node("*[local-name()='volumeSize']")),
        volume_type: (n = node.xpath_node("*[local-name()='volumeType']")) ? AEC::VolumeType.from_json_object_key?(n.content) : nil,
        kms_key_id: Core::XMLValue.string(node.xpath_node("*[local-name()='kmsKeyId']")),
        throughput: Core::XMLValue.i32(node.xpath_node("*[local-name()='throughput']")),
        outpost_arn: Core::XMLValue.string(node.xpath_node("*[local-name()='outpostArn']")),
        availability_zone: Core::XMLValue.string(node.xpath_node("*[local-name()='availabilityZone']")),
        multi_availability_zone_configuration: node.xpath_node("*[local-name()='multiAvailabilityZoneConfiguration']").try { |n| MultiAvailabilityZoneVolumeConfiguration.from_xml(n) },
        encrypted: Core::XMLValue.bool(node.xpath_node("*[local-name()='encrypted']")),
        volume_initialization_rate: Core::XMLValue.i32(node.xpath_node("*[local-name()='VolumeInitializationRate']")),
        availability_zone_id: Core::XMLValue.string(node.xpath_node("*[local-name()='AvailabilityZoneId']")),
        ebs_card_index: Core::XMLValue.i32(node.xpath_node("*[local-name()='EbsCardIndex']")),
        volume_placement: node.xpath_node("*[local-name()='VolumePlacement']").try { |n| VolumePlacement.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @multi_availability_zone_configuration
        value.validate!
      end

      if value = @volume_placement
        value.validate!
      end
    end

    def_equals_and_hash(@delete_on_termination, @iops, @snapshot_id, @volume_size, @volume_type, @kms_key_id, @throughput, @outpost_arn, @availability_zone, @multi_availability_zone_configuration, @encrypted, @volume_initialization_rate, @availability_zone_id, @ebs_card_index, @volume_placement)
  end
end
