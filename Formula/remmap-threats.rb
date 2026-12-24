class RemmapThreats < Formula
  include Language::Python::Virtualenv

  desc "CLI and SDK for the RemMap AI and MCP security threat feed"
  homepage "https://remmap.com/threats"
  url "https://files.pythonhosted.org/packages/9c/da/d5b5707b56bb10b0e4aa3c0f154a61c2725f078504d7f512dc7bd9563dd3/remmap_threats-0.1.0.tar.gz"
  sha256 "d52dc0614994840fc7e9f3bcd89543d70c9ba15acba7ecb80e23e38e6335a5ba"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "usage: remmap-threats", shell_output("#{bin}/remmap-threats --help")
  end
end
