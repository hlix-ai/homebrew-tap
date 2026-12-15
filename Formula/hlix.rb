# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.12.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.12.0"
    sha256                               arm64_sequoia: "9bfb5ef6e78256ac6c816b2a5f02dd2d3c190f1d0559b92ac381ac94213bc755"
    sha256 cellar: :any_skip_relocation, sequoia:       "d0c37b0bc1b88c19767ca9d363a4921f46daf6f8035956f13ae3cda9401b0a82"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "cc807c5541771a4378e8201b7d535691de72a7d525d8143cedd7f56e304cba44"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.12.0/hlix-2.12.0-darwin-arm64.tar.gz"
      sha256 "128775552de83f97c6b9a157486617f62a6fd07a6b6b5d36fca8fa42ffce8f34"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.12.0/hlix-2.12.0-darwin-x64.tar.gz"
      sha256 "53e92b42421fdffab9bab687b52fd0ac027a6e583c831ed0a185e4ff4e0af015"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.12.0/hlix-2.12.0-linux-x64.tar.gz"
      sha256 "f7ebc4dfd6dd6d287c02db1876dc5323e266eb0d5cb6071728df4599cafac2f7"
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
