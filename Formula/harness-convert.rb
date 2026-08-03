# frozen_string_literal: true

# Formula for harness-convert.
class HarnessConvert < Formula
  include Language::Python::Virtualenv

  desc "Relocate a coding-agent session across harnesses and resume it natively"
  homepage "https://hc.agentlab.in"
  url "https://github.com/harshitsinghbhandari/harness-convert/releases/download/v0.5.0/harness_convert-0.5.0.tar.gz"
  sha256 "454c7a055de46d5775eff61e194f9d91f394eed6c7849839136306f8179e08f1"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "relocate a coding-agent session", shell_output("#{bin}/hc --help")
  end
end
