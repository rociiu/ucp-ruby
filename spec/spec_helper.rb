# frozen_string_literal: true

require "simplecov"
SimpleCov.start do
  root Dir.pwd
  add_filter { |source| !source.filename.start_with?(File.expand_path("lib/")) }
  add_filter "/lib/ucp/models.rb"
  enable_coverage :branch
  minimum_coverage line: 95
end
require "ucp"
