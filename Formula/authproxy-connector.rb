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
      url "https://github.com/getauthproxy/connector/releases/download/v0.6.1/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "f2341fb470411820161f559a8f4dd0b97d7ec2cfa75d58c1542db8d416dcfbaa"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.6.1/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "00e67c6d71503311512b770382a20e5c36049ac5600f436eebbf29739a3bb5a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.6.1/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d9d2d65dac8e4bec5807e8accaec745717ff8b5c89798ac82341da2f0b132338"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.6.1/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6a2ab2d4a95653e3808a0a5b2101c5a8219571932b26ca9546dc06e7fbbcf9bb"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
