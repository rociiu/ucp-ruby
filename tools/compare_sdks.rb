# frozen_string_literal: true

require "json"
require "digest"

expected = JSON.parse(File.read("schemas/openapi.json"))
abort "Pass Python and JS openapi.json paths" unless ARGV.size == 2
ARGV.each do |file|
  abort "Unexpected SDK artifact" unless Digest::SHA256.file(file).hexdigest ==
                                         "17204a0f53739d9ccd58ae9ea9516cc0920758e72f817590cab966b89e946a86"

  actual = JSON.parse(File.read(file))
  abort "OpenAPI mismatch in #{file}" unless actual == expected

  puts "#{file} — full document matches (#{actual.dig('components', 'schemas').length} schemas)"
end
