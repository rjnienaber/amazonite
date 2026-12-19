private alias Core = Amazonite::Core

module Amazonite::CloudWatchLogs
  # The configuration for delivering log events to an HTTPS endpoint that accepts OpenTelemetry
  # Protocol (OTLP) data over HTTP. CloudWatch Logs sends gzip-compressed protobuf payloads.
  #
  # Each signal that the subscription filter delivers needs a URL. Spans, which are log events whose
  # `@data_format` is `AWS-OTEL-TRACE-V1`, go to `tracesEndpoint`, or to `endpoint` with
  # `/v1/traces` appended. All other log events go to `logsEndpoint`, or to `endpoint` with
  # `/v1/logs` appended. Unless `fieldSelectionCriteria` limits `@data_format`, the filter delivers
  # both signals, so specify `endpoint` or both `logsEndpoint` and `tracesEndpoint`.
  #
  # Each URL must use HTTPS on port 443 or 4318, and must name a DNS host that resolves only to
  # public IP addresses. A URL can't be an IP address, and can't contain user information, a query
  # string, or a fragment. URLs can't point to CloudWatch Logs or X-Ray endpoints. CloudWatch Logs
  # doesn't follow HTTP redirects.
  class OtlpDestinationConfiguration
    include JSON::Serializable

    # The base HTTPS URL of the OTLP endpoint. CloudWatch Logs appends `/v1/logs` for logs and
    # `/v1/traces` for traces. If you also specify `logsEndpoint` or `tracesEndpoint`, that URL is
    # used for its signal instead.
    @[JSON::Field(key: "endpoint")]
    property endpoint : String | Nil

    # The full HTTPS URL to send logs to. CloudWatch Logs uses this URL exactly as given. If you
    # specify both `endpoint` and `logsEndpoint`, logs are sent to `logsEndpoint`.
    @[JSON::Field(key: "logsEndpoint")]
    property logs_endpoint : String | Nil

    # The full HTTPS URL to send traces to. CloudWatch Logs uses this URL exactly as given. If you
    # specify both `endpoint` and `tracesEndpoint`, traces are sent to `tracesEndpoint`.
    @[JSON::Field(key: "tracesEndpoint")]
    property traces_endpoint : String | Nil

    # The maximum uncompressed size, in bytes, of the body of one request to the endpoint. Valid
    # values are from 65,536 to 4,194,304. The default is 1,048,576.
    @[JSON::Field(key: "maxPayloadSizeInBytes")]
    property max_payload_size_in_bytes : Int32 | Nil

    # Up to 20 additional HTTP headers to send with every request, for example vendor-specific
    # settings. Header names can't be standard HTTP header names, can't start with `x-amz-` or
    # `proxy-`, and can't be the header that `authentication` sets. Don't use headers for credentials.
    # Use `authentication` instead.
    @[JSON::Field(key: "headers")]
    property headers : Hash(String, String) | Nil

    # How CloudWatch Logs authenticates to the endpoint. The credential is stored in Secrets Manager,
    # and the subscription filter stores only the ARN of the secret.
    @[JSON::Field(key: "authentication")]
    property authentication : HttpAuthentication

    def initialize(
      @authentication : HttpAuthentication,
      @endpoint : String | Nil = nil,
      @logs_endpoint : String | Nil = nil,
      @traces_endpoint : String | Nil = nil,
      @max_payload_size_in_bytes : Int32 | Nil = nil,
      @headers : Hash(String, String) | Nil = nil,
    )
    end

    def validate! : Nil
      if value = @endpoint
        raise Core::ValidationError.new("endpoint length must be >= 9") if value.size < 9
        raise Core::ValidationError.new("endpoint length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("endpoint does not match the required pattern") unless value.matches?(Regex.new("^https://[^\\x00-\\x20\\x7F\\x80-\\x9F\\xA0\u1680\u2000-\u200A\u2028\u2029\u202F\u205F\u3000]+$"))
      end

      if value = @logs_endpoint
        raise Core::ValidationError.new("logsEndpoint length must be >= 9") if value.size < 9
        raise Core::ValidationError.new("logsEndpoint length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("logsEndpoint does not match the required pattern") unless value.matches?(Regex.new("^https://[^\\x00-\\x20\\x7F\\x80-\\x9F\\xA0\u1680\u2000-\u200A\u2028\u2029\u202F\u205F\u3000]+$"))
      end

      if value = @traces_endpoint
        raise Core::ValidationError.new("tracesEndpoint length must be >= 9") if value.size < 9
        raise Core::ValidationError.new("tracesEndpoint length must be <= 2048") if value.size > 2048
        raise Core::ValidationError.new("tracesEndpoint does not match the required pattern") unless value.matches?(Regex.new("^https://[^\\x00-\\x20\\x7F\\x80-\\x9F\\xA0\u1680\u2000-\u200A\u2028\u2029\u202F\u205F\u3000]+$"))
      end

      if value = @max_payload_size_in_bytes
        raise Core::ValidationError.new("maxPayloadSizeInBytes value must be >= 65536") if value < 65536
        raise Core::ValidationError.new("maxPayloadSizeInBytes value must be <= 4194304") if value > 4194304
      end

      if value = @headers
        raise Core::ValidationError.new("headers must have at least 0 entry(s)") if value.size < 0
        raise Core::ValidationError.new("headers must have at most 20 entry(s)") if value.size > 20
      end

      if value = @authentication
        value.validate!
      end
    end

    def_equals_and_hash(@endpoint, @logs_endpoint, @traces_endpoint, @max_payload_size_in_bytes, @headers, @authentication)
  end
end
