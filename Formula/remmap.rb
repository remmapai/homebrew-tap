class Remmap < Formula
  include Language::Python::Virtualenv

  desc "Unified offline AI, MCP, agentic, ML model, and Snowflake security CLI"
  homepage "https://github.com/remmapai/remmap"
  url "https://github.com/remmapai/remmap/archive/refs/tags/v0.11.0.tar.gz"
  sha256 "5c822a849c91c371df4ded72333fe6e40c175b848b1c7327016e5b1877cc41b0"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap 0.11.0", shell_output("#{bin}/remmap --version")
    assert_match "INF002", shell_output("#{bin}/remmap rules")
  end
end
