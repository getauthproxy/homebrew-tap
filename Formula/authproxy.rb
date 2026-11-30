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
      url "https://github.com/getauthproxy/cli/releases/download/v0.1.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "85e95a9210d33e31ab30a6d2c2c4df1641b012ecb54566ef151f8c026e5f92ab"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.1.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "89f06810ee83d709867366929870b308127832492cc03c164796bf4a6ddae657"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.1.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bd3cf1baef0ad2bd12677665572f9aab76d81517f91b4928e8d46113eedcc2c6"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.1.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2680946f984032b2bb995d89e0894922422cf097365c0c4ca257a9950b22221e"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
