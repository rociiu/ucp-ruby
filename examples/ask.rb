# frozen_string_literal: true

require "ucp"

response = UCP::Models::AskResponse.from_json(<<~JSON)
  {"ucp":{"version":"2026-08-25"},"answer":{"plain":"Yes, in blue."},"conversation":{"id":"c1"}}
JSON
UCP::Validation.validate!(response, schema: "AskResponse")
puts response.answer.fetch("plain")

follow_up = UCP::Models::AskRequest.new(query: "Which sizes?", conversation: response.conversation)
UCP::Validation.validate!(follow_up, schema: "AskRequest")
puts follow_up.to_json
