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
      url "https://github.com/getauthproxy/connector/releases/download/v0.8.0/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "1825e12b2b819051891d95aa084654630b74c74170dc541278e7c68290d39d7e"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.8.0/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "19824fa16527dd5d83e35b7d59ab1369c2d27f2a468a7a9c1224879a8427da1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.8.0/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9f5f1acf2170bf3d92b94b5c30ffc265f15a2f2da76463bb4887a7968d655d6e"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.8.0/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "55e900f8acc816bcecde0e5f4f85361abf9685765aeb497e9e5776a4e2e0984d"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
