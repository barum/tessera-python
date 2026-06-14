# Publish gate — how to take tessera-python live

This mirror is **publish-ready but inert**. CI builds and verifies every push; the release workflow
(`.github/workflows/release.yml`) builds artifacts on a tag but the **publish job is gated** behind
three locks: a `PUBLISH_ENABLED` repository variable, a `publish` GitHub Environment with required
reviewers, and the actual `twine upload (or gh-action-pypi-publish)` lines left commented. Nothing reaches PyPI until a
human deliberately opens all three.

## Prerequisites (cannot be automated — maintainer/legal actions)

1. **Name clearance (hub TP-006).** Record the decision in the hub's
   `docs/decisions/2026-06-10-name-clearance.md` (recommended: keep "Tessera"; publish only the
   hyphenated artifact names `tessera-id` / `tessera-hash` / `tessera-seal`, verified free on
   PyPI). Reserve the names.
2. **IP / copyright (hub TP-115).** Confirm the employer carve-out and finalize the copyright line in
   `NOTICE`. Do **not** publish until this is closed.
3. **Export control (hub TP-116, ECCN 5D002).** Send the one-time BIS + NSA notification email
   (`crypto@bis.doc.gov`, `enc@nsa.gov`) naming **this mirror's URL** (`github.com/barum/tessera-python`)
   — the notification is per public URL, so the hub's email does not cover this repo. File the sent
   copy. See [export-control.md](export-control.md).

## Go-live steps (after the prerequisites close)

1. Make this repository **public**.
2. Configure **PyPI Trusted Publishing + attestations**: link `barum/tessera-python` + the `release.yml` workflow
   on PyPI for each of `tessera-id`, `tessera-hash`, `tessera-seal`.
3. Create the `publish` **Environment** in repo settings with required reviewer(s).
4. Set repository **variable** `PUBLISH_ENABLED = true`.
5. Uncomment the `twine upload (or gh-action-pypi-publish)` step(s) in `.github/workflows/release.yml`.
6. Push a tag `vX.Y.Z`. The release workflow builds, the gated `publish` job runs (after the
   Environment approval) and publishes the three crates.

Until step 4/5, a tag push produces only a checksummed **draft GitHub release** — publish-ready, inert.
