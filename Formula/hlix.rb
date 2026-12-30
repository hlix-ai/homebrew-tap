# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.16.2"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.16.2"
    sha256                               arm64_sequoia: "b46a6a5b7bf2b87766eb00150d8aeb3974bd322f8dc46bcb8c4d21671be8c5a7"
    sha256 cellar: :any_skip_relocation, sequoia:       "6984bbf2ac18e35de70d3801cb44ecc8eaebab1f5ce4e48a992a1c6c905e68ae"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "ceaf231f82cb40c0d2875b21354c04f68ff23d9c1d0b6fbb04a3f5319a287505"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.16.2/hlix-2.16.2-darwin-arm64.tar.gz"
      sha256 "f3332c574633ce2a728c677fb7364522f21a1ab096cc85b68245b3bcdb166321"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.16.2/hlix-2.16.2-darwin-x64.tar.gz"
      sha256 "f9784516d5a72ee20e401e0407fb2c3b6414e3e3a5c416224475ceb161d8dbaa"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.16.2/hlix-2.16.2-linux-x64.tar.gz"
      sha256 "7e6d265738ad82dee4353a6b5fc69579fe62045798096741d11a03fabf651b63"
    end
  end

  def install
    # The device link program `hlix device connect` runs as the device's service: hlix looks for it beside itself.
    bin.install "hlix", "hlix-device-link"
    doc.install "THIRD_PARTY_NOTICES", "THIRD_PARTY_NOTICES.device-link", "LICENSE"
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
    # It answers one request and ends, reading no home folder and no key.
    assert_match '"re":1', pipe_output(bin/"hlix-device-link", "{\"id\":1,\"op\":\"stop\"}\n")
  end
end
