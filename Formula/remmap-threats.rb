class RemmapThreats < Formula
  include Language::Python::Virtualenv

  desc "CLI and SDK for the RemMap AI and MCP security threat feed"
  homepage "https://remmap.com/threats"
  url "https://files.pythonhosted.org/packages/3b/a6/2ed0a745baba5056e7160b4f12b9ed9bb9c401473f15c767ff1135f7b59d/remmap_threats-0.1.1.tar.gz"
  sha256 "2d7a23bba579ca311af60d130ffb921bdb8d83ab5b30b300f7717fa69c84f93e"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "usage: remmap-threats", shell_output("#{bin}/remmap-threats --help")
  end
end
