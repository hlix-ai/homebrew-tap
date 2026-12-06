# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.5.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.5.0"
    sha256                               arm64_sequoia: "23bd1182219e8ee4647f8c6807b9b85114e3b82a51f5ce3aed3e60f3545a4b0c"
    sha256 cellar: :any_skip_relocation, sequoia:       "b7cbc91758a54c58db6f9a637297f0d0dd1e4a0dada388746b6d9652b20267f6"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "2710b76eb627210309bb66b9af86fa88b2d5453d71609ed073f9c664013c84e4"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.5.0/hlix-2.5.0-darwin-arm64.tar.gz"
      sha256 "12b3e5e146a5fab3bde50ee74f32ddfe396a14c7c2b289b6f033bbdd959ebf54"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.5.0/hlix-2.5.0-darwin-x64.tar.gz"
      sha256 "0593e50f20944270bfd2a6995dfba6cb5081556b0a559e8eae79fb398a0282d4"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.5.0/hlix-2.5.0-linux-x64.tar.gz"
      sha256 "7248fbb8c5d1ea99e7f1bd79dadc452bb01d608117d8a3e6c18c657ba33f273a"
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
