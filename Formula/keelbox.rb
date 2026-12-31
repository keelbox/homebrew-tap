# Written by scripts/homebrew-formula.sh in keelbox/keelbox from the
# release's signed SHA256SUMS; publish.sh replaces it on every release.
class Keelbox < Formula
  desc "Set up an Ubuntu machine as a box for AI coding agents"
  homepage "https://keelbox.dev"
  version "0.7.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.7.2/keelbox-darwin-arm64"
      sha256 "2af8f1c8720c8787da6e233ec5b53282fcdec91cd199f73139fe71eb554881f2"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.7.2/keelbox-darwin-amd64"
      sha256 "6c9a9ac83610efeef0273e53d938410128b44ca2e1b4aff9a17a6b30c983b59c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keelbox/releases/releases/download/v0.7.2/keelbox-linux-arm64"
      sha256 "287795c2de32dad094074f024e86dc67539c212d2287f9ac515c26dc26f5e63d"
    end
    on_intel do
      url "https://github.com/keelbox/releases/releases/download/v0.7.2/keelbox-linux-amd64"
      sha256 "6d40be6137e90f42b123aca0888ebe150339d5f3234390701253cf2df58bb5c2"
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
