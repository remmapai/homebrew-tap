class RemmapAgentOptimize < Formula
  include Language::Python::Virtualenv

  desc "Zero-dependency offline AI agent optimization and health auditor"
  homepage "https://github.com/remmapai/remmap-agent-optimize"
  url "https://github.com/remmapai/remmap-agent-optimize/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "770d7d613122a3e0ffe97c5810bb4ef4f209b991a589701b031ad3ce295df796"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-agent-optimize 0.1.0", shell_output("#{bin}/remmap-agent-optimize --version")
    assert_match "OPT-MCP-001", shell_output("#{bin}/remmap-agent-optimize list-rules")
  end
end
