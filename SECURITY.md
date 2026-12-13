# Security

Use GitHub private vulnerability reporting on rociiu/ucp-ruby when enabled. Otherwise ask the maintainer for a private channel without disclosing the issue publicly. Include Ruby, gem and specification versions, impact and a synthetic reproducer. Never include tokens, signing keys, payment data or personal information.

Only bundled schemas are resolved. Model inspection redacts values. JSON parsing rejects duplicate keys, comments and excessive nesting. No HTTP, credential store, logging service or transaction execution is included. Applications must bound bytes and validation workloads, sanitize errors before logging and authenticate peers independently. Do not load untrusted Ruby objects, evaluate schema content or use normalized JSON to verify signatures over raw bytes. Review upstream advisories and use a maintained Ruby.
