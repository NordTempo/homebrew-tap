# The dock CLI, the client of Tempo Dock: https://dock.nordtempo.com
# Written by Tempo Dock's release workflow (scripts/release/brew-formula.sh)
# from the release's signed SHA256SUMS; changes here are overwritten.
class Dock < Formula
  desc "Deploy apps, databases and agents to servers you own"
  homepage "https://dock.nordtempo.com"
  version "0.77.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.77.0/dock-cli-darwin-arm64"
      sha256 "5050b9f48398c24052e5fcf1ba87ac96e907efbf944876b0af9743029944dc6b"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.77.0/dock-cli-darwin-amd64"
      sha256 "e4796ed845e9d5d0b05d4e2ba54ee5110516b642c538e66bef5a48457485cf15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.77.0/dock-cli-linux-arm64"
      sha256 "485a6191a39b72b2a4fd677d8797ac4f04533004da7051b8527553c337889614"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.77.0/dock-cli-linux-amd64"
      sha256 "3efe38108f1412a423b3074acbb80e61e3b26a7aadfcccc1f7b2043b943dae25"
    end
  end

  def install
    # The release's dock-cli builds are bare files, downloaded without the
    # executable bit.
    cli = Dir["dock-cli-*"].first
    chmod 0755, cli
    bin.install cli => "dock"
    generate_completions_from_executable(bin/"dock", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dock --version")
  end
end
