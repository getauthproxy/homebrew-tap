# Installs the prebuilt release archives of https://github.com/getauthproxy/connector.
# Kept up to date by .github/workflows/bump.yml (scripts/bump.sh): don't edit the version, the
# URLs or the checksums by hand.
class AuthproxyConnector < Formula
  desc "Tunnel connector: serve a private app behind AuthProxy, no public URL"
  homepage "https://authproxy.app"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.5.0/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "4366b8546c894c85997944dab2325f4b1cddb52266d22e659797b00351f4f4c3"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.5.0/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "4af993e3596e9da3cfcab0d939dd5058002c1f1f14cf6c0ba60955aa842c75f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.5.0/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f78293779d4e243c84c0c664a88277439e75d3bfc999ca1a62179c0249a10c4f"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.5.0/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "664b1d30a05203eefefdf1df8e480c02a7b90b119baf4e8a52d62bc0d4d60f32"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
