class Remmap < Formula
  include Language::Python::Virtualenv

  desc "Unified offline AI, MCP, agentic, ML model, and Snowflake security CLI"
  homepage "https://github.com/remmapai/remmap"
  url "https://github.com/remmapai/remmap/archive/refs/tags/v0.16.0.tar.gz"
  sha256 "3aa05b4d96bb85bd7d07fb0f20ee31a78ee589bccfcef6fa3d2d940634cafa78"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap 0.16.0", shell_output("#{bin}/remmap --version")
    assert_match "INF002", shell_output("#{bin}/remmap rules")
  end
end
