# Rebuilding the SDK

1. Install Ruby and Bundler and run `bundle install`. The committed artifacts support offline validation, tests and gem builds.
2. For upstream work install Git and a recent stable Rust toolchain. Run `bundle exec rake schemas:sync` to fetch the two pinned commits under tmp. The task refuses dirty tracked sources.
3. Run `bundle exec rake schemas:compile`. It builds the official ucp-schema binary with Cargo.lock and remote loading disabled, checks its version and invokes generate-openapi in shopping directory mode.
4. Run `bundle exec rake schemas:verify` to compare fresh compilation and in-memory generation with the committed files and SHA-256 values. For an intentional upgrade run `bundle exec rake schemas:generate` first to rewrite the Ruby, RBS, operation index and hashes.
5. Run `bundle exec rake schemas:verify spec types lint build` then `tools/smoke`. The latter installs into an isolated GEM_HOME outside the checkout. OFFLINE=1 uses local cached gem files for the tested dependency set.

The generator visits named components in sorted order. It emits field readers and matching RBS without inlining references. Unsafe identifiers and conflicting readers stop generation. The manifest maps operationId to document section, path or webhook name, and method. Follow that tuple into schemas/openapi.json for parameters, headers and response definitions. The lock records the schema source, compiler and generator format version. Review the source diff alongside regenerated artifacts. A matching checksum proves consistency with the lock and requires a trusted lock.

Selecting the current date preserves the SDK release-branch pin. For a new date, the manual schemas workflow takes a release date, resolves the exact tag (peeling annotated tags), updates the pin and prerelease version, then produces a review patch. Confirm stable status against GitHub Releases, check compiler compatibility, update fixtures, review changed wire contracts and rerun all checks before merging. It cannot publish. The compiler remains pinned until explicitly reviewed. Never hand-edit compiled output.

Run `tools/check_parity` with network access and an authenticated GitHub CLI to reproduce the CI comparison. It fetches both official SDKs by immutable commit, verifies their OpenAPI file digests, compares the complete parsed documents and checks the shared lock fields. When upgrading, review both SDK commits and the expected digest in tools/compare_sdks.rb alongside the UCP lock. A new tag alone may precede the official SDK revisions.
