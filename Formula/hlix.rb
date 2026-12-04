# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.4.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.4.0"
    sha256                               arm64_sequoia: "aa180bebe7e01789d8fa8c9665cbc3226c9cd8e22b642e8c67936406b1f89470"
    sha256 cellar: :any_skip_relocation, sequoia:       "b97007e00345afc7b2c599e42117de40ea881e746d0b3e4d5ccb6c87f89b24a7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "8668f8d7f82269c0d53beb705c9295b1706ab07614844cd8b333c581f99e2a30"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.4.0/hlix-2.4.0-darwin-arm64.tar.gz"
      sha256 "376a72070527efd36ffcddb1a64c9af2030476130116d9e4bf76e1b7ea9815b0"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.4.0/hlix-2.4.0-darwin-x64.tar.gz"
      sha256 "d03b7c915dfc2b636699951a43e308948cc11433629dab59dd0216ba229d9c9f"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.4.0/hlix-2.4.0-linux-x64.tar.gz"
      sha256 "c784cfeb2aa1590175502daad608450fd87f98dc31bf7811ccbc49b8d4fa95c1"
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
