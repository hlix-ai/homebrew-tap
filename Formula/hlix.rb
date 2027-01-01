# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.17.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.17.0"
    sha256                               arm64_sequoia: "9eab40d5ead3e6727ec1b427f8ff736a286366b4cac8477b82f7f7a568e2d139"
    sha256 cellar: :any_skip_relocation, sequoia:       "4fbb020efa71b888b46483605788b6add48de96a0e91cb96739cde8ecb82d239"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "9c468db736cd851dcf31cfb9d47a64286a1b8acda18d9202e7f5d1a581ba8627"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.17.0/hlix-2.17.0-darwin-arm64.tar.gz"
      sha256 "f539817d638dbe80c966fef6463e277a5aabf0d488e52ee7b4c6d5a91f0eaac1"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.17.0/hlix-2.17.0-darwin-x64.tar.gz"
      sha256 "4c218de035e7dbb8a997dbdd0cdb134d31d22d06f86619e37c0133cfc8b44779"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.17.0/hlix-2.17.0-linux-x64.tar.gz"
      sha256 "070882d2180c3ce6f4b929a7fe93ad47d52175785b00753fbe9d3d9abd6d5d90"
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
