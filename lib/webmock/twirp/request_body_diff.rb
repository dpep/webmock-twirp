using WebMock::Twirp::Refinements

module WebMock
  module Twirp
    module RequestBodyDiff
      def body_diff
        attrs = request_stub.with_attrs
        request = request_signature.twirp_request
        return {} unless attrs && !attrs.is_a?(Proc) && request

        Hashdiff.diff(request.normalized_hash, attrs) do |_path, actual, expected|
          # a regexp that matches is not a difference
          true if expected.is_a?(Regexp) && actual.is_a?(String) && expected.match?(actual)
        end
      end
    end
  end
end

# hijack creation of Twirp snippets
module WebMock
  class RequestBodyDiff
    def self.new(request_signature, request_stub)
      super.tap do |instance|
        if request_signature.proto_headers? && request_stub.is_a?(WebMock::Twirp::RequestStub)
          instance.extend(WebMock::Twirp::RequestBodyDiff)
        end
      end
    end
  end
end
