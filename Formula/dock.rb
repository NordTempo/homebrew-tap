# The dock CLI, the client of Tempo Dock: https://dock.nordtempo.com
# Written by Tempo Dock's release workflow (scripts/release/brew-formula.sh)
# from the release's signed SHA256SUMS; changes here are overwritten.
class Dock < Formula
  desc "Deploy apps, databases and agents to servers you own"
  homepage "https://dock.nordtempo.com"
  version "0.80.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.80.0/dock-cli-darwin-arm64"
      sha256 "33ec4f534ffe3ea9516657d4f4a57f902b2917c00e7ebf2d30a4560bb6ae5c89"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.80.0/dock-cli-darwin-amd64"
      sha256 "cd26ab2427f32c125f4bf265cdcc80785a86e2f395c764517d9b912264a92afa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.80.0/dock-cli-linux-arm64"
      sha256 "5464e09f8e86c4c5b19de41e682b90bddc8fdfd4edbb9cee3d7f5f832bc75f54"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.80.0/dock-cli-linux-amd64"
      sha256 "3c1638cb87a259a6a864faf9881c6c22cfbf11e2488422a094482a0820c975a3"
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
