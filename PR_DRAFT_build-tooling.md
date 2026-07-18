# PR draft — build-tooling (DRAFT; you open it upstream)

**From:** `jesssullivan/pixma:tin-1698-pixma-build-tooling`
**To:**   `leecher1337/pixma:master`

This branch is already pushed to your fork and verified (builds clean, scope = build
tooling only — no reset/cipher/model code). Open the PR yourself when ready:

```sh
gh pr create --repo leecher1337/pixma \
  --head jesssullivan:tin-1698-pixma-build-tooling \
  --base master \
  --title "build: add a Makefile + .gitignore, and one portability fix" \
  --body-file PR_DRAFT_build-tooling.md
```
(or open it in the GitHub web UI from the branch — same head/base.)

---

## Title

build: add a Makefile + .gitignore, and one portability fix

## Body

A small build-convenience PR — no behavior change to the tools themselves.

It adds a reproducible `Makefile` that builds the three firmware-decrypt utilities
(`pixma_decrypt`, `pixma_unpack`, `dec_sdata`), a `.gitignore` for build artifacts
(object files, binaries, and any firmware/`.asc` decrypt outputs — so no firmware
blobs get committed), and the missing `#include <string.h>` in `dec_sdata.c` (it uses
`memcpy`/`strlen` without it, which warns or fails on stricter toolchains).

**What changed**
- `Makefile` (new): `make` builds all three tools; `make clean` removes them.
- `.gitignore` (new): build artifacts + firmware/decrypt outputs.
- `dec_sdata.c`: add `#include <string.h>` (portability — `memcpy`/`strlen`).

**Scope** — deliberately just build ergonomics + one portability include. No changes
to the decrypt/unpack logic, no new tools, no firmware redistributed. (One pre-existing
`dec_sdata.c` assignment-in-condition warning is intentionally left untouched, as out
of scope.)

Mirrors the portability fixes already merged from @paulschreiber (#3/#4/#5); this just
adds the build harness on top. Happy to adjust to your preferences.

---

## Optional, separate (per INTEROP.md §5a — your call, send by hand)

Before/alongside this, you may want to file the LICENSE-ask *issue* on
`leecher1337/pixma` (the repo has no LICENSE, which makes derivative code legally
murky). The drafted issue text is in `canon-megatank-reset/INTEROP.md §5a`. Keeping it
as a separate issue (not mixed into this build PR) keeps both clean.
