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
      url "https://github.com/getauthproxy/connector/releases/download/v0.4.0/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "3d7d4b8f2d3a2f97ced684533ee2845b94b21b87ffb79d4e48105ff167d2845b"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.4.0/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "f4ef8100298cca888cbfe7231bacd51aa264f592a55069484c6d7c74473cea73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.4.0/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e3e623c6ee5719926647c548d654811706d0f4c48344e5a2b90fea70a1b7b45"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.4.0/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d37c08fe40b46f2c8e59a439111ee15af33330eca1493908689a8ce27d1e12d5"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
