private alias Core = Amazonite::Core

module Amazonite::Sts
  # Contains the response to a successful GetTrustBundles request.
  class GetTrustBundlesResponse
    # The trust bundles for the provider, one for each trust domain. Currently, this list contains one
    # trust bundle, for the trust domain of the provider.
    property trust_bundles : Array(TrustBundleEntry) | Nil

    def initialize(
      @trust_bundles : Array(TrustBundleEntry) | Nil = nil,
    )
    end

    def to_query_params(prefix : String) : Array({String, String})
      params = [] of {String, String}

      (@trust_bundles || [] of TrustBundleEntry).each_with_index(1) do |item, i|
        params.concat(item.to_query_params("#{prefix}TrustBundles.member.#{i}."))
      end
      params
    end

    def self.from_xml(node : XML::Node) : self
      new(
        trust_bundles: node.xpath_nodes("*[local-name()='TrustBundles']/*[local-name()='member']").map { |n| TrustBundleEntry.from_xml(n) },
      )
    end

    def validate! : Nil
      if value = @trust_bundles
        value.each(&.validate!)
      end
    end

    def_equals_and_hash(@trust_bundles)
  end
end
