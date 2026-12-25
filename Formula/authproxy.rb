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
      url "https://github.com/getauthproxy/cli/releases/download/v0.8.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "1ed1f76096bf740f09cc53865281fde4bae5c9b123b98a87957b69fac0644f2b"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.8.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "1f6428d83b0b975784719e83d8ebb4c939d54c8b7eb4859c3ac187887cc88d68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.8.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ece79e90b02ee0cbe7ab80a4a43d75fd8d11fc4797bf73aab9a3941e16757dfe"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.8.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f1bd0cdf561b5458177cb1c09afa33302fea18081f69e868bb7265da503db0dd"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
