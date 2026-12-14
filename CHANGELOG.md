# Changelog

## 20260825.0.0 · 2026-12-14

Initial offline core for the August 25 shopping specification. Includes generated models, RBS, structural validation, operation metadata, schema rebuild tooling and adapted SDK contracts.

Aligned the release revision with both official 20260825.0.0 SDKs. Added Ask models, POST /ask metadata and the optional Link.id reader. Nested tagged union readers now return concrete models. Use to_h on a parent model for the original wire hashes. Added offline contract cases, a platform profile fixture and CI comparison against pinned SDK artifacts.

Added experimental, opt-in discovery, negotiation, REST client, extension overlays, bearer authentication, ES256 signatures, profile-bound public key loading, signed webhook checks and runtime RBS. Added a local reference merchant and official conformance launcher outside the gem. See docs/runtime.md for security requirements and unsupported features.
