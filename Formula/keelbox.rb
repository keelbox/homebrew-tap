# Written by scripts/homebrew-formula.sh in keelbox/keelbox from the
# release's signed SHA256SUMS; publish.sh replaces it on every release.
class Keelbox < Formula
  desc "Set up an Ubuntu machine as a box for AI coding agents"
  homepage "https://keelbox.dev"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.3.0/keelbox-darwin-arm64"
      sha256 "8bc4be017bbc2356a75179328fb00ede67f80935ff4bb5c8164ef7e876ae00e3"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.3.0/keelbox-darwin-amd64"
      sha256 "4edb7d73d7a3ccf95ae8e85ec7e140b5cdd77b9ad71c7d0da2823bf31fa8e942"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.3.0/keelbox-linux-arm64"
      sha256 "f097353f0352960fe089cb1baa7f8ace7a70d19b2ecd987d26184982b58e523a"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.3.0/keelbox-linux-amd64"
      sha256 "131ffbe1969974f7dc74741b7de397f5b0bd1679b72ec36d94541f876699e4c4"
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
