# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.11.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.11.0"
    sha256                               arm64_sequoia: "95ae81541a496b44d718f0691862d50599eb299f24a2c34ce3cbcfab5bb2d8aa"
    sha256 cellar: :any_skip_relocation, sequoia:       "a5ef0d1a020b6eb2d746d218a21de20e066a9809fcac5c8a5483d111743af45f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "daff462d512042f02c1e669d9cf886e29aaed0fcbd499f300f0d2ff8b8e820a6"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.11.0/hlix-2.11.0-darwin-arm64.tar.gz"
      sha256 "9e49328d547934db2082c7787d4551a0184d4666e8dfe6382bf3d874eda5fc9e"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.11.0/hlix-2.11.0-darwin-x64.tar.gz"
      sha256 "2c71f69d34f0ad6578836cfb5177570d07849f1063958228290ab16d3fc634b8"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.11.0/hlix-2.11.0-linux-x64.tar.gz"
      sha256 "326851b363dc6f155821df83ae3903218fe1e6346aa3af0c440afb77ed63247f"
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
