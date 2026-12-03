# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.3.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.3.0"
    sha256                               arm64_sequoia: "88263c610c5c02201e49b77deb7b8a3f5a313521891c592d980e4a6fb8c773e6"
    sha256 cellar: :any_skip_relocation, sequoia:       "5752f159448ea3150eaa42e3134b4c7c01c41d070ced0312b2d70d655bd838e2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "78f5058efe069edc2bdcfca95a57e7e51833484935b1a5d0a159974786da3fe0"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.3.0/hlix-2.3.0-darwin-arm64.tar.gz"
      sha256 "08bc2fb10e1ebbdc64cfc38b5ad1638e82065ecd1e63c6af66e089bba0f3080d"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.3.0/hlix-2.3.0-darwin-x64.tar.gz"
      sha256 "01e5b87fb55131818a72f370d63344cc00fe8f9b0cef0ae5c1c83c74d1338aec"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.3.0/hlix-2.3.0-linux-x64.tar.gz"
      sha256 "94b382166f24ee8736adb9281e0b7394c3c7123ecb4e410f6c705ef8b2467080"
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
