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
      url "https://github.com/getauthproxy/cli/releases/download/v0.11.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "83e63a17ac258ab48b5e303fd4ed0f3cd4133c3263e58746945490ce9e2e7442"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.11.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "1cfe71d33a2b5ba9036f53ea6e327f967ab367e4bfa1f7fcf253ff548a724e44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.11.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "21a6f7c5951ea7e04caaf959384dfbb26ca5a3c9174426c06d94eb52aa127fee"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.11.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a62f040950a517d68e964dfa09bf680467fc1dddc07c3acdb496d850e49e39d"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
