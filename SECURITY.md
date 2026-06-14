# Security Policy

`tessera-python` is a generated single-language mirror of the Tessera reference implementations
(TesseraID, TesseraHash, TesseraSeal). These are reference implementations of a wire
specification, so the vulnerability surface is broader than ordinary application code.

## Reporting a vulnerability

**Preferred:** GitHub private vulnerability reporting on this repo's Security tab —
<https://github.com/barum/tessera-python/security/advisories> ("Report a vulnerability").

**Or** report against the hub (the source of truth):
<https://github.com/barum/tessera/security/advisories>.

**Fallback email:** the maintainer at <bsamani@samani.com>, subject prefix `[TESSERA SECURITY]`.
Include the affected format(s), a minimal reproduction (a hex wire artifact or KAT pair is ideal),
and your impact assessment. Do not open a public issue/PR for suspected vulnerabilities.

## Scope

Full security support for TesseraSeal suites `0x01`/`0x02` and hybrid `0x06`, TesseraID, and
TesseraHash in this Rust port (all are part of the reference surface). Cross-language wire
byte-identity is verified against the frozen [tessera-vectors](https://github.com/barum/tessera-vectors).
