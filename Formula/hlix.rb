# typed: strict
# frozen_string_literal: true

# Hlix ships a standalone executable with its runtime embedded.
class Hlix < Formula
  desc "Command-line interface for the hlix control plane"
  homepage "https://hlix.ai"
  version "2.9.0"
  license :cannot_represent

  bottle do
    root_url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.9.0"
    sha256                               arm64_sequoia: "a32061eb4355e08a609f1d0a19f5b71c78d1fd73d5db6e33c9dd1e0320715db5"
    sha256 cellar: :any_skip_relocation, sequoia:       "5289c130e9231db33d12e3c256ba71c5f20a13116deeb6e8ff35f16e4ab71d6f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "3b2fdac0dd032a9caf69fddfd7c3e27828dc99ea3e4b119f57132a61638f153a"
  end

  on_macos do
    on_arm do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.9.0/hlix-2.9.0-darwin-arm64.tar.gz"
      sha256 "ab5aecc2fe5c3d48006e1b4406e4ce1d7e15dbcaf7feb95b3cec3350c17ede40"
    end
    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.9.0/hlix-2.9.0-darwin-x64.tar.gz"
      sha256 "e74df31c167d497ecf5d28906848dfbbc88bc6c65c999b32643dd8d4aded019a"
    end
  end
  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/hlix-ai/homebrew-tap/releases/download/cli-v2.9.0/hlix-2.9.0-linux-x64.tar.gz"
      sha256 "5decec9a7324e0740088604e43704fdb19cca8e4ac77b866ff519a7867e483c7"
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
