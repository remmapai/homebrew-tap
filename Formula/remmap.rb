class Remmap < Formula
  include Language::Python::Virtualenv

  desc "Unified offline AI, MCP, agentic, ML model, and Snowflake security CLI"
  homepage "https://github.com/remmapai/remmap"
  url "https://github.com/remmapai/remmap/archive/refs/tags/v0.24.0.tar.gz"
  sha256 "d55fc8d4975168d1bb0ff622d0a6d6b720c479a8ca5e615c2e63ba0d7eb49d0c"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap #{version}", shell_output("#{bin}/remmap --version")
    assert_match "INF002", shell_output("#{bin}/remmap rules")
  end
end
