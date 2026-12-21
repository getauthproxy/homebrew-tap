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
      url "https://github.com/getauthproxy/cli/releases/download/v0.7.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "eabc02ac4c3d3f98723962d31b1010663cd271573537e7e4b35427c80d9d1372"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.7.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "dba9cd87b21881e26a4da51cdb0aff466b50b46f4f40009df05b196014895449"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.7.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c53bc50eae0f6f1317d6a5ecf98012d68e5b19223804dbcb7694743afb42d1dd"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.7.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "550bfb29fb11ea54e8a42ddbad79f19359186bca6ec90e2a9f8bd3acb3294165"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
