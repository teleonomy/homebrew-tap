class Teleonomy < Formula
  desc "Command-line client for the Teleonomy API"
  homepage "https://teleonomy.com"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/teleonomy/teleonomy-cli/releases/download/v0.2.0/teleonomy-darwin-arm64"
      sha256 "1c4f2166efca59d050d712a49e9d719dc8b8e6411d3de3e18c1eed59d413a4ef"
    end
    on_intel do
      url "https://github.com/teleonomy/teleonomy-cli/releases/download/v0.2.0/teleonomy-darwin-amd64"
      sha256 "88558b6bb3206d3ad6b768ce1af6184fb91fe22bfa9adfd4403c2bf7018581ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teleonomy/teleonomy-cli/releases/download/v0.2.0/teleonomy-linux-arm64"
      sha256 "d494642f91905a01d5db20a474543f30152fd6d5ca9626a3acc0611b5a28b589"
    end
    on_intel do
      url "https://github.com/teleonomy/teleonomy-cli/releases/download/v0.2.0/teleonomy-linux-amd64"
      sha256 "91c6cc8a5439d2defed7c3dbe9e900c7a718a9fb3f7d59eb96407e7970207331"
    end
  end

  def install
    # Releases are bare binaries, one per platform.
    bin.install Dir["teleonomy-*"].first => "teleonomy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/teleonomy --version")
  end
end
