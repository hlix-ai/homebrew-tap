# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.16.1"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.16.1"
    sha256                               arm64_sequoia: "7847edfae96ad7835bb795c18c427ebfe95b7227718a1ffe47a6c0371882f291"
    sha256 cellar: :any_skip_relocation, sequoia:       "76287ddfde19ab43810624482465de1058f9c344df24d81f06e22e2fae1a68f2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "17f1482069024e148fdd95e493f95a3087a2043e0ce5bfb63d51dc63a2085b07"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.16.1/hlix-2.16.1-darwin-arm64.tar.gz"
      sha256 "1a76732b3ef800e45cbbe52c51fd057f51aa463a4588d370684b8f4a1321c5ed"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.16.1/hlix-2.16.1-darwin-x64.tar.gz"
      sha256 "78c2a1fd02422df9b74d371b88e37fd5058c2c19075df2eaba15e62c10715aff"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.16.1/hlix-2.16.1-linux-x64.tar.gz"
      sha256 "b2dbfabec76437b65336307289e3b8e5066e8e989af589b82e55f0b83027c0ad"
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
