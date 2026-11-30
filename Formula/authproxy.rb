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
      url "https://github.com/getauthproxy/cli/releases/download/v0.2.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "13addb837c359524a8d95869cdd303264944b73f50192dc288a26c70929fb221"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.2.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "6798c83b4f5f96c7a10b6c70321fd963d0298d03d9a833dd111005029d874088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.2.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3cd86150db0752b6a3c38d31d103c0642e7ab68fff4a29a00ad75f80ec9f000c"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.2.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67881a5d31afa6be5bb54c925b3f064eb3d86c44913b332bd31d3f6cb126f6c1"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
