private alias ACWL = Amazonite::CloudWatchLogs

module Amazonite::CloudWatchLogs
  class PutAccountPolicyRequest
    include JSON::Serializable

    # A name for the policy. This must be unique within the account and cannot start with `aws/`.
    @[JSON::Field(key: "policyName")]
    property policy_name : String

    # Specify the policy, in JSON.
    #
    # **Data protection policy**
    #
    # A data protection policy must include two JSON blocks:
    #
    # - The first block must include both a `DataIdentifer` array and an `Operation` property with an
    # `Audit` action. The `DataIdentifer` array lists the types of sensitive data that you want to
    # mask. For more information about the available options, see [Types of data that you can
    # mask](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/mask-sensitive-log-data-types.html).
    #
    # The `Operation` property with an `Audit` action is required to find the sensitive data terms.
    # This `Audit` action must contain a `FindingsDestination` object. You can optionally use that
    # `FindingsDestination` object to list one or more destinations to send audit findings to. If you
    # specify destinations such as log groups, Firehose streams, and S3 buckets, they must already
    # exist.
    #
    # - The second block must include both a `DataIdentifer` array and an `Operation` property with an
    # `Deidentify` action. The `DataIdentifer` array must exactly match the `DataIdentifer` array in
    # the first block of the policy.
    #
    # The `Operation` property with the `Deidentify` action is what actually masks the data, and it
    # must contain the ` "MaskConfig": {}` object. The ` "MaskConfig": {}` object must be empty.
    #
    # For an example data protection policy, see the **Examples** section on this page.
    #
    # The contents of the two `DataIdentifer` arrays must match exactly.
    #
    # In addition to the two JSON blocks, the `policyDocument` can also include `Name`, `Description`,
    # and `Version` fields. The `Name` is different than the operation's `policyName` parameter, and
    # is used as a dimension when CloudWatch Logs reports audit findings metrics to CloudWatch.
    #
    # The JSON specified in `policyDocument` can be up to 30,720 characters long.
    #
    # **Subscription filter policy**
    #
    # A subscription filter policy can include the following attributes in a JSON block:
    #
    # - **DestinationArn** The ARN of the destination to deliver log events to. Specify either
    # `DestinationArn` or `OtlpDestination`, not both. Supported destinations are:
    #
    # - An Kinesis Data Streams data stream in the same account as the subscription policy, for
    # same-account delivery.
    #
    # - An Firehose data stream in the same account as the subscription policy, for same-account
    # delivery.
    #
    # - A Lambda function in the same account as the subscription policy, for same-account delivery.
    #
    # - A logical destination in a different account created with
    # [PutDestination](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutDestination.html),
    # for cross-account delivery. Kinesis Data Streams and Firehose are supported as logical
    # destinations.
    #
    # - **RoleArn** The ARN of an IAM role that grants CloudWatch Logs permissions to deliver ingested
    # log events to the destination stream. You don't need to provide the ARN when you are working
    # with a logical destination for cross-account delivery. Don't specify `RoleArn` with
    # `OtlpDestination`.
    #
    # - **OtlpDestination** The OTLP endpoint to deliver log events to, instead of `DestinationArn`.
    # It takes the same fields as
    # [OtlpDestinationConfiguration](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_OtlpDestinationConfiguration.html),
    # with names that start with an uppercase letter:
    #
    # - `Endpoint`, `LogsEndpoint`, and `TracesEndpoint`.
    #
    # - `MaxPayloadSizeInBytes`.
    #
    # - `Headers`. The keys are header names, which you specify as you want them sent.
    #
    # - `Authentication`, with exactly one of `ApiKey` (with `HeaderName` and `SecretArn`),
    # `BearerToken` (with `SecretArn`), or `HttpBasic` (with `Username` and `SecretArn`).
    #
    # The same rules apply as for `otlpDestination` in
    # [PutSubscriptionFilter](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_PutSubscriptionFilter.html).
    # The secret and its key must allow CloudWatch Logs to read them, as described in
    # [HttpAuthentication](https://docs.aws.amazon.com/AmazonCloudWatchLogs/latest/APIReference/API_HttpAuthentication.html).
    # Before it creates the policy, CloudWatch Logs validates the configuration, checks that both you
    # and CloudWatch Logs can read the secret, and sends a test request to each endpoint. The policy
    # is created only if all checks succeed.
    #
    # - **FilterPattern** A filter pattern for subscribing to a filtered stream of log events.
    #
    # - **Distribution** The method used to distribute log data to the destination. By default, log
    # data is grouped by log stream, but the grouping can be set to `Random` for a more even
    # distribution. This property is only applicable when the destination is an Kinesis Data Streams
    # data stream.
    #
    # - **FieldSelectionCriteria** To send only some signals to an OTLP endpoint, test `@data_format`
    # in this field. For example, `@data_format = "AWS-OTEL-TRACE-V1"` sends only spans. If you
    # specify only a `LogsEndpoint` or only a `TracesEndpoint`, this field is required and must
    # exclude the signal that has no endpoint. `EmitSystemFields` can't be used with
    # `OtlpDestination`.
    #
    # **Transformer policy**
    #
    # A transformer policy must include one JSON block with the array of processors and their
    # configurations. For more information about available processors, see [ Processors that you can
    # use](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/CloudWatch-Logs-Transformation.html).
    #
    # **Field index policy**
    #
    # A field index filter policy can include the following attribute in a JSON block:
    #
    # - **Fields** The array of field indexes to create.
    #
    # - **FieldsV2** The object of field indexes to create along with it's type.
    #
    # It must contain at least one field index.
    #
    # The following is an example of an index policy document that creates indexes with different
    # types.
    #
    # `"policyDocument": "{ \"Fields\": [ \"TransactionId\" ], \"FieldsV2\": {\"RequestId\":
    # {\"type\": \"FIELD_INDEX\"}, \"APIName\": {\"type\": \"FACET\"}, \"StatusCode\": {\"type\":
    # \"FACET\"}}}"`
    #
    # You can use `FieldsV2` to specify the type for each field. Supported types are `FIELD_INDEX` and
    # `FACET`. Field names within `Fields` and `FieldsV2` must be mutually exclusive.
    #
    # **Retention policy**
    #
    # A retention policy must include the following attributes in a JSON block:
    #
    # retentionInDays The number of days to retain log events. Valid values are 30, 60, 90, 120, 150,
    # 180, 365, 400, 545, 731, 1096, 1827, 2192, 2557, 2922, 3288, and 3653. To retain log events
    # indefinitely, specify the string `NEVER_EXPIRE`.
    #
    # enforcementMode Specifies which log groups the policy applies to. Valid values are `NEW_ONLY`
    # and `RETROACTIVE`.
    #
    # `RETROACTIVE` applies the policy to every log group that matches the selection criteria,
    # including log groups that existed before you created the policy.
    #
    # `NEW_ONLY` applies the policy only to log groups that are created after you create the policy.
    # Log groups that already existed when you created the policy keep their own retention period.
    #
    # The following is an example of a retention policy document.
    #
    # `"policyDocument": "{\"retentionInDays\": 90, \"enforcementMode\": \"RETROACTIVE\"}"`
    @[JSON::Field(key: "policyDocument")]
    property policy_document : String

    # The type of policy that you're creating or updating.
    @[JSON::Field(key: "policyType", converter: ACWL::PolicyType)]
    property policy_type : PolicyType

    # Currently the only valid value for this parameter is `ALL`, which specifies that the data
    # protection policy applies to all log groups in the account. If you omit this parameter, the
    # default of `ALL` is used.
    @[JSON::Field(key: "scope", converter: ACWL::Scope)]
    property scope : Scope | Nil

    # Use this parameter to apply the new policy to a subset of log groups in the account or a data
    # source name and type combination.
    #
    # Specifying `selectionCriteria` is valid only when you specify `SUBSCRIPTION_FILTER_POLICY`,
    # `FIELD_INDEX_POLICY`, `TRANSFORMER_POLICY`, or `RETENTION_POLICY` for `policyType`.
    #
    # - If `policyType` is `SUBSCRIPTION_FILTER_POLICY`, the only supported `selectionCriteria` filter
    # is `LogGroupName NOT IN []`
    #
    # - If `policyType` is `TRANSFORMER_POLICY`, the only supported `selectionCriteria` filter is
    # `LogGroupNamePrefix`
    #
    # - If `policyType` is `FIELD_INDEX_POLICY`, the supported `selectionCriteria` filters are:
    #
    # - `LogGroupNamePrefix`
    #
    # - `DataSourceName` AND `DataSourceType`
    #
    # When you specify `selectionCriteria` for a field index policy you can use either
    # `LogGroupNamePrefix` by itself or `DataSourceName` and `DataSourceType` together.
    #
    # - If `policyType` is `RETENTION_POLICY`, the only supported `selectionCriteria` filter is
    # `LogGroupNamePrefix`. If you omit `selectionCriteria`, the retention policy applies to all log
    # groups in the account.
    #
    # The `selectionCriteria` string can be up to 25KB in length. The length is determined by using
    # its UTF-8 bytes.
    #
    # Using the `selectionCriteria` parameter with `SUBSCRIPTION_FILTER_POLICY` is useful to help
    # prevent infinite loops. For more information, see [Log recursion
    # prevention](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/Subscriptions-recursion-prevention.html).
    @[JSON::Field(key: "selectionCriteria")]
    property selection_criteria : String | Nil

    # Specifies whether to preview the impact of the policy without creating or updating it. If you
    # specify `true`, CloudWatch Logs validates the request, does not save the policy, and returns the
    # estimated impact in `dryRunResult` instead of `accountPolicy`. The default is `false`.
    #
    # Specifying `dryRun` is valid only when you specify `RETENTION_POLICY` for `policyType`. Only one
    # dry run can be in progress for an account at a time.
    @[JSON::Field(key: "dryRun")]
    property dry_run : Bool | Nil

    def initialize(
      @policy_name : String,
      @policy_document : String,
      @policy_type : PolicyType,
      @scope : Scope | Nil = nil,
      @selection_criteria : String | Nil = nil,
      @dry_run : Bool | Nil = nil,
    )
    end

    def validate! : Nil
    end

    def_equals_and_hash(@policy_name, @policy_document, @policy_type, @scope, @selection_criteria, @dry_run)
  end
end
