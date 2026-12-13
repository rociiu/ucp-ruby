# Contributing

Start with the setup in [README](README.md). Keep handwritten changes separate from generated diffs. Include an offline regression test for behavior changes and link to the pinned normative text or schema. Use synthetic data and credit fixture sources. For schema updates follow [generation](docs/generation.md).

Before review run `bundle exec rake schemas:verify spec types lint build` and `tools/smoke`. For compiler changes also recompile twice and compare checksums. Document compatibility differences. Maintainers should verify CI on every supported Ruby and review package contents and RubySec results before authorizing a release. No workflow publishes a gem. Use RubyGems Trusted Publishing only after owner approval and configuration.
