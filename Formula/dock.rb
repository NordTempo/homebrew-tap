# The dock CLI, the client of Tempo Dock: https://dock.nordtempo.com
# Written by Tempo Dock's release workflow (scripts/release/brew-formula.sh)
# from the release's signed SHA256SUMS; changes here are overwritten.
class Dock < Formula
  desc "Deploy apps, databases and agents to servers you own"
  homepage "https://dock.nordtempo.com"
  version "0.84.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.84.1/dock-cli-darwin-arm64"
      sha256 "cffcb8a3cb9ceed7eb0618d65031c25d284fd45685c6682ddb5ec50d32766036"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.84.1/dock-cli-darwin-amd64"
      sha256 "2df0850f01ff208539add069ddf55f822503db6bd5bd362bef1eb9d8808bff5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.84.1/dock-cli-linux-arm64"
      sha256 "102f543677ea3f5ab7a3eecc6df9b8d7c7d1d428e20fe38a596f14c524cf0961"
    end
    on_intel do
      url "https://github.com/NordTempo/tempoDock/releases/download/v0.84.1/dock-cli-linux-amd64"
      sha256 "57ef9485684fcc4d13fea42e0af9b3f730c31b5a4f803dd719fc26b6575b6481"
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
