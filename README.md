> **Archived.** This mirror is no longer updated. The project is now **Ostrakon** and is developed and published from the monorepo: https://github.com/barum/ostrakon

# tessera-python

Pure-Python reference implementations of the three **Tessera** post-quantum-era wire formats:

| Package | Format | What it is |
|---------|--------|-----------|
| [`tessera-id`](tessera-id/) | TesseraID | 41-byte time-sortable identifier (Standard + HLC) |
| [`tessera-hash`](tessera-hash/) | TesseraHash | 73-byte SHAKE-256 content hash |
| [`tessera-seal`](tessera-seal/) | TesseraSeal | post-quantum encryption envelope (ML-KEM-1024 + AEAD + UtC commit; hybrid X25519+ML-KEM suite `0x06`) |

A **generated single-language mirror** of the [Tessera hub](https://github.com/barum/tessera)
(normative source of truth). Wire byte-identity is verified against the frozen
[tessera-vectors](https://github.com/barum/tessera-vectors) (pinned as the `_vectors` submodule).

> **Status: publish-ready, not yet published** (not on PyPI). See [docs/PUBLISH-GATE.md](docs/PUBLISH-GATE.md).

## Install (once published)

```bash
pip install tessera-id tessera-hash tessera-seal
```

`tessera-id` and `tessera-hash` are stdlib-only. `tessera-seal` requires
`cryptography`, `kyber-py`, `pycryptodome`, `argon2-cffi`. Each package ships `py.typed` and a
console script (`tessera-id`, `tessera-hash`, `tessera-seal`).

## Usage

```python
from tessera_id import StandardGenerator
gen = StandardGenerator()
tid = gen.new()                      # 41-byte sortable id
s = tid.to_base64url()               # 55-char Base64URL

from tessera_hash import hash as thash
h = thash(b"hello world")            # TesseraHash over content

import tessera_seal as ts
priv, pub = ts.generate_keypair(suite=0x01)
env = ts.encrypt(b"secret", pub, suite=0x01)
assert ts.decrypt(env, priv, expected_ad=b"") == b"secret"
```

## Build & test

```bash
git clone --recurse-submodules https://github.com/barum/tessera-python
cd tessera-python
pip install -e tessera-id -e tessera-hash -e tessera-seal
pip install -r tessera-seal/requirements-dev.txt   # pytest, hypothesis, etc.
( cd tessera-id && pytest ) && ( cd tessera-hash && pytest ) && ( cd tessera-seal && pytest )
bash conformance/replay.sh           # byte-identity vs tessera-vectors (expect python 297/0/6)
```

## Naming, export control, license

Not affiliated with ConsenSys/Quorum Tessera, Graphite's Tessera dashboard, or any other product
named "Tessera". Publishable names are `tessera-id` / `tessera-hash` / `tessera-seal`.
Encryption source, self-classified **ECCN 5D002** — see [docs/export-control.md](docs/export-control.md)
(BIS/NSA notification required per public URL before going public).
Apache-2.0 ([LICENSE](LICENSE)); see [NOTICE](NOTICE) for the pre-publication IP caveat.