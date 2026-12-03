# Security boundaries (sanitized)

## Isolation
- All research runs inside a disposable sandbox container against `127.0.0.1` only.
- A listener audit fails closed on any non-loopback socket.
- Credentials are generated at runtime, stored with mode 600, and never enter reports or logs.

## Network modes (workflow controls)
- **acquisition** — services stopped unless required; downloads only from an official allowlist, each contact logged before the request.
- **analysis** — active tests only against loopback; WordPress external HTTP blocked by default
  (`WP_HTTP_BLOCK_EXTERNAL` plus a must-use plugin that logs every attempted outbound HTTP URL
  before blocking it); no downloads or package installations while testing.

## Honest limit of these controls
`WP_HTTP_BLOCK_EXTERNAL`, fetch wrappers, URL validation, and the egress-audit plugin are
**application-layer guardrails, not an OS-level egress firewall**. They cannot prevent
arbitrary PHP, shell commands, curl, raw sockets, direct cURL calls, or compromised tooling
from making outbound connections. Analysis mode does not provide complete egress isolation.

## Secrets policy
Configuration checks report setting name, presence, and sanitized status only — never values.
Credentials, cookies, nonces, salts, and tokens are never printed, logged, or published.
