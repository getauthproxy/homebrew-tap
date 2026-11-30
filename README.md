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
release's `SHA256SUMS` ([`scripts/bump.sh`](scripts/bump.sh)), runs `brew style`,
`brew audit --strict --online`, `brew install` and `brew test` on macOS and Linux, and only then
commits the bump to `main`. Pull requests go through the same checks ([CI](.github/workflows/ci.yml)).

To bump by hand: `scripts/bump.sh` (needs an authenticated [`gh`](https://cli.github.com)).

## Contributing and security

See the organization's [contributing guide](https://github.com/getauthproxy/.github/blob/main/CONTRIBUTING.md)
and [security policy](https://github.com/getauthproxy/.github/blob/main/SECURITY.md). Report a
problem with the CLI itself in [getauthproxy/cli](https://github.com/getauthproxy/cli/issues).

## License

[Apache-2.0](LICENSE).
