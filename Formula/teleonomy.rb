class Teleonomy < Formula
  desc "Command-line client for the Teleonomy API"
  homepage "https://teleonomy.com"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/teleonomy/teleonomy-cli/releases/download/v0.1.2/teleonomy-darwin-arm64"
      sha256 "c82cd29b8dd14b537a454cc076860416cf3ce9a97a170ed7249718e3ea7b7795"
    end
    on_intel do
      url "https://github.com/teleonomy/teleonomy-cli/releases/download/v0.1.2/teleonomy-darwin-amd64"
      sha256 "e38a39c393c6a600253630ec6ad292b7669644e956133a360acd9924763d7bba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/teleonomy/teleonomy-cli/releases/download/v0.1.2/teleonomy-linux-arm64"
      sha256 "8516c960e33d1ca5d43944484e1f71f6136bf4f0025f8380870242584ab5b105"
    end
    on_intel do
      url "https://github.com/teleonomy/teleonomy-cli/releases/download/v0.1.2/teleonomy-linux-amd64"
      sha256 "80300917a72fe7ee2b86de20a990ea193dc6286b70d7dc325825aaa90b903f44"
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
