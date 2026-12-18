describe WebMock::Twirp::RequestSignature do
  let(:client) { EchoClient.new("http://localhost/twirp") }
  let(:twirp_request) { EchoRequest.new(msg: "woof") }
  let(:request) do
    capture_request { client.echo(twirp_request) }
  end

  context "with a standard request" do
    subject(:request) do
      capture_request { Faraday.get("http://example.com") }
    end

    it "has no Twirp details" do
      expect(request.twirp_client).to be_nil
      expect(request.twirp_rpc).to be_nil
      expect(request.twirp_request).to be_nil
    end

    it { expect(request.to_s).to start_with("GET http://example.com/ with headers") }
  end

  describe "#twirp_client" do
    subject { request.twirp_client }

    it { is_expected.to be < ::Twirp::Client }
    it { is_expected.to be EchoClient }
  end

  describe "#twirp_rpc" do
    subject { request.twirp_rpc }

    it { is_expected.to be_a(Hash) }
    it { is_expected.to eq(EchoClient.rpcs["Echo"]) }
  end

  describe "#twirp_request" do
    subject { request.twirp_request }

    it { is_expected.to be_a(EchoRequest) }
    it { is_expected.to eq(twirp_request) }
  end

  describe "#dup" do
    subject(:copy) { request.dup }

    it "keeps the Twirp extension" do
      expect(copy.twirp_request).to eq(twirp_request)
    end
  end

  describe "#clone" do
    subject(:copy) { request.clone }

    it "keeps the Twirp extension" do
      expect(copy.twirp_request).to eq(twirp_request)
    end
  end

  describe "#to_s" do
    subject { request.to_s }
    # Twirp EchoClient(http://localhost/twirp/Echo/Echo).echo(msg: "woof")

    it "is Twirpy" do
      is_expected.to match(
        %r{EchoClient\(.*\).echo\(msg: "woof"\)}
      )
    end

    it "gets used to display stub failures" do
      expect { client.echo(twirp_request) }.to raise_error(
        %r{EchoClient\(.*\).echo\(msg: "woof"\)}
      )
    end

    it "does not change non-twirp stub failures" do
      expect {
        Faraday.get('http://example.com')
      }.to raise_error(
        %r{stub_request\(:get, "http://example.com/"\)}
      )
    end
  end
end
