# Experimental runtime guide

The runtime targets UCP 2026-08-25. Requiring `ucp` performs no network I/O. Use business and platform URLs you control or trust. In an application that accepts merchant URLs from users, authorize destinations before assigning credentials or sending personal data.

## Try the complete local flow

From the repository root, install the development bundle and WEBrick in the same Ruby environment, then run `tools/merchant_checks`. The launcher starts WEBrick on 127.0.0.1 port 9292, runs [the client](../examples/merchant/client.rb), and stops the server. Set PORT to choose another unused port. The simulated flow searches for a mug, creates a cart, converts it to a checkout, completes it with an empty instrument list, then retrieves its order.

The example merchant is outside the gem. The Rack app translates requests, checks negotiated capabilities, validates data, and serializes idempotent writes. Its in-memory store implements pricing, inventory, carts, checkout, order lookup and basic shipping. It accepts an empty instrument list or the conformance suite's explicit mock token. It never contacts a processor. The demo uses fixed test identities, shares state, and stops accepting new idempotency keys after 1,000 entries. Use synthetic data only. Restart to reset.

## Connect a client

```ruby
require "ucp"

client = UCP::Client.new(
  business_url: ENV.fetch("UCP_BUSINESS_ORIGIN"),
  platform_profile_url: ENV.fetch("UCP_PLATFORM_PROFILE"),
  http: UCP::HTTP.new(timeout: 5, max_bytes: 1_048_576),
  retries: 1
)
if client.capabilities.key?("dev.ucp.shopping.catalog.search")
  results = client.call(:search_catalog, payload: { query: "mug" })
  puts results.products.size
end
```

The client fetches the advertised platform document unless supplied as `platform:`. Business discovery starts at `/.well-known/ucp` and follows the matching supported_versions entry when required. A leaf must match the requested date and cannot itself advertise other versions. Inject `discovery:` to share a cache. Discovery defaults to 128 entries and a 60-second lifetime, shortened by origin freshness directives. Conditional reads use ETag and Last-Modified. Pass `refresh: true` to Discovery#fetch to revalidate. HTTP redirects are rejected.

`client.negotiate` projects the highest exact mutual capability version, removes orphaned extensions transitively, and checks registered dependency ranges. Services match by name, transport and version. Payment handlers match by name and version. This does not authorize any instrument. The client chooses the first matching REST service for the operation and the pinned date. An explicit business response registry must confirm the root and determines which negotiated extensions apply. A response omitting that optional schema field uses the predicted set.

All 16 REST operation IDs in the [manifest](../schemas/manifest.json) are accepted by `client.call`. Pass path IDs through `id:`, bodies through `payload:` and an optional stable retry key through `idempotency_key:`. No pinned operation declares query parameters. Cart and checkout expose create, get, update and cancel. Checkout also exposes complete. Supply a positional payload hash to create, update and complete. Completion is always an explicit application action. To convert a cart, send `{ cart_id: cart.id, line_items: [] }` as in the pinned [cart example](https://github.com/Universal-Commerce-Protocol/ucp/blob/cfba1e743f3ef364657b9d4e414f973cadc76f9d/docs/specification/shopping/cart/index.md). The reference server also accepts cart-only input by resolving the cart before validation.

The transport generates Request-Id, UCP-Agent and applicable Idempotency-Key headers. Retain a random UUID across identical manual retries and replace it after payload changes. Automatic retries default to zero, are capped at three and apply only to GET transport failures. Pass a compatible `http:` object with keyword `call(method:, url:, headers:, body: nil)` returning UCP::HTTP::Response with lowercase headers. Custom adapters own all connection protections. Set `logger:` to an object accepting `info(hash)` for operation name, outcome and error class only.

## Extensions and validation

Validation uses the bundled shopping OpenAPI artifact. The client checks namespace authority and gates cart conversion, discounts, fulfillment, AP2 and loyalty fields. Register trusted local constraints before sharing a client.

```ruby
require "ucp"

extensions = UCP::Extensions::Registry.new
extensions.register(
  name: "com.example.club",
  schema: {
    "$defs" => {
      "dev.ucp.shopping.checkout" => {
        properties: { "com.example.club" => { type: "string" } }
      }
    }
  }
)
```

For a reviewed remote overlay, call `extensions.register_from(name: name, url: url, sha256: expected_digest)` with a SHA-256 digest obtained independently of discovery. Namespace authority and the pinned bytes are checked before registration. Active third-party extensions need explicit registration. Pass `extensions:` to Client. Registered whole-payload constraints or root-specific $defs apply alongside core validation in both directions. Local allOf and inclusive requires ranges are supported. Registration rejects references. Unknown fields survive where the base schema permits. The client does not download and compile arbitrary merchant schemas, implement direction-specific vendor annotations or enforce every nested extension rule. Use only profiles covered by the pinned artifact and reviewed local constraints. Full dynamic profile composition remains outside this release.

## Authentication

Supply `auth: UCP::Bearer.new(origin: api_origin) { token_provider.call }` for HTTPS origin-bound bearer authentication. Acquire and refresh tokens in the application. For signatures, supply `signatures: { signer: signer, verifier: verifier }` to Client. Each is independently optional. A configured verifier requires every response to verify. Without one, response signatures are unchecked.

```ruby
require "ucp"
require "openssl"

profile = ENV.fetch("UCP_SIGNER_PROFILE")
keys = UCP::Signatures::KeySet.new(profile_url: profile)
verifier = UCP::Signatures::Verifier.new(profile_url: profile, keys: keys)
receiver = UCP::Webhooks.new(url: ENV.fetch("UCP_ORDER_WEBHOOK"), verifier: verifier)
# In the POST handler, use the original bytes and one value per HTTP field.
# order = receiver.receive(headers: headers, body: raw_body)
```

Pin the expected profile out of band. KeySet reads its keys array or an explicitly configured trusted `jwks_url:` over HTTPS. Reuse one instance per identity. It refreshes after 60 seconds. Never use a request header to choose the trusted profile. To sign requests, initialize `UCP::Signatures::Signer.new(key: ec_private_key, kid: key_id)` with a P-256 OpenSSL key.

The supported [RFC 9421](https://www.rfc-editor.org/rfc/rfc9421.html) subset is one ES256 signature, simple lowercase components, keyid, mandatory created, optional expires and optional ecdsa-p256-sha256 algorithm. The lifetime is at most 300 seconds. [RFC 9530](https://www.rfc-editor.org/rfc/rfc9530.html) SHA-256 digests cover the raw body. Unsupported parameter forms, multiple signatures, keyid-only inputs, Web Bot Auth and Signature-Agent are rejected. Signing keys can overlap during rotation. No automatic OAuth grants, mTLS, directory discovery, or key generation are provided.

Webhook processing requires signed Webhook-Id and Webhook-Timestamp and a valid Order. The default replay store claims a UUID for 24 hours within one process, with a maximum of 10,000 entries. Supply a durable atomic `claim!(id, now)` that raises on reuse or failure for multi-process delivery. Arrange durable processing and retry recovery separately.

## Errors

All SDK errors inherit UCP::Error. ConfigurationError covers invalid options. DiscoveryError wraps failed profile reads. UnsupportedVersionError and UnsupportedCapabilityError signal negotiation failures. ValidationError carries structured errors. TransportError indicates a blocked destination or failed connection. AuthenticationError includes SignatureError. ProtocolError exposes status, code and request_id. Inspect structured fields selectively and avoid logging underlying exceptions or payloads.
