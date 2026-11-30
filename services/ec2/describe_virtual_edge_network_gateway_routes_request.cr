private alias Core = Amazonite::Core

module Amazonite::EC2
  class DescribeVirtualEdgeNetworkGatewayRoutesRequest
    # Checks whether you have the required permissions for the action, without actually making the
    # request, and provides an error response. If you have the required permissions, the error
    # response is `DryRunOperation`. Otherwise, it is `UnauthorizedOperation`.
    property dry_run : Bool | Nil

    # The filters. The following are the possible values:
    #
    # - `ipv4-destination-cidr-block` – The IPv4 destination CIDR block of the route.
    #
    # - `ipv6-destination-cidr-block` – The IPv6 destination CIDR block of the route.
    #
    # - `mtu` – The maximum transmission unit (MTU) of the route (`1500` | `8500`).
    #
    # - `owner-id` – The ID of the Amazon Web Services account that owns the route.
    #
    # - `reachability-scope` – A reachability scope of the route (`internet` | `aws-global-network`).
    #
    # - `route-preference` – The preference used to choose between routes to the same destination,
    # where a lower value wins.
    #
    # - `target-type` – The target type of the route (`blackhole` | `internet` | `subnet`).
    #
    # - `target.ipv4-address` – The IPv4 address of a route target.
    #
    # - `target.ipv6-address` – The IPv6 address of a route target.
    #
    # - `target.secondary-interface-id` – The ID of the secondary interface of a route target.
    #
    # - `target.secondary-subnet-id` – The ID of the secondary subnet of a route target.
    #
    # - `target.weight` – The weight of a route target.
    #
    # - `virtual-edge-network-gateway-route-table-id` – The ID of the virtual edge network gateway
    # route table.
    property filters : Array(Filter) | Nil

    # The maximum number of results to return with a single call. To retrieve the remaining results,
    # make another call with the returned `nextToken` value.
    property max_results : Int32 | Nil

    # The token for the next page of results.
    property next_token : String | Nil

    def initialize(
      @dry_run : Bool | Nil = nil,
      @filters : Array(Filter) | Nil = nil,
      @max_results : Int32 | Nil = nil,
      @next_token : String | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      if value = @dry_run
        params << {"#{prefix}DryRun", Core::QueryValue.bool(value)}
      end

      (@filters || [] of Filter).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}Filter.#{i}."))
      end

      if value = @max_results
        params << {"#{prefix}MaxResults", value.to_s}
      end

      if value = @next_token
        params << {"#{prefix}NextToken", value}
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        dry_run: Core::XMLValue.bool(node.xpath_node("*[local-name()='DryRun']")),
        filters: node.xpath_nodes("*[local-name()='Filter']/*[local-name()='Filter']").map { |n| Filter.from_xml(n) },
        max_results: Core::XMLValue.i32(node.xpath_node("*[local-name()='MaxResults']")),
        next_token: Core::XMLValue.string(node.xpath_node("*[local-name()='NextToken']")),
      )
    end

    def validate! : Nil
      if value = @filters
        value.each(&.validate!)
      end

      if value = @max_results
        raise Core::ValidationError.new("MaxResults value must be >= 5") if value < 5
        raise Core::ValidationError.new("MaxResults value must be <= 1000") if value > 1000
      end
    end

    def_equals_and_hash(@dry_run, @filters, @max_results, @next_token)
  end
end
