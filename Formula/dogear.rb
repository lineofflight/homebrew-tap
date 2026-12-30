# Rendered from packaging/homebrew/dogear.rb in lineofflight/dogear on each release.
class Dogear < Formula
  desc "Open loops ledger for coding agents"
  homepage "https://lineofflight.dev/dogear/"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.2/dogear-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "31403a57c775dbbd6008936c8fe9a219755eb505e6ce87b96e318f9498f297a6"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.2/dogear-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "769b43f3ea72c70782ce47dfc3aaaeecc5ed279bbf784a0eff23496e41ff0c43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.2/dogear-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55bbe22795f633144f223695a5144af8e66a531328821997bb820e76535bef72"
    end
    on_intel do
      url "https://github.com/lineofflight/dogear/releases/download/v0.2.2/dogear-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "638416daafe5843a21ea9ee9fabf9fd98fd8d965691ed9d6f145e39263f1887b"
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
