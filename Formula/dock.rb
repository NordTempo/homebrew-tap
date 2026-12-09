# The dock CLI, the client of Tempo Dock: https://dock.nordtempo.com
# Written by Tempo Dock's release workflow (scripts/release/brew-formula.sh)
# from the release's signed SHA256SUMS; changes here are overwritten.
class Dock < Formula
  desc "Deploy apps, databases and agents to servers you own"
  homepage "https://dock.nordtempo.com"
  version "0.83.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.83.0/dock-cli-darwin-arm64"
      sha256 "f97a7aa3a4cd7ec9075483d2f0bbf3cd80a65fb89736121c75cafecd285a95bf"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.83.0/dock-cli-darwin-amd64"
      sha256 "f0950c747bdbd53f124226c99d6436e26b6be820e4cd5198e6ce7b1aab0723b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.83.0/dock-cli-linux-arm64"
      sha256 "9829ca20164ae51287c796ad1108d6d8e6df0bbb37ac9817de523d6a506df699"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.83.0/dock-cli-linux-amd64"
      sha256 "307981deb47ca78968c12db269ca10c15f6f8848263e7346e9b1bc9f2aeac8b8"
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
