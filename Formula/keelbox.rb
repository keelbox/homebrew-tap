# Written by scripts/homebrew-formula.sh in keelbox/keelbox from the
# release's signed SHA256SUMS; publish.sh replaces it on every release.
class Keelbox < Formula
  desc "Set up an Ubuntu machine as a box for AI coding agents"
  homepage "https://keelbox.dev"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.5.0/keelbox-darwin-arm64"
      sha256 "d2964beff54c15c4b4a222a84d2ad8cc3a5e4f7bf05b852c469b850c1c68c124"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.5.0/keelbox-darwin-amd64"
      sha256 "73304794fc69ef0aeadb32254fe31262f1fa6e6397c22d9d54e775678a7a21b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.5.0/keelbox-linux-arm64"
      sha256 "39609441f8c7bb4671dd5fe6e992913a86479d35b2a84d219f4be9afc2e0ed4b"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.5.0/keelbox-linux-amd64"
      sha256 "155ef79d4d855d8d3e5d1b7e4f78847e8b357e7e5823d366b918526b547b556a"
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
