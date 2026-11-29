# The dock CLI, the client of Tempo Dock: https://dock.nordtempo.com
# Written by Tempo Dock's release workflow (scripts/release/brew-formula.sh)
# from the release's signed SHA256SUMS; changes here are overwritten.
class Dock < Formula
  desc "Deploy apps, databases and agents to servers you own"
  homepage "https://dock.nordtempo.com"
  version "0.79.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.79.0/dock-cli-darwin-arm64"
      sha256 "5210f8aa3fe9f50e53e16ab2f22a3a9c6abc5f4cdb90f790531783557825b63a"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.79.0/dock-cli-darwin-amd64"
      sha256 "64c7ee0d6d7397c782bb269fcd803252474cabd119591165ba421587f7af5ec8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.79.0/dock-cli-linux-arm64"
      sha256 "e1d648399e8e64179d11d4298e0de48267620812187cb636f60e915cebd59ab2"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.79.0/dock-cli-linux-amd64"
      sha256 "89b5401f97be396f573785de6dd2a128824877daa232eb1177a6abfa3c1b4a80"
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
