# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.14.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.14.0"
    sha256                               arm64_sequoia: "f4a98dfd03a4ff71c9b8719b8681ff12595ea4e478e8838354bf699e21c84612"
    sha256 cellar: :any_skip_relocation, sequoia:       "4ac88463b97362c6fa17266959cfc7998e1e7acd9a845cb0188f5e6fa29b0f9d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e664a7855e5f50708aa1d7858342178c4d11c54f45b4ed10350b7454ad3a5e6f"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.14.0/hlix-2.14.0-darwin-arm64.tar.gz"
      sha256 "fea5e5cf725cad095968c981af7d61a925d8a3a26ea610cf4ae401f5a72c5c09"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.14.0/hlix-2.14.0-darwin-x64.tar.gz"
      sha256 "ce950358066e4f37a16f6e03486949e9cbfaf649c4226875e3040130161e1e2b"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.14.0/hlix-2.14.0-linux-x64.tar.gz"
      sha256 "04cd6c888714864995acfd7c9944bffe61c63b0c29685e9fa350dfe8070edfb8"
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
