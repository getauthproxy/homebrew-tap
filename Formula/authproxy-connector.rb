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
      url "https://github.com/getauthproxy/connector/releases/download/v0.3.0/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "d863b1da9f3b6da1c13b420b176a7e74f1f08c0f09a4eee04a1fb560104bec90"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.3.0/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "d5059e6631f2e4c1d49d32b6ad751ef0c9b825b45e76791e4ae6085b1d7afd20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.3.0/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d97801cb1d9d6bcab5289838e7dad42efa4771e45ccbe65a67fcccf38bff42e6"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.3.0/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d2a001d767311534be671f55ee722c2ddf37fb7815517fb7265a32ca4943179"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
