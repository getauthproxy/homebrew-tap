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
      url "https://github.com/getauthproxy/cli/releases/download/v0.9.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "3d115310178a9caf5713785e8f280717dcdef7b2119b2f6038ace8d3e109a7df"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.9.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "ff48ed28d0680dde9c5a65722a4efb1656a73fd2fd2de74fbc9e25217e9b0082"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.9.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "36523f663d7698f0709cbd16c69b59cb9ff0866f61278a3687f6fe6366f30f29"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.9.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d5048440a0bce8bcce05248fb3cfc2c4757e1c3c4613807ed7c56e1835eaf7f2"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
