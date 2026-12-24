class RemmapLlmsLint < Formula
  include Language::Python::Virtualenv

  desc "Zero-dependency llms.txt and llms-full.txt linter for CLI and CI"
  homepage "https://github.com/remmapai/remmap-llms-lint"
  url "https://github.com/remmapai/remmap-llms-lint/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7d1ab7162d1352927455c7d1f7691e13391814826c898f5796844fe81eff2d44"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-llms-lint 0.1.0", shell_output("#{bin}/remmap-llms-lint --version")
    assert_match "--full", shell_output("#{bin}/remmap-llms-lint --help")
  end
end
