# Security

Use GitHub private vulnerability reporting on rociiu/ucp-ruby when enabled. Otherwise ask the maintainer for a private channel without disclosing the issue publicly. Include Ruby, gem and specification versions, impact and a synthetic reproducer. Never include tokens, signing keys, payment data or personal information.

Use the [runtime guide](docs/runtime.md) to review the supported signature subset and network trust boundaries. Authorize business destinations, restrict outbound network access, require authenticated providers and use a durable replay store before handling external webhooks. The example merchant and loopback HTTP mode are for isolated synthetic tests only. Never expose them publicly.

Only register trusted local schema constraints. Bound input sizes and validation work. Verify signatures over original bytes. Avoid logging exception causes, raw headers, credentials, profiles or commerce payloads. Model inspection and client events redact payloads. Custom adapters, key sources, loggers and token callbacks are application-controlled. Keep Ruby and dependencies updated.
