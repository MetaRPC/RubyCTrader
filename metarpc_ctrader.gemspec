# frozen_string_literal: true

require_relative "lib/metarpc_ctrader/version"

Gem::Specification.new do |spec|
  spec.name          = "metarpc_ctrader"
  spec.version       = MetaRPC::CTrader::VERSION
  spec.authors       = ["MetaRPC"]

  spec.summary       = "Ruby SDK for the MetaRPC CTrader API"
  spec.description   = "Ruby gRPC client for the MetaRPC CTrader API (ct.mrpc.pro): accounts, quotes, history, streaming and trading."
  spec.homepage      = "https://mrpc.pro"
  spec.license       = "MIT"
  spec.metadata      = { "source_code_uri" => "https://github.com/MetaRPC/RubyCTrader", "rubygems_mfa_required" => "true" }

  spec.files         = Dir["lib/**/*.rb", "package/**/*.rb", "README.md", "LICENSE"]
  # package/ holds the generated *_pb.rb files, which require each other by bare file name.
  spec.require_paths = ["lib", "package"]

  spec.required_ruby_version = ">= 3.2"

  spec.add_dependency "bigdecimal", ">= 3.1", "< 5"
  spec.add_dependency "google-protobuf", ">= 4.26", "< 5"
  spec.add_dependency "grpc", ">= 1.60", "< 2"
end
