# ucp-ruby

A specification-driven Ruby SDK for the [Universal Commerce Protocol](https://ucp.dev) (UCP). Parse shopping payloads, read generated Ruby objects, and check wire data against the bundled OpenAPI schemas.

Independent community project maintained at [rociiu/ucp-ruby](https://github.com/rociiu/ucp-ruby). No official affiliation or endorsement.

**Initial release · UCP 2026-08-25 · Ruby 3.2+**. Use a maintained Ruby for deployment. Models and validation work offline. The optional REST client uses Ruby’s HTTP and OpenSSL libraries. The CI matrix targets 3.2 through 3.4 and 4.0.

## Install

Install from RubyGems with `gem install ucp-ruby`, or add this line to your Gemfile and run `bundle install`.

```ruby
gem "ucp-ruby", "~> 20260825.0"
```

The first version component identifies the UCP specification date. This constraint accepts SDK updates for UCP 2026-08-25. Review protocol changes before upgrading to another date. Use `UCP::VERSION` for the gem version and `UCP::SPEC_VERSION` for the wire version.

Bundler can load the SDK by gem name. In standalone scripts use `require "ucp"`. The examples below run from a source checkout after `bundle install`.

## Check a request

```ruby
require "ucp"

request = UCP::Models::CheckoutCreateRequest.new(
  line_items: [{ item: { id: "sku_1" }, quantity: 1 }]
)
UCP::Validation.validate!(request, schema: "CheckoutCreateRequest")
puts request.line_items.first.item.id
puts request.to_json
```

Run `bundle exec ruby examples/checkout.rb` to try it locally. No order is submitted.

Run `bundle exec ruby examples/ask.rb` to validate an Ask response and build a follow-up question with the returned conversation ID. Sanitize rich text before rendering it.

## Read wire data

```ruby
require "ucp"

checkout = UCP::Models::Checkout.from_json('{"id":"c1","com.example.ext":null}')
checkout.id                # => "c1"
checkout.extra_properties  # => {"com.example.ext"=>nil}
result = UCP::Validation.validate(checkout.to_h, schema: "Checkout")
result.valid?              # => false
result.errors.first.constraint # => "required"
```

The second example is deliberately incomplete. Construction preserves input. Validation checks structure. Check peer versions explicitly with `UCP::Specification.check!(version)`. Authentication, negotiated capability rules and business checks remain the application's responsibility.

## Coverage

The [inventory](schemas/manifest.json) covers 270 components including Ask, cart, catalog, checkout, fulfillment, discounts, orders, locations, profiles and payment structures. The experimental runtime includes profile discovery, negotiation, 16 REST operations, OAuth bearer hooks, a restricted ES256 signature implementation and signed order webhook verification.

The runtime supports a subset of HTTP signatures and reviewed extension schemas. The default webhook replay store is process-local. Review the [runtime guide](docs/runtime.md) before handling sensitive data. The SDK has not undergone an independent security audit or full merchant conformance testing.

## Run a local checkout

Install WEBrick alongside the development bundle, then run `tools/merchant_checks`. It starts a loopback merchant and exercises search, cart conversion, simulated completion and order retrieval. No real payment is processed.

* [Runtime guide](docs/runtime.md) covers client setup, authentication, extension limits and the demo merchant.
* [Integration decisions](docs/integrations.md) evaluates optional transports and commerce adapters.
* [Models and validation](docs/core.md) explains nested data, extensions, unions, RBS and errors.
* [Research and compatibility](docs/research.md) compares the [tagged spec](https://github.com/Universal-Commerce-Protocol/ucp/tree/v2026-08-25) and official releases.
* [Generation](docs/generation.md) describes the lock, compiler and upgrades.
* [Verification report](docs/report.md) records local results and limitations.

## Development

Run `bundle exec rake schemas:verify spec types lint build` for offline checks after dependency installation. To regenerate from source, run `bundle exec rake schemas:sync schemas:compile schemas:generate`, then verify in a fresh Rake process. Only recompilation needs Rust. See [contributing](CONTRIBUTING.md) and [security](SECURITY.md).

Licensed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for upstream attribution.
