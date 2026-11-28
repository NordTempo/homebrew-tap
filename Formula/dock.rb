# The dock CLI, the client of Tempo Dock: https://dock.nordtempo.com
# Written by Tempo Dock's release workflow (scripts/release/brew-formula.sh)
# from the release's signed SHA256SUMS; changes here are overwritten.
class Dock < Formula
  desc "Deploy apps, databases and agents to servers you own"
  homepage "https://dock.nordtempo.com"
  version "0.78.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.78.0/dock-cli-darwin-arm64"
      sha256 "566248daf2fad0e01489d7ad9a147b28b8ee2425f10b10f6d45862bebe94fe3c"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.78.0/dock-cli-darwin-amd64"
      sha256 "a92b706510a4aca19106691770b6eb0aebd92f6f9a2f9feec2fa0a6da44c7cf4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.78.0/dock-cli-linux-arm64"
      sha256 "ef234e05bde03afe6e69f9a09cbe41af01339b833108274404be869dec6f3417"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.78.0/dock-cli-linux-amd64"
      sha256 "409dd5c2324166bf2846e70183af392cbd3bbe104f4f3c8a36eb02c848beba65"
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
