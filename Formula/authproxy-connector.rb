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
      url "https://github.com/getauthproxy/connector/releases/download/v0.6.0/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "011340cb9a119b05d0b6b54496550e709bc53daf64b05d369770532e33a317e2"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.6.0/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "dbb7f7a6d3da46b627ae8e926b7d5379151e682eb0a4d1632331d9f33d65d7db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.6.0/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f57b33afa152b4eba1bc63296190a60943a8239cedff646de7737fb24e9ad8e7"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.6.0/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "117e19e9a6de529f1c1812ddada944fc796e43f15b669099dd203bc83da4492e"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
