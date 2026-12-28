class Remmap < Formula
  include Language::Python::Virtualenv

  desc "Unified offline AI, MCP, agentic, ML model, and Snowflake security CLI"
  homepage "https://github.com/remmapai/remmap"
  url "https://github.com/remmapai/remmap/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "65fb58484161e995b7f2b6612f16a99de1a61a7e11b5af41f8a17652ff69ec88"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap 0.7.1", shell_output("#{bin}/remmap --version")
    assert_match "INF002", shell_output("#{bin}/remmap rules")
  end
end
