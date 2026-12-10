# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.8.1"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.8.1"
    sha256                               arm64_sequoia: "6a9f98c6abef533de885c836750616be5895a833827fbd3f76a11b94cce09cee"
    sha256 cellar: :any_skip_relocation, sequoia:       "87c5d40834e665be4045d73725bf5e299af200cec9d0f70a8146019411880dd5"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ed4c3d376c2665ded6bf33f21b808710c14ef3a349f4a5de1a41ccf15a98f2f3"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.8.1/hlix-2.8.1-darwin-arm64.tar.gz"
      sha256 "d4911d612b7cf25c3296d58ed450f767051e93f25f9dbbf54b5144a2bf0b3101"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.8.1/hlix-2.8.1-darwin-x64.tar.gz"
      sha256 "9981fc4d52dbb09dd896643d5194ae3cd27e0ca6738f66baae61582c5fc6ca11"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.8.1/hlix-2.8.1-linux-x64.tar.gz"
      sha256 "1d02c106626b470d55dcb3e426cc578e711c928108d533545e3e6be837a21680"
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
