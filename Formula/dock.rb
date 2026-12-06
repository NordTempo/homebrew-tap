# The dock CLI, the client of Tempo Dock: https://dock.nordtempo.com
# Written by Tempo Dock's release workflow (scripts/release/brew-formula.sh)
# from the release's signed SHA256SUMS; changes here are overwritten.
class Dock < Formula
  desc "Deploy apps, databases and agents to servers you own"
  homepage "https://dock.nordtempo.com"
  version "0.81.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.81.0/dock-cli-darwin-arm64"
      sha256 "9923d71ffb0fa4c60c1795003215c398c9e27a5052e4563f22870e28113f4a56"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.81.0/dock-cli-darwin-amd64"
      sha256 "a1168787f24fa081b148039c6518a9a51d2d1efc899353a57c8eb764504c06d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.81.0/dock-cli-linux-arm64"
      sha256 "443b89e0720706c8ddf705c6f230d517c25baffb693a3e0936cbf90165f0fe5f"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.81.0/dock-cli-linux-amd64"
      sha256 "9072a39e79c7a80347479c15b56e9e811c17005889f6f086677e3e7116da8f9c"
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
