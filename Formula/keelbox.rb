# Written by scripts/homebrew-formula.sh in keelbox/keelbox from the
# release's signed SHA256SUMS; publish.sh replaces it on every release.
class Keelbox < Formula
  desc "Set up an Ubuntu machine as a box for AI coding agents"
  homepage "https://keelbox.dev"
  version "0.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.5.1/keelbox-darwin-arm64"
      sha256 "1802746285157dd50eb5981f03cf80862f2e54fd876c94ab8b19976a3b9f238e"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.5.1/keelbox-darwin-amd64"
      sha256 "f9042b93c0c549452a539f09e86afdd625cfed874fb96e80e88e978cf0d4c89a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.5.1/keelbox-linux-arm64"
      sha256 "5b497094b5b82302c3ff164bbfd4ae474fce4688fc612aa6c49850f835141396"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.5.1/keelbox-linux-amd64"
      sha256 "34bb60c5731e657c5022d692b01104382ee374fcf584bf2b94b82b65c22d1f37"
    end
  end

  def install
    # The download is the bare binary, the one file staged; its name
    # depends on the URL.
    bin.install Dir["*"].first => "keelbox"
    chmod 0755, bin/"keelbox"
    generate_completions_from_executable(bin/"keelbox", "completion")
  end

  test do
    assert_match "keelbox v#{version} ", shell_output("#{bin}/keelbox version")
  end
end
