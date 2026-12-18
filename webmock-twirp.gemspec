require_relative "lib/webmock/twirp/version"

Gem::Specification.new do |s|
  s.authors     = ["Daniel Pepper"]
  s.description = "Twirp support for WebMock"
  s.files       = `git ls-files * ':!:spec' ':!:gemfiles' ':!:Gemfile*' ':!:service.rb'`.split("\n")
  s.homepage    = "https://github.com/dpep/webmock-twirp"
  s.license     = "MIT"
  s.name        = "webmock-twirp"
  s.summary     = "WebMock::Twirp"
  s.version     = WebMock::Twirp::VERSION

  s.required_ruby_version = ">= 3.3"

  s.add_dependency "webmock", ">= 3"
  s.add_dependency "twirp", ">= 1"
  s.add_dependency "hashdiff", ">= 0.4", "< 3"

  s.add_development_dependency "debug"
  s.add_development_dependency "rack"
  s.add_development_dependency "rake"
  s.add_development_dependency "rspec"
  s.add_development_dependency "simplecov", ">= 1"
  s.add_development_dependency "webrick"
end
