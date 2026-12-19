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
      url "https://github.com/getauthproxy/cli/releases/download/v0.5.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "f10388bb8e6745becd87be6f7487fb7553c0f819e35e2ae6d2577904ac53fd94"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.5.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "e790304f5a307c777f40ef00349817e90ab53f7cd314f90440449d54d5ef4971"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.5.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c1e77e5b03ae11e017b8e70f4e651a87a644881607832c01d52c752a99eb021f"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.5.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "32f0a416b9dd520db35873ee08e1c9c550872c68e89425f8791d4379d18bdd18"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
