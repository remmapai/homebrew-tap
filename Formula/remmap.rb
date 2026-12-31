class Remmap < Formula
  include Language::Python::Virtualenv

  desc "Unified offline AI, MCP, agentic, ML model, and Snowflake security CLI"
  homepage "https://github.com/remmapai/remmap"
  url "https://github.com/remmapai/remmap/archive/refs/tags/v0.26.0.tar.gz"
  sha256 "9711a22139c3eaeb1e7315d951488b8244f4a6d099bf8c88bd6dd05eedbe89e1"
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
