# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.10.2"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.2"
    sha256                               arm64_sequoia: "50a261658b18c673bcc1daef696c0433f2df73ee7e13058b96852d763938a333"
    sha256 cellar: :any_skip_relocation, sequoia:       "d4b9b312f46b596a26da9ce4629eab3317cf28e6e302ced4f99e4a65af8f208a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3c45f07941be1034e5ccb77884665cabc4d760af1ca6843eeee26d1b8674cb82"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.2/hlix-2.10.2-darwin-arm64.tar.gz"
      sha256 "4d595d978b582fe3b6a2b64dfb6c08b37d5c066913d0d38f68bcedceb1011363"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.2/hlix-2.10.2-darwin-x64.tar.gz"
      sha256 "0fc378412d788f2a9a69454a272416b582bf49662025774590e58084b51defc3"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.2/hlix-2.10.2-linux-x64.tar.gz"
      sha256 "d3bc448b9ffd54971568810c71bae49c43eb0d17d14dc903d228ebc6f132a664"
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
