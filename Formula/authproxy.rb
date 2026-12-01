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
      url "https://github.com/getauthproxy/cli/releases/download/v0.3.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "345e72543c2cd21cda601ac85366e5f7e7df1fa281e612a6ce858f54f25d9fb3"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.3.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "86ca28fe4d3b138f1653c170e5a7ebd6660174e11d9dcd272b0f25b5af99afac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.3.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "74adecb27bba549b6b3e4c79a43dd9e7f01471c8539521a2bf921a8a0224dfcb"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.3.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6075cd7442514d681b974035cd6b19f237b582b031de71cfa5032ba22af1651e"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
