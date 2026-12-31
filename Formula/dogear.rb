# Rendered from packaging/homebrew/dogear.rb in lineofflight/dogear on each release.
class Dogear < Formula
  desc "Ledger of open questions and parked ideas for coding agents"
  homepage "https://lineofflight.dev/dogear/"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.3/dogear-v0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "2ff135d4f44b74a63190fbfa0ef893bae5e560135ef94b54ddea61d6d7659d53"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.3/dogear-v0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "8eaef599f33120331f7024af37beeb9c4d8918bd6cf69e40c999e5f4ee68bf26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.3/dogear-v0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dc5b646cd2361ddd391a8ba2a3ac61ad6c042a308f4213856d09d81351706fb9"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.3/dogear-v0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "79a18515aed98e1b68b9449ea640a5c910207370db4c2f2cf43121b1464e2757"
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
