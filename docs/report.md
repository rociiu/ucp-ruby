# Official SDK parity report · 2026-12-13

## Inventory

The local 20260825.0.0.pre.1 package covers M0–M4 core work. UCP release/2026-08-25 at cfba1e743f3ef364657b9d4e414f973cadc76f9d was compiled with ucp-schema 2.1.1 at a95cfabe7dc3b7197ac6445a450aa5c306971e65. The [manifest](../schemas/manifest.json) lists 238 object models and 32 value wrappers, 16 REST operations and one webhook. The [core](core.md) owns wire copying, errors, metadata and structural validation. The [build layer](generation.md) owns synchronization and generation. No network runtime or integration layer ships.

Runtime dependencies are json (strict parsing and generation) and json_schemer (OpenAPI 3.1 validation). Standard gem installation may build native Ruby extensions for JSON and BigDecimal. Development uses Bundler, Rake, RSpec, SimpleCov, RuboCop, RBS and benchmark. Git and Cargo are needed to recompile, with bundler-audit installed separately for advisory scanning.

## Local checks

On Apple Silicon, arm64-darwin24, Ruby 3.4.4, Bundler 4.0.9, Cargo 1.86.0, json 2.21.2 and json_schemer 2.4.0:

* RSpec reported 65 passed, 0 failed and 0 pending. Six adapted SDK examples round-tripped with invalid mutations rejected. Additional cases cover 24 JavaScript examples, 12 Python media examples, the official conformance platform profile, Ask, Link.id and seven discriminated unions. The complete parsed OpenAPI document matches both official 20260825.0.0 SDKs (270 schemas). No foreign-language test runner was invoked.
* SimpleCov recorded 99/100 lines (99%) and 33/33 branches of handwritten lib code. Generated models, tooling and tests are outside this denominator. Coverage does not demonstrate completeness of protocol semantics.
* RBS 3.9.4 validated the signature environment. RuboCop inspected 23 files with no offenses. No editor-level integration test was performed.
* Repeated compilation and regeneration matched all lock hashes. OpenAPI SHA-256 was 0390d91b31ea7946b5a0ce1ddbdbc54c7716f05df7327220da6a9c8dceb586ed. The upstream no-default-features build warned about an unused is_url import.
* The gem built under pkg. An isolated GEM_HOME/GEM_PATH outside the repository installed the package and cached dependencies. The checkout example printed sku_1 and the expected JSON. The smoke test also checked the installed manifest and RBS.
* The installed bundler-audit 0.9.2 required Bundler 2 for execution. It reported no known vulnerabilities against RubySec d11a2222ee4190dd621fae93ebf79dbf1cacd049. The review found an anchor mismatch in Ruby regex mode and switched to ECMA resolution with regression coverage. No remote resolver or HTTP credentials are required. Resource limits for input bytes and work remain application responsibilities.

## Benchmark sample

One local run of `bundle exec ruby benchmarks/core.rb` after dependency installation. Times are wall clock. The process includes Bundler, with validation warmed before timing. RSS is a final snapshot.

| Work | Measured |
| --- | ---: |
| require ucp | 3.55 ms |
| Construct 10,000 requests | 40.59 ms |
| Parse 10,000 requests | 29.70 ms |
| Serialize 10,000 requests | 11.33 ms |
| Validate 1,000 requests | 40.07 ms |
| Parse and serialize 1,000 items 100 times | 155.79 ms |
| Final RSS | 54,592 KiB |

## Release decision

Ready for review as an independent core prerelease. Hosted Actions, other Rubies and Rails integration remain unverified. No publication or upstream submission. Merchant conformance and network interoperability are inapplicable to this core. These results provide no full UCP certification. Before release verify hosted CI, review the lock and fixture provenance, and confirm name ownership. M5–M7 cover secure discovery and negotiation, REST, identity and signatures. M8–M9 cover merchant conformance, optional transports and ecosystem adoption. Defer those until the core release gate passes.
