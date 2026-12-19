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
      url "https://github.com/getauthproxy/cli/releases/download/v0.6.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "05029d09445863bd416ac9fa5e3a89def8016b7518648b363b4078ee83c86892"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.6.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "a1ee7856bc9399b3c55540da6288406a3cf409249579007ee876bdcfe3fb908e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.6.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb9695f34582c4545190e2db13db1b94d6900fedb3d253d4087ecbfa6ca7ad2a"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.6.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "29dd31d8f183dc70ccd2b85e1d188a7a38d0a75dbd31d884f3f4c191c9929cbd"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
