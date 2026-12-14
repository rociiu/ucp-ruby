# SDK and merchant verification · 2026-12-14

## Inventory

The 20260825.0.0 package includes the core and optional REST runtime. UCP release/2026-08-25 at cfba1e743f3ef364657b9d4e414f973cadc76f9d was compiled with ucp-schema 2.1.1 at a95cfabe7dc3b7197ac6445a450aa5c306971e65. The [manifest](../schemas/manifest.json) lists 238 object models and 32 value wrappers, 16 REST operations and one webhook. The [core](core.md) owns wire copying, errors, metadata and structural validation. The [build layer](generation.md) owns synchronization and generation. The [runtime](runtime.md) handles discovery, negotiation, REST operations, authentication and signed webhook reception. The demo merchant is in the repository only.

Runtime dependencies are json (strict parsing and generation) and json_schemer (OpenAPI 3.1 validation). Networking and signing use Ruby’s Net::HTTP, IPAddr, URI and OpenSSL. The demo uses WEBrick. Official merchant tests require a separate Python environment. Standard gem installation may build native Ruby extensions for JSON and BigDecimal. Development uses Bundler, Rake, RSpec, SimpleCov, RuboCop, RBS and benchmark. Git and Cargo are needed to recompile, with bundler-audit installed separately for advisory scanning.

## Local checks

On Apple Silicon, arm64-darwin24, Ruby 3.4.4, Bundler 4.0.9, Cargo 1.86.0, json 2.21.2 and json_schemer 2.4.0:

* RSpec reported 102 passed, 0 failed and 0 pending. Six adapted SDK examples round-tripped with invalid mutations rejected. Additional cases cover 24 JavaScript examples, 12 Python media examples, the official conformance platform profile, Ask, Link.id and seven discriminated unions. The complete parsed OpenAPI document matches both official 20260825.0.0 SDKs (270 schemas). Ruby tests use adapted payloads, and the separate merchant check runs pytest.
* SimpleCov recorded 741/745 lines (99.46%) and 243/288 branches (84.38%) of handwritten lib code. Generated models, tooling and tests are outside this denominator. Coverage does not demonstrate completeness of protocol semantics.
* RBS 3.9.4 validated the signature environment. RuboCop inspected 55 files with no offenses. No editor-level integration test was performed.
* Repeated compilation and regeneration matched all lock hashes. OpenAPI SHA-256 was 0390d91b31ea7946b5a0ce1ddbdbc54c7716f05df7327220da6a9c8dceb586ed. The upstream no-default-features build warned about an unused is_url import.
* The gem built under pkg. An isolated GEM_HOME/GEM_PATH outside the repository installed the package and cached dependencies. The checkout example printed sku_1 and the expected JSON. The smoke test also checked the installed manifest, RBS, Ask operation, client construction and ES256 signing.
* The installed bundler-audit 0.9.2 required Bundler 2 for execution. It reported no known vulnerabilities against RubySec d11a2222ee4190dd621fae93ebf79dbf1cacd049. The review found an anchor mismatch in Ruby regex mode and switched to ECMA resolution with regression coverage. The core operates offline. The default HTTP adapter rejects redirects, validates addresses and pins its connection. Signing tests include a Python-generated request, an RFC 7515 public vector, tampering, expiration, rotation and replay. No independent security review has been performed. Resource limits for input bytes and work remain application responsibilities.

## Benchmark sample

One pre-runtime core run of `bundle exec ruby benchmarks/core.rb` after dependency installation. Times are wall clock. The process includes Bundler, with validation warmed before timing. RSS is a final snapshot.

| Work | Measured |
| --- | ---: |
| require ucp | 3.55 ms |
| Construct 10,000 requests | 40.59 ms |
| Parse 10,000 requests | 29.70 ms |
| Serialize 10,000 requests | 11.33 ms |
| Validate 1,000 requests | 40.07 ms |
| Parse and serialize 1,000 items 100 times | 155.79 ms |
| Final RSS | 54,592 KiB |

## Merchant and interoperability checks

`tools/merchant_checks /path/to/conformance` ran the Ruby client against the loopback merchant and then the selected [official tests](https://github.com/Universal-Commerce-Protocol/conformance/tree/d2100b42881ce57a55ad4e1c1cde10b1892a4633). The client retrieved a simulated order for 1,500 USD minor units. Pytest reported **41 passed, 0 failed and 3 skipped**. Two cases depend on the unadvertised discount extension. One requires a second page of products. The suite also reported two Python dependency deprecation warnings. The [integration notes](integrations.md) list the selection and exclusions. This result does not establish full merchant conformance.

The official Python sample at 389b9ef8c6f80d705e70edf594ae704927b81131 advertises 2026-04-08. Its discovery router ran locally with FastAPI, returned HTTP 200 and triggered the expected UnsupportedVersionError. No checkout was attempted against that incompatible version. A compatible official merchant remains necessary for a positive cross-implementation client run.

## Release decision

This independent initial release includes an experimental runtime. The SDK covers discovery, version selection, REST, local and digest-pinned overlays, a restricted signing profile and a demonstration merchant. General remote schema composition, full Structured Fields and Web Bot Auth, distributed replay persistence, production payment processing and additional transports remain outside this implementation. See [runtime limitations](runtime.md). Rails and commerce adapters were evaluated only. Upstream proposals are drafts. No upstream proposals have been submitted.

The [hosted checks](https://github.com/rociiu/ucp-ruby/actions) cover Ruby 3.2 through 4.0, schema compilation, SDK parity and dependency advisories. Before production use, review the trust model and key lifecycle and test against a merchant implementing the pinned specification.
