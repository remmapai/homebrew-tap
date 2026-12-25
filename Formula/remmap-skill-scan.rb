class RemmapSkillScan < Formula
  include Language::Python::Virtualenv

  desc "Offline security scanner for AI agent skills, instructions, and MCP configs"
  homepage "https://github.com/remmapai/remmap-skill-scan"
  url "https://github.com/remmapai/remmap-skill-scan/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "84ba02bfa7a435719595383cd87f5c15f7a5334b9ceb8081a3ba9313ccf9f18e"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-skill-scan 0.3.0", shell_output("#{bin}/remmap-skill-scan --version")
  end
end
