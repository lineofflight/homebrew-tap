# Rendered from packaging/homebrew/dogear.rb in lineofflight/dogear on each release.
class Dogear < Formula
  desc "Ledger of open questions and parked ideas for coding agents"
  homepage "https://lineofflight.dev/dogear/"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.3.1/dogear-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "37e25ba096434b4f5af3d89b54556e7b8be026db2101e3e5ff132f73e9431419"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.3.1/dogear-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "09f54c8f841cbef55bd42aede0162a0bea0f582b0bcb47b0323f04139bbbfe1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.3.1/dogear-v0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f85e7665ac3c9306377926147ddba72afb51df475e620e0a6a3c537eda370dc8"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.3.1/dogear-v0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38c53a89f8d56cc096493493fa4cabe636a73a3fb25f534f57b06fd81fa0c282"
    end
  end

  def install
    bin.install "dogear"
  end

  def caveats
    <<~EOS
      Add Dogear to Claude Code, Codex, Antigravity, Pi and Herdr,
      whichever you have (again after each upgrade):
        dogear setup

      Other agents take the server command: dogear mcp
    EOS
  end

  test do
    assert_match "Check the formula", shell_output("#{bin}/dogear add 'Check the formula'")
  end
end
