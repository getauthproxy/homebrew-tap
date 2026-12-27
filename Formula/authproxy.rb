# Installs the prebuilt release archives of https://github.com/getauthproxy/cli.
# Kept up to date by .github/workflows/bump.yml (scripts/bump.sh): don't edit the version, the
# URLs or the checksums by hand.
class Authproxy < Formula
  desc "Command-line client for the AuthProxy control plane"
  homepage "https://authproxy.app"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.10.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "9ba2185a209e2722f7cba61d6d34d4810fb14b69409682c539a9540c40bae3f4"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.10.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "8c3675f91a02b2dbda48f9f9ae6851cc5728d7fdc9eb16aca75e18e632add054"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.10.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9e8bba8b32258ce9835df7095dfef0d51335bcfcd2270dd03bcaf29189871a5c"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.10.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e5d0acd4fc91ae8dcf1a70aa1a50b67021473c70e43d785be721525bc2c60787"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
