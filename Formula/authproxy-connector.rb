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
      url "https://github.com/getauthproxy/connector/releases/download/v0.7.0/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "366558edf41dbd34b72e207de49f7d4b6f743936e1ae78698304944bc5246524"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.7.0/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "fa756a7e667227407e8a6ff3f97f9651b332104d92848dfbe36177f781ae1996"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.7.0/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "31fe93ce4ede44f9017a8c9c526fc39db5d025814510869d567ecf1f5883056d"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.7.0/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "312b63ff803a6fc0510b94950e13f8122fa720dcbae158b2fd608e061616db3e"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
