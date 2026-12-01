# getauthproxy/tap

[Homebrew](https://brew.sh) formulas for [AuthProxy](https://authproxy.app), on macOS (Apple
silicon and Intel) and Linux (x86_64 and arm64).

| Formula | Installs | Source |
|---------|----------|--------|
| `authproxy` | The `authproxy` CLI for the AuthProxy control plane | [getauthproxy/cli](https://github.com/getauthproxy/cli) |
| `authproxy-connector` | The AuthProxy Tunnel connector: serve a private app behind AuthProxy, no public URL | [getauthproxy/connector](https://github.com/getauthproxy/connector) |

## Install

```bash
brew install getauthproxy/tap/authproxy
brew install getauthproxy/tap/authproxy-connector   # the Tunnel connector
```

This taps `getauthproxy/tap` and installs the binary from the project's GitHub release, checked
against its sha256. Naming the formula with its tap also marks it as trusted, which Homebrew
requires for formulas outside its own taps. If you tap first and install by the short name
(`brew install authproxy`), run `brew trust getauthproxy/tap` once.

## Upgrade

```bash
brew update
brew upgrade authproxy
```

## Uninstall

```bash
brew uninstall authproxy
brew untap getauthproxy/tap
```

## How the formulas are built

The formulas install the prebuilt, statically linked release archives (the same files as the
[install scripts](https://github.com/getauthproxy/cli#install)); there is no build from source and
no bottle. Each release also has a signed build-provenance attestation you can check with
`gh attestation verify`.

The [Bump](.github/workflows/bump.yml) workflow checks every 30 minutes for a newer release of
each source repository. When it finds one, it rewrites the formula's URLs and checksums from the
release's `SHA256SUMS` ([`scripts/bump.sh`](scripts/bump.sh)) and opens a pull request,
`chore(<formula>): bump to X.Y.Z`. The same checks as any pull request run on it
([CI](.github/workflows/ci.yml)), and the workflow merges it once they pass. It needs no secret by default. GitHub doesn't count checks started by the workflow's own token
toward a pull request, so that run stops before the merge and leaves the pull request for a
maintainer. With the organization's GitHub App configured (organization variable
`RELEASE_APP_ID`, secret `RELEASE_APP_KEY`, App installed on this repository with Contents and
Pull requests read and write), the pull request is opened as the App, its normal checks run, and
the workflow merges it.

The required checks run on Linux: `brew style`, `brew readall` and `brew audit --strict --online`
for every OS and architecture, the sha256 of every platform's archive (the macOS ones downloaded
and checked too), then `brew install` and `brew test`. The same install and test also run on a real
Mac, as a best-effort check that never blocks a pull request or a bump: GitHub's macOS runners
are sometimes unavailable.

To bump by hand: `scripts/bump.sh` (needs an authenticated [`gh`](https://cli.github.com)).

## Contributing and security

See the organization's [contributing guide](https://github.com/getauthproxy/.github/blob/main/CONTRIBUTING.md)
and [security policy](https://github.com/getauthproxy/.github/blob/main/SECURITY.md). Report a
problem with the CLI itself in [getauthproxy/cli](https://github.com/getauthproxy/cli/issues).

## License

[Apache-2.0](LICENSE).
