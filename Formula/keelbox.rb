# Written by scripts/homebrew-formula.sh in keelbox/keelbox from the
# release's signed SHA256SUMS; publish.sh replaces it on every release.
class Keelbox < Formula
  desc "Set up an Ubuntu machine as a box for AI coding agents"
  homepage "https://keelbox.dev"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.4.0/keelbox-darwin-arm64"
      sha256 "b1367b9b70a8a2c542c5f8eaa5caf21963acfaddfdad57b546ebdfa4471f06aa"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.4.0/keelbox-darwin-amd64"
      sha256 "91d6a1405df39497b29d990fb4e2262a72c795388d788e1a011f3d4162257a0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.4.0/keelbox-linux-arm64"
      sha256 "e41dd67da75670218e72f93d546fedf88df51cd7ec06269dc4be0df3d8c0693e"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.4.0/keelbox-linux-amd64"
      sha256 "c93dab01dad1a81d7654adc1280877dc9e52a7b5f622fcb37f6115321804e995"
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
