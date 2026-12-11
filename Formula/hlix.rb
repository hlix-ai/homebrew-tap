# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.10.3"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.3"
    sha256                               arm64_sequoia: "fb58e57b7a22ce6a11af75900b02e18ba6d7e0632c1a09b0d277c9ee472b5f01"
    sha256 cellar: :any_skip_relocation, sequoia:       "2de55924d045390c5a9fac15a1efd0b37cfa11c3499a6f61128afe964eb92367"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5124e1456e9a55b380d959514d1010c836c94190bba97647eef67d8a1c8616c2"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.3/hlix-2.10.3-darwin-arm64.tar.gz"
      sha256 "6797167bfc0e7d5d5daa5ad4f75a267064b0f171f82a549ca882a046ad1a8c71"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.3/hlix-2.10.3-darwin-x64.tar.gz"
      sha256 "1c0902e81c60831055a60bbe7e28213fed2cd722d6a4c690d7746765beb95d98"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.3/hlix-2.10.3-linux-x64.tar.gz"
      sha256 "9e9427e853be348cf8d44c1c96de6817ff09703f2d0008d8207e413aba15bdcc"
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
