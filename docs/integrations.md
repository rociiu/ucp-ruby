# Integration decisions and upstream proposals

## Transport and framework scope

The [pinned transport specification](https://github.com/Universal-Commerce-Protocol/ucp/blob/cfba1e743f3ef364657b9d4e414f973cadc76f9d/docs/specification/overview/index.md#transport-layer) supports multiple service bindings. REST is the only runnable binding here. MCP would require tool discovery, JSON-RPC error mapping, cancellation, session management and authenticated metadata. A2A needs task and message lifecycle handling. Embedded checkout requires a browser host, origin policy and a secure message channel. The bundled envelope types are available for experiments. Defer those transports until there is a compatible peer and a dedicated interoperability suite.

The [Rack example](../examples/merchant/app.rb) separates the HTTP boundary from [business operations](../examples/merchant/store.rb). Replace the demo store with an adapter implementing execute and hydrate. A production implementation needs authenticated tenant isolation, transaction-scoped reservations, durable idempotency, payment authorization outside this library and post-commit delivery. Configure a request limit at the HTTP server before buffering bodies. The local WEBrick launcher is a development convenience.

[Rails can mount Rack apps](https://guides.rubyonrails.org/rails_on_rack.html). For a real integration, keep profile caching and per-request identity separate. Verify webhooks before parsing parameters, persist verified events and deduplication keys transactionally, and process them through the host job system. No Rails dependency, engine or initializer is needed by the SDK. No Rails integration has been tested.

## Commerce adapter evaluation

| Candidate | First adapter boundary | Required test before adoption |
| --- | --- | --- |
| [Spree](https://spreecommerce.org/docs/developer/core-concepts/orders) | Map the cart and placed order separately. Let Spree calculate totals, discounts and shipment groups. | Repeated completion returns the original order and preserves adjustment totals. |
| [Solidus](https://github.com/solidusio/solidus) | Wrap the store's checkout transition and inventory APIs behind the merchant adapter. Isolate version-specific state mappings. | Concurrent reservations cannot oversell. Order cancellation and refunds reconcile to one ledger. |
| [Shopify](https://shopify.dev/docs/api/storefront/latest/objects/Cart) | Preserve opaque GraphQL IDs and map currency-aware decimal amounts to exact minor units. Treat hosted checkout as a handoff. | Verify buyer context, currency precision, cart expiry and the handoff URL. Register vendor fields only for a documented capability and namespace. |

These are design evaluations. No provider credentials, SDK-specific adapter gems or production connectors are included.

## Proposed upstream contributions

1. **Clarify cart conversion inputs.** Compare the cart-only conversion in the conformance suite with the generated CheckoutCreateRequest requirement for line_items. Submit paired cart-only and empty-line-items fixtures and ask whether the compiler should emit an alternative for cart-enabled profiles. The demo resolves the cart before validation. The SDK keeps the upstream artifact unchanged.
2. **Publish portable signing fixtures.** Offer the Python-generated signed request, public JWK and negative mutations for target, duplicate header, altered payload and expiration. Include explicit clock and key assumptions so implementations can reproduce results offline.
3. **Record SDK artifact provenance.** Propose publishing the immutable UCP revision and compiler version alongside each language release. Include the tag versus release-branch Ask and Link.id example and the full-document comparison in tools/check_parity.

No proposal has been submitted. Keep these contributions independent of any request for official SDK status.

## Reproducing merchant checks

Use a checkout of [conformance at d2100b4](https://github.com/Universal-Commerce-Protocol/conformance/tree/d2100b42881ce57a55ad4e1c1cde10b1892a4633). Install its Python dependencies in an isolated environment using its pyproject.toml. The suite uses Python SDK 0.4.6. Ensure the selected Ruby can load WEBrick, json_schemer and the development bundle. With ports 9292 and 8285 free, run `tools/merchant_checks /path/to/conformance`. The command runs the Ruby client followed by selected official tests against the loopback server. The fixture sets the protocol version, product SKU, lookup limit and catalog search query. The launcher stops its server on exit.

The selected tests cover discovery, HTTP envelope and rejection bodies, shopping protocol and version negotiation, checkout lifecycle, idempotency, totals, credential omission, cart conversion, catalog and fulfillment structure. They omit external documentation URL checks, full payment and authentication scenarios, advanced fulfillment and end-to-end order event delivery.
