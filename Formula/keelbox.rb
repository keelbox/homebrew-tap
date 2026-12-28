# Written by scripts/homebrew-formula.sh in keelbox/keelbox from the
# release's signed SHA256SUMS; publish.sh replaces it on every release.
class Keelbox < Formula
  desc "Set up an Ubuntu machine as a box for AI coding agents"
  homepage "https://keelbox.dev"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.6.0/keelbox-darwin-arm64"
      sha256 "1c57b3aae538acc12d29e712734d27934ef30aed14b3ff36fe38e0258d239419"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.6.0/keelbox-darwin-amd64"
      sha256 "e85f9bf09844724079ef2014e31c7ca423a24d11d8807e843ac6f4aa7bfa9748"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.6.0/keelbox-linux-arm64"
      sha256 "f9ba9f27f97b8ede5027f1b870d49ced9f00514ae74f1efb7f3da714cf9bd5bb"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.6.0/keelbox-linux-amd64"
      sha256 "386d835bbecbd168c629b50a535454e39a6e4578ae80e78f3950dea936c30545"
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
