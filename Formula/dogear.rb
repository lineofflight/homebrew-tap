# Rendered from packaging/homebrew/dogear.rb in lineofflight/dogear on each release.
class Dogear < Formula
  desc "Open loops ledger for coding agents"
  homepage "https://lineofflight.dev/dogear/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.0/dogear-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ddc1ea301ac9d45354591a29064c0ce7e131b6d0777d81d0d9b24e548f0fdac5"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.0/dogear-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "4a9e1d948919efa66daabbed9da14400dbc82432c7eede77e00282962837f0cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.0/dogear-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6ea3eb49030b4c9494c64cc0ab3c8c239df16ac4b5df700d09a1009a1ef95287"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.0/dogear-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5db533622a2c0ee04740c5a2a873dfce6a5c83bf73d064b92d7e87b770eba65e"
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
