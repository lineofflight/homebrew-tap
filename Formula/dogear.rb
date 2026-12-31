# Rendered from packaging/homebrew/dogear.rb in lineofflight/dogear on each release.
class Dogear < Formula
  desc "Ledger of open questions and parked ideas for coding agents"
  homepage "https://lineofflight.dev/dogear/"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.3.0/dogear-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "3b9452f5a5ab4b1c4bdbeb6dc73ccc7e477b712bd890e8c5876b66565bbf40c5"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.3.0/dogear-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "c4c2123753448d79f66397db80d4737853bb8844abd32836172ec75cdb049bf7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.3.0/dogear-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2624c94bcfdc8f0287c303d67fb669e3f7507f10b455a9457bb9cfee4833d334"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.3.0/dogear-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d41755a2a4c5863a0ba1794299bbd1a7bbb9d07bbb44a795946a4876424d0a41"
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
