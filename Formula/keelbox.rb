# Written by scripts/homebrew-formula.sh in keelbox/keelbox from the
# release's signed SHA256SUMS; publish.sh replaces it on every release.
class Keelbox < Formula
  desc "Set up an Ubuntu machine as a box for AI coding agents"
  homepage "https://keelbox.dev"
  version "0.7.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.7.1/keelbox-darwin-arm64"
      sha256 "a2e026ad0028e4ec23c560c2b719a1b99d6341e7d411f599eccf32205be6936a"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.7.1/keelbox-darwin-amd64"
      sha256 "b80bd1b41bd08f8ccf44f3ffca8f773deef727d740046003d4ad2f3c62b9bc3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.7.1/keelbox-linux-arm64"
      sha256 "808df47e6ef1b7c29da2240fc0368d64abd30268a862776cfbde1d8ab66f3018"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.7.1/keelbox-linux-amd64"
      sha256 "231575729da4cceedeed62fd40f977c2e7df753c7d1a6de2cc8b239193d0afaf"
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
