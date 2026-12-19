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
      url "https://github.com/getauthproxy/cli/releases/download/v0.4.0/authproxy-aarch64-apple-darwin.tar.gz"
      sha256 "23fb0c0779e8e737d17e969b3bae4eefeb63c23b386d0acaa90dfa65ff891676"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.4.0/authproxy-x86_64-apple-darwin.tar.gz"
      sha256 "31f5c467955dcdf8a6d00cfe7235c67130424689625aad3f2e392d4f18c23959"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/getauthproxy/cli/releases/download/v0.4.0/authproxy-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b333bbe5b9d5c133f196f5a48ca702b3cd2878d15784513474f1673f64ce47be"
    end
    on_intel do
      url "https://github.com/getauthproxy/cli/releases/download/v0.4.0/authproxy-x86_64-unknown-linux-musl.tar.gz"
      sha256 "77c477b4dd45ee885d90d1e6011267c729bb26892dcc153da846e1ec89dbd90e"
    end
  end

  def install
    bin.install "authproxy"
  end

  test do
    assert_equal "authproxy #{version}", shell_output("#{bin}/authproxy --version").strip
  end
end
