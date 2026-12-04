# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.3.1"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.3.1"
    sha256                               arm64_sequoia: "c60eda1e686ce21eb6a0a8212db37391c548aa67b0d169788685636442e4334c"
    sha256 cellar: :any_skip_relocation, sequoia:       "4627cc862d24479dbe60a23ba649cdc465ac92b3dbda85fb283c60dfe5854420"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "5e7a3db84c595380da3c7e21cf5dac77c6ea23591d967ee292f38218f17d57a6"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.3.1/hlix-2.3.1-darwin-arm64.tar.gz"
      sha256 "160e0c24166018ea973704b794e51a0e5400a378c28984d11116a08acae17206"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.3.1/hlix-2.3.1-darwin-x64.tar.gz"
      sha256 "6916f8b72a4330ac6a099a6dd59974726b950827cf1342d4f5e17af1518c9db9"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.3.1/hlix-2.3.1-linux-x64.tar.gz"
      sha256 "6b1c51dea15fa4c9f7e900d9ca9aba18c0536515d18adeae71f2f2d5591733aa"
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
