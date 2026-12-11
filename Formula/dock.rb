# The dock CLI, the client of Tempo Dock: https://dock.nordtempo.com
# Written by Tempo Dock's release workflow (scripts/release/brew-formula.sh)
# from the release's signed SHA256SUMS; changes here are overwritten.
class Dock < Formula
  desc "Deploy apps, databases and agents to servers you own"
  homepage "https://dock.nordtempo.com"
  version "0.84.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.84.0/dock-cli-darwin-arm64"
      sha256 "566cbaab3d44f961c201f8ee5820bdd3c6b19bb688aac2dbe38d1a5188262f17"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.84.0/dock-cli-darwin-amd64"
      sha256 "84485f4ae06942ff33c5f41cc061f3b14953bc005b980bebea8cb72b05900784"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.84.0/dock-cli-linux-arm64"
      sha256 "9007273c1acf14b02ba766ff5ecc8a9f97f097b0293d84fd74169b4daf260852"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.84.0/dock-cli-linux-amd64"
      sha256 "8a7905d987f74cc9b1e0f6d1f6447c1d80fc284beb6a0d6614e90f12d3936371"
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
