# frozen_string_literal: true

require_relative "lib/ucp/version"

Gem::Specification.new do |spec|
  spec.name = "ucp-ruby"
  spec.version = UCP::VERSION
  spec.authors = ["rociiu and contributors"]
  spec.summary = "A specification-driven Ruby SDK for the Universal Commerce Protocol (UCP), with " \
                 "generated models, schema validation, and idiomatic Ruby APIs for agentic commerce."
  spec.homepage = "https://github.com/rociiu/ucp-ruby"
  spec.license = "Apache-2.0"
  spec.required_ruby_version = ">= 3.2"
  spec.files = Dir["lib/**/*.rb", "sig/**/*.rbs", "schemas/*.json", "docs/*.md",
                   "ucp-lock.json", "README.md", "LICENSE", "NOTICE", "CHANGELOG.md"]
  spec.add_dependency "json", ">= 2.21.2", "< 3"
  spec.add_dependency "json_schemer", "~> 2.4"
  spec.metadata = {
    "rubygems_mfa_required" => "true",
    "source_code_uri" => "#{spec.homepage}/tree/v#{spec.version}",
    "changelog_uri" => "#{spec.homepage}/blob/v#{spec.version}/CHANGELOG.md",
    "documentation_uri" => "#{spec.homepage}/blob/v#{spec.version}/README.md",
    "bug_tracker_uri" => "#{spec.homepage}/issues"
  }
end
