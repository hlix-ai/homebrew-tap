# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.5.1"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.5.1"
    sha256                               arm64_sequoia: "4c56f884a287a0e29f5ce802c535875529118a391200211b762c8b49714b5709"
    sha256 cellar: :any_skip_relocation, sequoia:       "a228deb2f37a3158d39455f4e58a5ab9806877c78d1ac5464c185528f86996a7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0192b434b994291ee7c167f86f533c6c9cd5e59f1add1416cd0b066b2d19f397"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.5.1/hlix-2.5.1-darwin-arm64.tar.gz"
      sha256 "a255ecc90248b5a043a3f80a46027bf5ffa5e8e2533122dcb19fbd2d55f16f41"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.5.1/hlix-2.5.1-darwin-x64.tar.gz"
      sha256 "92e084e4aeb47e0c6e79837024118d5578d76ad3822bad1cb4bb31d9a058bab9"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.5.1/hlix-2.5.1-linux-x64.tar.gz"
      sha256 "3bec08b40274b9eb4a2d5e5ede7095bb5df49da1a29cd503b2b253f5f9ed2de0"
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
