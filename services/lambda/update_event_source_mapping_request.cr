private alias AL = Amazonite::Lambda
private alias Core = Amazonite::Core

module Amazonite::Lambda
  class UpdateEventSourceMappingRequest
    include JSON::Serializable

    # The identifier of the event source mapping.
    @[JSON::Field(key: "UUID", ignore: true)]
    property uuid : String = ""

    # The name or ARN of the Lambda function.
    #
    # **Name formats**
    #
    # - **Function name** – `MyFunction`.
    #
    # - **Function ARN** – `arn:aws:lambda:us-west-2:123456789012:function:MyFunction`.
    #
    # - **Version or Alias ARN** – `arn:aws:lambda:us-west-2:123456789012:function:MyFunction:PROD`.
    #
    # - **Partial ARN** – `123456789012:function:MyFunction`.
    #
    # The length constraint applies only to the full ARN. If you specify only the function name, it's
    # limited to 64 characters in length.
    @[JSON::Field(key: "FunctionName")]
    property function_name : String | Nil

    # When true, the event source mapping is active. When false, Lambda pauses polling and invocation.
    #
    # Default: True
    @[JSON::Field(key: "Enabled")]
    property enabled : Bool | Nil

    # The maximum number of records in each batch that Lambda pulls from your stream or queue and
    # sends to your function. Lambda passes all of the records in the batch to the function in a
    # single call, up to the payload limit for synchronous invocation (6 MB).
    #
    # - **Amazon Kinesis** – Default 100. Max 10,000.
    #
    # - **Amazon DynamoDB Streams** – Default 100. Max 10,000.
    #
    # - **Amazon Simple Queue Service** – Default 10. For standard queues the max is 10,000. For FIFO
    # queues, the max is 10,000 if the event source mapping uses provisioned mode. Otherwise, the max
    # is 10.
    #
    # - **Amazon Managed Streaming for Apache Kafka** – Default 100. Max 10,000.
    #
    # - **Self-managed Apache Kafka** – Default 100. Max 10,000.
    #
    # - **Amazon MQ (ActiveMQ and RabbitMQ)** – Default 100. Max 10,000.
    #
    # - **DocumentDB** – Default 100. Max 10,000.
    @[JSON::Field(key: "BatchSize")]
    property batch_size : Int32 | Nil

    # An object that defines the filter criteria that determine whether Lambda should process an
    # event. For more information, see [Lambda event
    # filtering](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html).
    @[JSON::Field(key: "FilterCriteria")]
    property filter_criteria : FilterCriteria | Nil

    # The ARN of the Key Management Service (KMS) customer managed key that Lambda uses to encrypt
    # your function's [filter
    # criteria](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventfiltering.html#filtering-basics).
    # By default, Lambda does not encrypt your filter criteria object. Specify this property to
    # encrypt data using your own customer managed key.
    @[JSON::Field(key: "KMSKeyArn")]
    property kms_key_arn : String | Nil

    # The metrics configuration for your event source. For more information, see [Event source mapping
    # metrics](https://docs.aws.amazon.com/lambda/latest/dg/monitoring-metrics-types.html#event-source-mapping-metrics).
    @[JSON::Field(key: "MetricsConfig")]
    property metrics_config : EventSourceMappingMetricsConfig | Nil

    @[JSON::Field(key: "LoggingConfig")]
    property logging_config : EventSourceMappingLoggingConfig | Nil

    # (Amazon SQS only) The scaling configuration for the event source. For more information, see
    # [Configuring maximum concurrency for Amazon SQS event
    # sources](https://docs.aws.amazon.com/lambda/latest/dg/with-sqs.html#events-sqs-max-concurrency).
    @[JSON::Field(key: "ScalingConfig")]
    property scaling_config : ScalingConfig | Nil

    # The maximum amount of time, in seconds, that Lambda spends gathering records before invoking the
    # function. You can configure `MaximumBatchingWindowInSeconds` to any value from 0 seconds to 300
    # seconds in increments of seconds.
    #
    # For Kinesis, DynamoDB, and Amazon SQS event sources, the default batching window is 0 seconds.
    # For Amazon MSK, Self-managed Apache Kafka, Amazon MQ, and DocumentDB event sources, the default
    # batching window is 500 ms. Note that because you can only change
    # `MaximumBatchingWindowInSeconds` in increments of seconds, you cannot revert back to the 500 ms
    # default batching window after you have changed it. To restore the default batching window, you
    # must create a new event source mapping.
    #
    # Related setting: For Kinesis, DynamoDB, and Amazon SQS event sources, when you set `BatchSize`
    # to a value greater than 10, you must set `MaximumBatchingWindowInSeconds` to at least 1.
    #
    # For Amazon SQS FIFO queues, you can set a batching window greater than 0 seconds only if the
    # event source mapping uses provisioned mode.
    #
    # Not supported for Kafka event source mappings when `ConsumptionMode` is `Queue`.
    @[JSON::Field(key: "MaximumBatchingWindowInSeconds")]
    property maximum_batching_window_in_seconds : Int32 | Nil

    # (Kinesis and DynamoDB Streams only) The number of batches to process from each shard
    # concurrently.
    @[JSON::Field(key: "ParallelizationFactor")]
    property parallelization_factor : Int32 | Nil

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka) A configuration object
    # that specifies the destination of an event after Lambda processes it.
    @[JSON::Field(key: "DestinationConfig")]
    property destination_config : DestinationConfig | Nil

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka) Discard records older
    # than the specified age. The default value is infinite (-1).
    @[JSON::Field(key: "MaximumRecordAgeInSeconds")]
    property maximum_record_age_in_seconds : Int32 | Nil

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka) If the function returns
    # an error, split the batch in two and retry.
    @[JSON::Field(key: "BisectBatchOnFunctionError")]
    property bisect_batch_on_function_error : Bool | Nil

    # (Kinesis, DynamoDB Streams, Amazon MSK, and self-managed Apache Kafka) Discard records after the
    # specified number of retries. The default value is infinite (-1). When set to infinite (-1),
    # failed records are retried until the record expires.
    #
    # For Kafka event source mappings with `ConsumptionMode` set to `Queue`, the value -1 (infinite
    # retries) is not supported and the default is 0 (no retries). Lambda releases failed records back
    # to the broker, which redelivers them up to the share group's `group.share.delivery.count.limit`.
    @[JSON::Field(key: "MaximumRetryAttempts")]
    property maximum_retry_attempts : Int32 | Nil

    # (Kinesis and DynamoDB Streams only) The duration in seconds of a processing window for DynamoDB
    # and Kinesis Streams event sources. A value of 0 seconds indicates no tumbling window.
    @[JSON::Field(key: "TumblingWindowInSeconds")]
    property tumbling_window_in_seconds : Int32 | Nil

    # An array of authentication protocols or VPC components required to secure your event source.
    @[JSON::Field(key: "SourceAccessConfigurations")]
    property source_access_configurations : Array(SourceAccessConfiguration) | Nil

    # (Kinesis, DynamoDB Streams, Amazon MSK, self-managed Apache Kafka, and Amazon SQS) A list of
    # current response type enums applied to the event source mapping.
    @[JSON::Field(key: "FunctionResponseTypes", converter: Core::ArrayConverter(AL::FunctionResponseType))]
    property function_response_types : Array(FunctionResponseType) | Nil

    @[JSON::Field(key: "AmazonManagedKafkaEventSourceConfig")]
    property amazon_managed_kafka_event_source_config : AmazonManagedKafkaEventSourceConfig | Nil

    @[JSON::Field(key: "SelfManagedKafkaEventSourceConfig")]
    property self_managed_kafka_event_source_config : SelfManagedKafkaEventSourceConfig | Nil

    # Specific configuration settings for a DocumentDB event source.
    @[JSON::Field(key: "DocumentDBEventSourceConfig")]
    property document_db_event_source_config : DocumentDBEventSourceConfig | Nil

    # (Amazon SQS, Amazon MSK, and self-managed Apache Kafka only) The provisioned mode configuration
    # for the event source. For more information, see [provisioned
    # mode](https://docs.aws.amazon.com/lambda/latest/dg/invocation-eventsourcemapping.html#invocation-eventsourcemapping-provisioned-mode).
    @[JSON::Field(key: "ProvisionedPollerConfig")]
    property provisioned_poller_config : ProvisionedPollerConfig | Nil

    def initialize(
      @uuid : String,
      @function_name : String | Nil = nil,
      @enabled : Bool | Nil = nil,
      @batch_size : Int32 | Nil = nil,
      @filter_criteria : FilterCriteria | Nil = nil,
      @kms_key_arn : String | Nil = nil,
      @metrics_config : EventSourceMappingMetricsConfig | Nil = nil,
      @logging_config : EventSourceMappingLoggingConfig | Nil = nil,
      @scaling_config : ScalingConfig | Nil = nil,
      @maximum_batching_window_in_seconds : Int32 | Nil = nil,
      @parallelization_factor : Int32 | Nil = nil,
      @destination_config : DestinationConfig | Nil = nil,
      @maximum_record_age_in_seconds : Int32 | Nil = nil,
      @bisect_batch_on_function_error : Bool | Nil = nil,
      @maximum_retry_attempts : Int32 | Nil = nil,
      @tumbling_window_in_seconds : Int32 | Nil = nil,
      @source_access_configurations : Array(SourceAccessConfiguration) | Nil = nil,
      @function_response_types : Array(FunctionResponseType) | Nil = nil,
      @amazon_managed_kafka_event_source_config : AmazonManagedKafkaEventSourceConfig | Nil = nil,
      @self_managed_kafka_event_source_config : SelfManagedKafkaEventSourceConfig | Nil = nil,
      @document_db_event_source_config : DocumentDBEventSourceConfig | Nil = nil,
      @provisioned_poller_config : ProvisionedPollerConfig | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @uuid
        raise Core::ValidationError.new("UUID length must be >= 36") if value.size < 36
        raise Core::ValidationError.new("UUID length must be <= 36") if value.size > 36
      end

      if value = @function_name
        raise Core::ValidationError.new("FunctionName length must be >= 1") if value.size < 1
        raise Core::ValidationError.new("FunctionName length must be <= 256") if value.size > 256
        raise Core::ValidationError.new("FunctionName does not match the required pattern") unless value.matches?(Regex.new("^(arn:(aws[a-zA-Z-]*)?:lambda:)?((eusc-)?[a-z]{2}((-gov)|(-iso([a-z]?)))?-[a-z]+-\\d{1}:)?(\\d{12}:)?(function:)?([a-zA-Z0-9-_\\.]+)(:(\\$LATEST(\\.PUBLISHED)?|[a-zA-Z0-9-_]+))?$"))
      end

      if value = @batch_size
        raise Core::ValidationError.new("BatchSize value must be >= 1") if value < 1
        raise Core::ValidationError.new("BatchSize value must be <= 10000") if value > 10000
      end

      if value = @filter_criteria
        value.validate!
      end

      if value = @kms_key_arn
        raise Core::ValidationError.new("KMSKeyArn length must be >= 0") if value.size < 0
        raise Core::ValidationError.new("KMSKeyArn length must be <= 10000") if value.size > 10000
        raise Core::ValidationError.new("KMSKeyArn does not match the required pattern") unless value.matches?(Regex.new("^(arn:(aws[a-zA-Z-]*)?:[a-z0-9-.]+:.*)|()$"))
      end

      if value = @metrics_config
        value.validate!
      end

      if value = @logging_config
        value.validate!
      end

      if value = @scaling_config
        value.validate!
      end

      if value = @maximum_batching_window_in_seconds
        raise Core::ValidationError.new("MaximumBatchingWindowInSeconds value must be >= 0") if value < 0
        raise Core::ValidationError.new("MaximumBatchingWindowInSeconds value must be <= 300") if value > 300
      end

      if value = @parallelization_factor
        raise Core::ValidationError.new("ParallelizationFactor value must be >= 1") if value < 1
        raise Core::ValidationError.new("ParallelizationFactor value must be <= 10") if value > 10
      end

      if value = @destination_config
        value.validate!
      end

      if value = @maximum_record_age_in_seconds
        raise Core::ValidationError.new("MaximumRecordAgeInSeconds value must be >= -1") if value < -1
        raise Core::ValidationError.new("MaximumRecordAgeInSeconds value must be <= 604800") if value > 604800
      end

      if value = @maximum_retry_attempts
        raise Core::ValidationError.new("MaximumRetryAttempts value must be >= -1") if value < -1
        raise Core::ValidationError.new("MaximumRetryAttempts value must be <= 10000") if value > 10000
      end

      if value = @tumbling_window_in_seconds
        raise Core::ValidationError.new("TumblingWindowInSeconds value must be >= 0") if value < 0
        raise Core::ValidationError.new("TumblingWindowInSeconds value must be <= 900") if value > 900
      end

      if value = @source_access_configurations
        raise Core::ValidationError.new("SourceAccessConfigurations must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("SourceAccessConfigurations must have at most 23 item(s)") if value.size > 23
        value.each(&.validate!)
      end

      if value = @function_response_types
        raise Core::ValidationError.new("FunctionResponseTypes must have at least 0 item(s)") if value.size < 0
        raise Core::ValidationError.new("FunctionResponseTypes must have at most 1 item(s)") if value.size > 1
      end

      if value = @amazon_managed_kafka_event_source_config
        value.validate!
      end

      if value = @self_managed_kafka_event_source_config
        value.validate!
      end

      if value = @document_db_event_source_config
        value.validate!
      end

      if value = @provisioned_poller_config
        value.validate!
      end
    end

    def_equals_and_hash(@uuid, @function_name, @enabled, @batch_size, @filter_criteria, @kms_key_arn, @metrics_config, @logging_config, @scaling_config, @maximum_batching_window_in_seconds, @parallelization_factor, @destination_config, @maximum_record_age_in_seconds, @bisect_batch_on_function_error, @maximum_retry_attempts, @tumbling_window_in_seconds, @source_access_configurations, @function_response_types, @amazon_managed_kafka_event_source_config, @self_managed_kafka_event_source_config, @document_db_event_source_config, @provisioned_poller_config)
  end
end
