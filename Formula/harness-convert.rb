# frozen_string_literal: true

# Formula for harness-convert.
class HarnessConvert < Formula
  include Language::Python::Virtualenv

  desc "Relocate a coding-agent session across harnesses and resume it natively"
  homepage "https://hc.agentlab.in"
  url "https://github.com/harshitsinghbhandari/harness-convert/releases/download/v0.4.0/harness_convert-0.4.0.tar.gz"
  sha256 "d83adfcc257265b0146c9dc8d235408b7824de6e774f240ad460f5e3852d6d35"
  license "MIT"

  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "relocate a coding-agent session", shell_output("#{bin}/hc --help")
  end
end
