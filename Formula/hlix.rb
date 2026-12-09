# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.6.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.6.0"
    sha256                               arm64_sequoia: "245574dbce334131e4cbcd1dedde107668df7ec887659675133ae6ff33d76276"
    sha256 cellar: :any_skip_relocation, sequoia:       "7fb9620a0f4f788650424242722adb2850f6229ccd6039ad6aa2d16c5ed42136"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "c79b07f8227798172e53f2d5663888e82b319f264ee510b176ae49de64132564"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.6.0/hlix-2.6.0-darwin-arm64.tar.gz"
      sha256 "9a936e425b77f210742ca3b8796d941cbb8c7ec80a3a4bf575e405fff04efc2d"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.6.0/hlix-2.6.0-darwin-x64.tar.gz"
      sha256 "5bdd2c1ad8fb015ea3dcb2b68d469e5f85acdef16324576fdef14c5bdc9e0647"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.6.0/hlix-2.6.0-linux-x64.tar.gz"
      sha256 "7d8173b4e339e9f693c0eab98417df55171ccfe49b511c412374ec788aeaee07"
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
