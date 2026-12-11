# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.10.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.0"
    sha256                               arm64_sequoia: "59befa8554bf90d00ac963d275d50466c5ba2bee7cb07cccce49f900cb7f9c28"
    sha256 cellar: :any_skip_relocation, sequoia:       "7c116ba81f389d881746eb69113f218dce8959df66b79ba5ef464eba81f094d2"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "d974c453b7ed07c1defe5b0b5aa253c7006c492f05fbd57dcf7ffba382e7ab57"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.0/hlix-2.10.0-darwin-arm64.tar.gz"
      sha256 "bc89e2cbdedba5fabf4058ceee641688b7aded17b5123aa06912fb42937e7efc"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.0/hlix-2.10.0-darwin-x64.tar.gz"
      sha256 "8d77acec1e0fd5adff2c84e96088105de62a141a9771868fc342fcae7577bdbb"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.10.0/hlix-2.10.0-linux-x64.tar.gz"
      sha256 "4fe4f67ba3d26a7aa063ab8c7a6b49567dc2ba55130e179a32f0ddf63a47dffc"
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
