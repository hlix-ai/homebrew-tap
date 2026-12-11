# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.9.2"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.9.2"
    sha256                               arm64_sequoia: "096c7ae3a0f6c5b880a467cea7c0152161015202e313259cedf436e74d5d1b8e"
    sha256 cellar: :any_skip_relocation, sequoia:       "65711935d79d3935a986041d41fb3723c194d81e0a3c32218bc471a2ea4ef164"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "bd75ac039de096bd420602cefd1429d9ab859a8c982fc8685bb5fd5e1e30486a"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.9.2/hlix-2.9.2-darwin-arm64.tar.gz"
      sha256 "5d977fb25e74e0b67afd485fc0941c804cec28cba4a4a89790f92676f2f30ced"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.9.2/hlix-2.9.2-darwin-x64.tar.gz"
      sha256 "fb751c8dd7e84de30a47b9c414498a922a2b1b6e968a33c80f8124a3ea907653"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.9.2/hlix-2.9.2-linux-x64.tar.gz"
      sha256 "bb50253d1f22bfada7eff85a578ecff95658c423826e8e089bd9d3d5a8c05491"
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
