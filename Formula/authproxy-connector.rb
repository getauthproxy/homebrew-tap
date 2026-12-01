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
      url "https://github.com/getauthproxy/connector/releases/download/v0.1.0/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "bd140dc367923915cfcf579c411da55b391ffe2495a64ca4470e375d1f5f79b0"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.1.0/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "a69b9452a70f4ab03d6496060921cced0ba0aa90e25cbffffdce6b66cdf61bb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.1.0/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0d3666651115a3df71233ff38c083cbb62153a8f62fb5bd30e0610c033a75fca"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.1.0/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "578cf771cb05b867c9d4a09190a5389ad08d1623f3e7f1856babe4dc8e4a8ddc"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
