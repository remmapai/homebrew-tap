class RemmapSkillScan < Formula
  include Language::Python::Virtualenv

  desc "Offline zero-dependency static security scanner for AI agent skills, instruction files, and MCP configs"
  homepage "https://github.com/remmapai/remmap-skill-scan"
  url "https://github.com/remmapai/remmap-skill-scan/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "3e2170467cf867518f331e202893fd16f1f91253ccfbf5ab154b68a4dfd8c2b8"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-skill-scan 0.2.0", shell_output("#{bin}/remmap-skill-scan --version")
  end
end
