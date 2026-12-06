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
      url "https://github.com/getauthproxy/connector/releases/download/v0.1.1/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "441798288a4ccd006930d621343fbe2dafda377afd0ef88e64758708d1f7bb3c"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.1.1/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "1d7be266bafeacaaaa0a095887586d6f9ed59912c70b0407d37197f312c6580d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.1.1/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f176c88dba6ee10d3d7c115678c500aebf3740dcc4a0bce1041083bf111b23e8"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.1.1/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6accdc84a53075a439955b8f0b8de64599b23b1cc922489ca0348f51a1e7ff03"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
