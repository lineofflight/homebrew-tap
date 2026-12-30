# Rendered from packaging/homebrew/dogear.rb in lineofflight/dogear on each release.
class Dogear < Formula
  desc "Open loops ledger for coding agents"
  homepage "https://lineofflight.dev/dogear/"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.1/dogear-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "9be831a4d1a0987de19370eea7d082fb56b2b7c84d2acc54cfea8f417b53bbf1"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.1/dogear-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "f1c3143b9606b38bd759f371e6f22da569fe6fd6f82f9efcea7e68b098b29cb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.1/dogear-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e7971f6a9a47a37c672c20896a4bd69eb3dc83e6f8eb4739e0c1820e04124557"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.1/dogear-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6c5a8264cf610057ef4b4834fd274bc546af409b8304d0c8f85b6d932d4530a7"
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
