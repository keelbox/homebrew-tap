# Written by scripts/homebrew-formula.sh in keelbox/keelbox from the
# release's signed SHA256SUMS; publish.sh replaces it on every release.
class Keelbox < Formula
  desc "Set up an Ubuntu machine as a box for AI coding agents"
  homepage "https://keelbox.dev"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.7.0/keelbox-darwin-arm64"
      sha256 "aa1a0209de082db2532028eb6055d290ed790b04db483f581356c6eeb448ac6a"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.7.0/keelbox-darwin-amd64"
      sha256 "1d81e5b6ca5335013ab8db2ffdebbe0bcf6e9d45e4ad462f30288abd44a8a58f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.7.0/keelbox-linux-arm64"
      sha256 "2139a7f80bab4a5cb25d6d2d71e7f7561957156f816a3d4cf31c2e8e28b72e33"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.7.0/keelbox-linux-amd64"
      sha256 "bb83526ddb39143ab46a854d54100c32868696cfc778102a65c6f5a127520000"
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
