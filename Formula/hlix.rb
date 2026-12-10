# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.7.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.7.0"
    sha256                               arm64_sequoia: "1d6fb280d3a59548291715c20c02ee88485e39941be698dfc6f493d63b2def56"
    sha256 cellar: :any_skip_relocation, sequoia:       "be552036b140975773e9d73dec1f989a7a12d659399a418e726026249c0ec5eb"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a4d6195e711d5fd47cf33610eb5a3605fa007db33ddccead6f73fee2377ef5c8"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.7.0/hlix-2.7.0-darwin-arm64.tar.gz"
      sha256 "43929696d4e61040c0409a1e0d59f896caaeff7bda5f194cd19d97c12038bbbb"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.7.0/hlix-2.7.0-darwin-x64.tar.gz"
      sha256 "74d0e7c749131f661c6d52518d491beffd100a299579c666d7c3a619c08649ff"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.7.0/hlix-2.7.0-linux-x64.tar.gz"
      sha256 "1eb3a9b5c2f8496b57c1cac03aa54dd80d3a53128d627674f4610def4f09e2d1"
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
