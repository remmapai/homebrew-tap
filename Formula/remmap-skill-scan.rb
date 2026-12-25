class RemmapSkillScan < Formula
  include Language::Python::Virtualenv

  desc "Offline zero-dependency static security scanner for AI agent skills, instruction files, and MCP configs"
  homepage "https://github.com/remmapai/remmap-skill-scan"
  url "https://github.com/remmapai/remmap-skill-scan/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5fe08a21ccc82ee336636db5d84974dcfe56945dc5b96e9ef90a65621cbc25b4"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-skill-scan 0.1.0", shell_output("#{bin}/remmap-skill-scan --version")
  end
end
