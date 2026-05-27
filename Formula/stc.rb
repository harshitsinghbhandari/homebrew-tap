class Stc < Formula
  desc "stc (Save Token Cost) - CLI proxy to minimize LLM token consumption (fork of rtk)"
  homepage "https://github.com/harshitsinghbhandari/stc"
  version "0.40.0"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/harshitsinghbhandari/stc/releases/download/v0.40.0/stc-aarch64-apple-darwin.tar.gz"
    sha256 "391eefa0eb6d2d2a963fb5d06930c1f97513149de1922a855766401766fc1e87"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/harshitsinghbhandari/stc/releases/download/v0.40.0/stc-x86_64-apple-darwin.tar.gz"
    sha256 "64c19c620f609b0175d62cd3a3bc72b75c360eb18a5fa2f654ff02db4896b598"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/harshitsinghbhandari/stc/releases/download/v0.40.0/stc-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "f4274d5bc2829d151374cc4c8f564c0b1f75fa9062a598543590559292ec32b6"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/harshitsinghbhandari/stc/releases/download/v0.40.0/stc-x86_64-unknown-linux-musl.tar.gz"
    sha256 "5babdc91d5708a42c8ee34af2023f2d34032a65910a8c4a1f8a9b6b86f095d6d"
  end

  def install
    bin.install "stc"
  end

  def caveats
    <<~EOS
      stc is installed! Get started:

        # Initialize for Claude Code
        stc init -g          # Global hook-first setup (recommended)
        stc init             # Add to ./CLAUDE.md (this project only)

        # See all commands
        stc --help

        # Measure your token savings
        stc gain

      Documentation: https://github.com/harshitsinghbhandari/stc
    EOS
  end

  test do
    assert_match "stc #{version}", shell_output("#{bin}/stc --version")
  end
end
