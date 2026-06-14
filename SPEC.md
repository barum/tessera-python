# Specification & authority

This repository is a **generated single-language mirror**. The **normative source of truth** is
the Tessera hub: <https://github.com/barum/tessera>.

**Authority order** (highest first):

1. Hub whitepaper LaTeX (the normative wire specification) — `<project>/latex/` in the hub.
2. Hub frozen conformance vectors — the byte-identity contract, published as
   [tessera-vectors](https://github.com/barum/tessera-vectors) and pinned here at `_vectors/`.
3. This mirror's copied snapshots (the per-format whitepaper PDFs, the `_vectors` submodule).
4. This mirror's code.

A mirror can never redefine the wire format. If a snapshot here disagrees with the hub, the hub
wins and this mirror is regenerated. Wire-format and vector changes happen in the hub.

The three wire formats:

- **TesseraID** — 41-byte time-sortable identifier (Standard + HLC variants).
- **TesseraHash** — 73-byte SHAKE-256 content-hash format.
- **TesseraSeal** — post-quantum encryption envelope (ML-KEM-1024 + AEAD + UtC commit; hybrid X25519+ML-KEM suite 0x06).
