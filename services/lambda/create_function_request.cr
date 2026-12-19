private alias AL = Amazonite::Lambda
private alias Core = Amazonite::Core

module Amazonite::Lambda
  class CreateFunctionRequest
    include JSON::Serializable

    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `my-function`.
    #
    # - **Function ARN** – `arn:aws:lambda:us-west-2:123456789012:function:my-function`.
    #
    # - **Partial ARN** – `123456789012:function:my-function`.
    #
    # The length constraint applies only to the full ARN. If you specify only the function name, it is
    # limited to 64 characters in length.
    @[JSON::Field(key: "FunctionName")]
    property function_name : String

    # The identifier of the function's [
    # runtime](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html). Runtime is required
    # if the deployment package is a .zip file archive. Specifying a runtime results in an error if
    # you're deploying a function using a container image.
    #
    # The following list includes deprecated runtimes. Lambda blocks creating new functions and
    # updating existing functions shortly after each runtime is deprecated. For more information, see
    # [Runtime use after
    # deprecation](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtime-deprecation-levels).
    #
    # For a list of all currently supported runtimes, see [Supported
    # runtimes](https://docs.aws.amazon.com/lambda/latest/dg/lambda-runtimes.html#runtimes-supported).
    @[JSON::Field(key: "Runtime", converter: AL::Runtime)]
    property runtime : Runtime | Nil

    # The Amazon Resource Name (ARN) of the function's execution role.
    @[JSON::Field(key: "Role")]
    property role : String

    # The name of the method within your code that Lambda calls to run your function. Handler is
    # required if the deployment package is a .zip file archive. The format includes the file name. It
    # can also include namespaces and other qualifiers, depending on the runtime. For more
    # information, see [Lambda programming
    # model](https://docs.aws.amazon.com/lambda/latest/dg/foundation-progmodel.html).
    @[JSON::Field(key: "Handler")]
    property handler : String | Nil

    # The code for the function.
    @[JSON::Field(key: "Code")]
    property code : FunctionCode

    # A description of the function.
    @[JSON::Field(key: "Description")]
    property description : String | Nil

    # The amount of time (in seconds) that Lambda allows a function to run before stopping it. The
    # default is 3 seconds, and the maximum allowed value is 1,800 seconds. For functions using Lambda
    # Managed Instances, asynchronous invocations and event source mapping invocations (except Amazon
    # MQ and Amazon DocumentDB) support a maximum allowed value of 5,400 seconds (90 minutes). For
    # more information, see [Lambda execution
    # environment](https://docs.aws.amazon.com/lambda/latest/dg/runtimes-context.html).
    @[JSON::Field(key: "Timeout")]
    property timeout : Int32 | Nil

    # The amount of [memory available to the
    # function](https://docs.aws.amazon.com/lambda/latest/dg/configuration-function-common.html#configuration-memory-console)
    # at runtime. Increasing the function memory also increases its CPU allocation. The default value
    # is 128 MB. The value can be any multiple of 1 MB.
    @[JSON::Field(key: "MemorySize")]
    property memory_size : Int32 | Nil

    # Set to true to publish the first version of the function during creation.
    @[JSON::Field(key: "Publish")]
    property publish : Bool | Nil

    # Specifies where to publish the function version or configuration.
    @[JSON::Field(key: "PublishTo", converter: AL::FunctionVersionLatestPublished)]
    property publish_to : FunctionVersionLatestPublished | Nil

    # For network connectivity to Amazon Web Services resources in a VPC, specify a list of security
    # groups and subnets in the VPC. When you connect a function to a VPC, it can access resources and
    # the internet only through that VPC. For more information, see [Configuring a Lambda function to
    # access resources in a VPC](https://docs.aws.amazon.com/lambda/latest/dg/configuration-vpc.html).
    @[JSON::Field(key: "VpcConfig")]
    property vpc_config : VpcConfig | Nil

    # The type of deployment package. Set to `Image` for container image and set to `Zip` for .zip
    # file archive.
    @[JSON::Field(key: "PackageType", converter: AL::PackageType)]
    property package_type : PackageType | Nil

    # A dead-letter queue configuration that specifies the queue or topic where Lambda sends
    # asynchronous events when they fail processing. For more information, see [Dead-letter
    # queues](https://docs.aws.amazon.com/lambda/latest/dg/invocation-async.html#invocation-dlq).
    @[JSON::Field(key: "DeadLetterConfig")]
    property dead_letter_config : DeadLetterConfig | Nil

    # Environment variables that are accessible from function code during execution.
    @[JSON::Field(key: "Environment")]
    property environment : Environment | Nil

    # The ARN of the Key Management Service (KMS) customer managed key that's used to encrypt the
    # following resources:
    #
    # - The function's [environment
    # variables](https://docs.aws.amazon.com/lambda/latest/dg/configuration-envvars.html#configuration-envvars-encryption).
    #
    # - The function's [Lambda
    # SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart-security.html) snapshots.
    #
    # - When used with `SourceKMSKeyArn`, the unzipped version of the .zip deployment package that's
    # used for function invocations. For more information, see [ Specifying a customer managed key for
    # Lambda](https://docs.aws.amazon.com/lambda/latest/dg/encrypt-zip-package.html#enable-zip-custom-encryption).
    #
    # - The optimized version of the container image that's used for function invocations. Note that
    # this is not the same key that's used to protect your container image in the Amazon Elastic
    # Container Registry (Amazon ECR). For more information, see [Function
    # lifecycle](https://docs.aws.amazon.com/lambda/latest/dg/images-create.html#images-lifecycle).
    #
    # If you don't provide a customer managed key, Lambda uses an [Amazon Web Services owned
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-owned-cmk) or an
    # [Amazon Web Services managed
    # key](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#aws-managed-cmk).
    @[JSON::Field(key: "KMSKeyArn")]
    property kms_key_arn : String | Nil

    # Set `Mode` to `Active` to sample and trace a subset of incoming requests with
    # [X-Ray](https://docs.aws.amazon.com/lambda/latest/dg/services-xray.html).
    @[JSON::Field(key: "TracingConfig")]
    property tracing_config : TracingConfig | Nil

    # A list of [tags](https://docs.aws.amazon.com/lambda/latest/dg/tagging.html) to apply to the
    # function.
    @[JSON::Field(key: "Tags")]
    property tags : Hash(String, String) | Nil

    # A list of [function
    # layers](https://docs.aws.amazon.com/lambda/latest/dg/configuration-layers.html) to add to the
    # function's execution environment. Specify each layer by its ARN, including the version.
    @[JSON::Field(key: "Layers")]
    property layers : Array(String) | Nil

    # Connection settings for an Amazon EFS file system or an Amazon S3 Files file system.
    @[JSON::Field(key: "FileSystemConfigs")]
    property file_system_configs : Array(FileSystemConfig) | Nil

    # To enable code signing for this function, specify the ARN of a code-signing configuration. A
    # code-signing configuration includes a set of signing profiles, which define the trusted
    # publishers for this function.
    @[JSON::Field(key: "CodeSigningConfigArn")]
    property code_signing_config_arn : String | Nil

    # Container image [configuration
    # values](https://docs.aws.amazon.com/lambda/latest/dg/images-create.html#images-parms) that
    # override the values in the container image Dockerfile.
    @[JSON::Field(key: "ImageConfig")]
    property image_config : ImageConfig | Nil

    # The instruction set architecture that the function supports. Enter a string array with one of
    # the valid values (arm64 or x86_64). The default value is `x86_64`.
    @[JSON::Field(key: "Architectures", converter: Core::ArrayConverter(AL::Architecture))]
    property architectures : Array(Architecture) | Nil

    # The size of the function's `/tmp` directory in MB. The default value is 512, but can be any
    # whole number between 512 and 10,240 MB. For functions that use `AcceleratorConfig`, the maximum
    # is 32,768 MB. For more information, see [Configuring ephemeral storage
    # (console)](https://docs.aws.amazon.com/lambda/latest/dg/configuration-function-common.html#configuration-ephemeral-storage).
    @[JSON::Field(key: "EphemeralStorage")]
    property ephemeral_storage : EphemeralStorage | Nil

    # The function's [SnapStart](https://docs.aws.amazon.com/lambda/latest/dg/snapstart.html) setting.
    @[JSON::Field(key: "SnapStart")]
    property snap_start : SnapStart | Nil

    # The function's Amazon CloudWatch Logs configuration settings.
    @[JSON::Field(key: "LoggingConfig")]
    property logging_config : LoggingConfig | Nil

    # Configuration for multi-tenant applications that use Lambda functions. Defines tenant isolation
    # settings and resource allocations. Required for functions supporting multiple tenants.
    @[JSON::Field(key: "TenancyConfig")]
    property tenancy_config : TenancyConfig | Nil

    # Configuration for the capacity provider that manages compute resources for Lambda functions.
    @[JSON::Field(key: "CapacityProviderConfig")]
    property capacity_provider_config : CapacityProviderConfig | Nil

    # Configuration settings for durable functions. Enables creating functions with durability that
    # can remember their state and continue execution even after interruptions.
    @[JSON::Field(key: "DurableConfig")]
    property durable_config : DurableConfig | Nil

    # The customer-managed runtime configuration for your function. Specifies the customer-managed
    # runtime and the runtime alias that your function uses.
    @[JSON::Field(key: "RuntimeConfig")]
    property runtime_config : FunctionRuntimeConfig | Nil

    # The accelerator resource settings for a Lambda execution environment, including the amount of
    # accelerator memory to allocate. To use an accelerator, the function must also have a capacity
    # provider configuration (`CapacityProviderConfig`) for Lambda Managed Instances.
    @[JSON::Field(key: "AcceleratorConfig")]
    property accelerator_config : AcceleratorConfig | Nil

    def initialize(
      @function_name : String,
      @role : String,
      @code : FunctionCode,
      @runtime : Runtime | Nil = nil,
      @handler : String | Nil = nil,
      @description : String | Nil = nil,
      @timeout : Int32 | Nil = nil,
      @memory_size : Int32 | Nil = nil,
      @publish : Bool | Nil = nil,
      @publish_to : FunctionVersionLatestPublished | Nil = nil,
      @vpc_config : VpcConfig | Nil = nil,
      @package_type : PackageType | Nil = nil,
      @dead_letter_config : DeadLetterConfig | Nil = nil,
      @environment : Environment | Nil = nil,
      @kms_key_arn : String | Nil = nil,
      @tracing_config : TracingConfig | Nil = nil,
      @tags : Hash(String, String) | Nil = nil,
      @layers : Array(String) | Nil = nil,
      @file_system_configs : Array(FileSystemConfig) | Nil = nil,
      @code_signing_config_arn : String | Nil = nil,
      @image_config : ImageConfig | Nil = nil,
      @architectures : Array(Architecture) | Nil = nil,
      @ephemeral_storage : EphemeralStorage | Nil = nil,
      @snap_start : SnapStart | Nil = nil,
      @logging_config : LoggingConfig | Nil = nil,
      @tenancy_config : TenancyConfig | Nil = nil,
      @capacity_provider_config : CapacityProviderConfig | Nil = nil,
      @durable_config : DurableConfig | Nil = nil,
      @runtime_config : FunctionRuntimeConfig | Nil = nil,
      @accelerator_config : AcceleratorConfig | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @function_name
        raise Core::ValidationError.new("FunctionName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("FunctionName length must be <= 140") if value.size > 140
        raise Core::ValidationError.new("FunctionName does not match the required pattern") unless value.matches?(Regex.new("^(arn:(aws[a-zA-Z-]*)?:lambda:)?((eusc-)?[a-z]{2}((-gov)|(-iso([a-z]?)))?-[a-z]+-\\d{1}:)?(\\d{12}:)?(function:)?([a-zA-Z0-9-_]+)(:(\\$LATEST|[a-zA-Z0-9-_]+))?$"))
      end

      if value = @role
        raise Core::ValidationError.new("Role length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("Role length must be <= 10000") if value.size > 10000
        raise Core::ValidationError.new("Role does not match the required pattern") unless value.matches?(Regex.new("^arn:(aws[a-zA-Z-]*)?:iam::\\d{12}:role/?[a-zA-Z_0-9+=,.@\\-_/]+$"))
      end

      if value = @handler
        raise Core::ValidationError.new("Handler length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("Handler length must be <= 128") if value.size > 128
        raise Core::ValidationError.new("Handler does not match the required pattern") unless value.matches?(Regex.new("^[^\\s]+$"))
      end

      if value = @code
        value.validate!
      end

      if value = @description
        raise Core::ValidationError.new("Description length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("Description length must be <= 256") if value.size > 256
      end

      if value = @timeout
        raise Core::ValidationError.new("Timeout value must be >= 1") if value < 1
        raise Core::ValidationError.new("Timeout value must be <= 5400") if value > 5400
      end

      if value = @memory_size
        raise Core::ValidationError.new("MemorySize value must be >= 128") if value < 128
        raise Core::ValidationError.new("MemorySize value must be <= 32768") if value > 32768
      end

      if value = @vpc_config
        value.validate!
      end

      if value = @dead_letter_config
        value.validate!
      end

      if value = @environment
        value.validate!
      end

      if value = @kms_key_arn
        raise Core::ValidationError.new("KMSKeyArn length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("KMSKeyArn length must be <= 10000") if value.size > 10000
        raise Core::ValidationError.new("KMSKeyArn does not match the required pattern") unless value.matches?(Regex.new("^(arn:(aws[a-zA-Z-]*)?:[a-z0-9-.]+:.*)|()$"))
      end

      if value = @tracing_config
        value.validate!
      end

      if value = @file_system_configs
        raise Core::ValidationError.new("FileSystemConfigs must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("FileSystemConfigs must have at most 1 item(s)") if value.size > 1
        value.each(&.validate!)
      end

      if value = @code_signing_config_arn
        raise Core::ValidationError.new("CodeSigningConfigArn length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("CodeSigningConfigArn length must be <= 200") if value.size > 200
        raise Core::ValidationError.new("CodeSigningConfigArn does not match the required pattern") unless value.matches?(Regex.new("^arn:(aws[a-zA-Z-]*)?:lambda:(eusc-)?[a-z]{2}((-gov)|(-iso([a-z]?)))?-[a-z]+-\\d{1}:\\d{12}:code-signing-config:csc-[a-z0-9]{17}$"))
      end

      if value = @image_config
        value.validate!
      end

      if value = @architectures
        raise Core::ValidationError.new("Architectures must have at least 1 item(s)") if value.size < 1
        raise Core::ValidationError.new("Architectures must have at most 1 item(s)") if value.size > 1
      end

      if value = @ephemeral_storage
        value.validate!
      end

      if value = @snap_start
        value.validate!
      end

      if value = @logging_config
        value.validate!
      end

      if value = @tenancy_config
        value.validate!
      end

      if value = @capacity_provider_config
        value.validate!
      end

      if value = @durable_config
        value.validate!
      end

      if value = @runtime_config
        value.validate!
      end

      if value = @accelerator_config
        value.validate!
      end
    end

    def_equals_and_hash(@function_name, @runtime, @role, @handler, @code, @description, @timeout, @memory_size, @publish, @publish_to, @vpc_config, @package_type, @dead_letter_config, @environment, @kms_key_arn, @tracing_config, @tags, @layers, @file_system_configs, @code_signing_config_arn, @image_config, @architectures, @ephemeral_storage, @snap_start, @logging_config, @tenancy_config, @capacity_provider_config, @durable_config, @runtime_config, @accelerator_config)
  end
end
