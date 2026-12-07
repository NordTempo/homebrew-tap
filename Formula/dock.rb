# The dock CLI, the client of Tempo Dock: https://dock.nordtempo.com
# Written by Tempo Dock's release workflow (scripts/release/brew-formula.sh)
# from the release's signed SHA256SUMS; changes here are overwritten.
class Dock < Formula
  desc "Deploy apps, databases and agents to servers you own"
  homepage "https://dock.nordtempo.com"
  version "0.82.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.82.0/dock-cli-darwin-arm64"
      sha256 "1f4bce2f1834ed439349707dc181cf5b4683492d8ba425826355e475b8b076d4"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.82.0/dock-cli-darwin-amd64"
      sha256 "56bd674fa8938628835f9c85e827e8543eb488476e4a9388d4984593cb65b647"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.82.0/dock-cli-linux-arm64"
      sha256 "60f59aacc870f64b49147fa53746966758b044f881491e3909da8145a19b3439"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.82.0/dock-cli-linux-amd64"
      sha256 "de8b82d3fb004a99685e30ea97b974350ff4d659d0a422fcf345b80a2c7db1d7"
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
