# Supply-chain verification (generic)

Principle: verify before executing; record every artifact; execution is never inspection.

## System packages
Official distribution repositories only, with a recorded rationale per package.

## Third-party artifacts (e.g. PHAR tooling)
1. Resolve the version from official release metadata.
2. Download the versioned release plus its checksum and signature files.
3. Compare computed SHA-256/SHA-512 against published values and the recorded asset size.
4. Verify the signature in a contained keyring; require a valid signature; cross-check the
   signing fingerprint against an independent keyserver.
5. Record artifact, version, source URL, retrieval time, sizes, hashes, and GPG result in a
   manifest — before the first execution.
6. On any failure: delete artifacts and keyring, fix, and re-run the whole procedure.

## Analyzers
Installed in an isolated project environment; the system toolchain is never modified
(`--break-system-packages` is never used). WordPress core is downloaded pinned to an exact
version via the official tooling, with per-file integrity verification recorded.
