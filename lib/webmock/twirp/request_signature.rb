using WebMock::Twirp::Refinements

module WebMock
  module Twirp
    module RequestSignature
      def twirp_client
        return unless proto_headers?

        @twirp_client ||= begin
          service_full_name, rpc_name = uri.path.split("/").last(2)

          # find matching client
          client = ObjectSpace.each_object(::Twirp::Client.singleton_class).find do |obj|
            next unless obj < ::Twirp::Client && obj.name
            obj.service_full_name == service_full_name && obj.rpcs.key?(rpc_name)
          end
        end
      end

      def twirp_rpc
        @twirp_rpc ||= begin
          rpc_name = uri.path.split("/").last
          client = twirp_client.rpcs[rpc_name] if twirp_client
        end
      end

      def twirp_request
        twirp_rpc[:input_class].decode(body) if twirp_rpc
      end

      def to_s
        return super unless twirp_rpc

        uri = WebMock::Util::URI.strip_default_port_from_uri_string(self.uri.to_s)
        params = twirp_request.normalized_hash.map do |k, v|
          "#{k}: #{v.inspect}"
        end.join(", ")

        string = "#{twirp_client}(#{uri})"
        string << ".#{twirp_rpc[:ruby_method]}"
        string << "(#{params.empty? ? "{}" : params})"

        string
      end
    end
  end
end

WebMock::RequestSignature.prepend(WebMock::Twirp::RequestSignature)
