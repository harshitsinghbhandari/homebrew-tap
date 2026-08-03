# frozen_string_literal: true

# Formula for harness-convert.
class HarnessConvert < Formula
  include Language::Python::Virtualenv

  desc "Relocate a coding-agent session across harnesses and resume it natively"
  homepage "https://hc.agentlab.in"
  url "https://github.com/harshitsinghbhandari/harness-convert/releases/download/v0.3.0/harness_convert-0.3.0.tar.gz"
  sha256 "59db596749fa1171bd7c9a8849fbab5215ee31f9bf468b8c40692af01cfd776c"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "relocate a coding-agent session", shell_output("#{bin}/hc --help")
  end
end
