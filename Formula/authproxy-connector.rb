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
      url "https://github.com/getauthproxy/connector/releases/download/v0.2.0/authproxy-connector-aarch64-apple-darwin.tar.gz"
      sha256 "c48b5a1bbce29272331b5e649a291a0d54bbf88b7d9a8745b5288020671ff297"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.2.0/authproxy-connector-x86_64-apple-darwin.tar.gz"
      sha256 "91973d9ebac50a87533044a5efee746fea66f7efad1e30331b75ce739f9de083"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/connector/releases/download/v0.2.0/authproxy-connector-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a01b622e0c61cd02bb55fbffbaf2b41dbc09d3d008f46796f5995f1e633baa67"
    end
    on_intel do
      url "https://github.com/getauthproxy/connector/releases/download/v0.2.0/authproxy-connector-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b99a0201fbae35739cfc52ec33ecf6328d84186f19d20199b5eceb5a7f9c2da5"
    end
  end

  def install
    bin.install "authproxy-connector"
  end

  test do
    assert_match "authproxy-connector #{version} (", shell_output("#{bin}/authproxy-connector --version")
  end
end
