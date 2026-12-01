# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.2.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.2.0"
    sha256                               arm64_sequoia: "0f27453c3c1449c0f8bad20b8a6e16c313b08397641ecf83319251af8e391324"
    sha256 cellar: :any_skip_relocation, sequoia:       "c9ecbbdc16849bbc61c6742d15f93599c6205085af13fcbc7fd29e6190bc77af"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3fb6808b357debbaae67f61e432837fdbee40d5b6eaf8169a1eddf0b8f480925"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.2.0/hlix-2.2.0-darwin-arm64.tar.gz"
      sha256 "1c94ea452cc62e6931c1e03d76b329da9fe7f624d7ac2506243d5db87ba83988"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.2.0/hlix-2.2.0-darwin-x64.tar.gz"
      sha256 "34bca6a6207bf77ca4d66db7515081b3311223e3945db1962a51853d4ba05b74"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.2.0/hlix-2.2.0-linux-x64.tar.gz"
      sha256 "35915957bee174fa4a2fdff4d4b43aa1a7e18960fcbbd7c4c8a410fec01bb1ec"
    end
  end

  def install
    bin.install "hlix"
    doc.install "THIRD_PARTY_NOTICES", "LICENSE"
  end

  # One hlix per machine: name a copy the one-line installer put here.
  def caveats
    installer = File.expand_path("~/.local/bin/hlix")
    return unless File.exist?(installer)

    <<~EOS
      Another hlix is installed at #{installer} by the one-line installer.
      Keep one: remove that copy with `#{installer} uninstall`, or this one with `brew uninstall hlix`.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/hlix --version").strip
  end
end
