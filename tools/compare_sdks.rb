# frozen_string_literal: true

require "json"
require "digest"

expected = JSON.parse(File.read("schemas/openapi.json")).fetch("components").fetch("schemas")
abort "Pass Python and JS openapi.json paths" unless ARGV.size == 2
ARGV.each do |file|
  abort "Unexpected SDK artifact" unless Digest::SHA256.file(file).hexdigest ==
                                         "17204a0f53739d9ccd58ae9ea9516cc0920758e72f817590cab966b89e946a86"

  actual = JSON.parse(File.read(file)).fetch("components").fetch("schemas")
  extra = actual.keys - expected.keys
  changed = expected.keys.reject { |key| actual[key] == expected[key] }
  abort "Unexpected schema differences" unless extra.sort == %w[AskRequest AskResponse Conversation
                                                                ResponseAskSchema] &&
                                               changed == ["Link"]

  puts "#{file} — #{expected.length - changed.length} identical, changed #{changed.join}, extra #{extra.join(', ')}"
end
