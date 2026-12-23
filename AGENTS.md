# homebrew-tap

Public Homebrew tap for the HELM CLI: `Formula/helm-ai-kernel.rb` installs pinned
release binaries. Commit no keys or tokens.

- `make check` runs `brew style` and `brew audit --strict` through a temporary tap;
  CI runs it. `tests.yml` also runs `brew test-bot` on macOS and Linux.
- Install and test: `brew install mindburn-labs/tap/helm-ai-kernel`, then
  `brew test helm-ai-kernel`.
- A `helm-ai-kernel` bump updates every release URL and checksum together, with
  resources and tests that match the pinned release.
- There is no bottle publish and no `pr-pull` step: a formula change reaches users
  as soon as it lands on `main`. Merge only on a green `ci / gate`. Never bypass a
  check, force-push or delete `main`, or move a published tag.
