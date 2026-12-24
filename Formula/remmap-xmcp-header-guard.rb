class RemmapXmcpHeaderGuard < Formula
  include Language::Python::Virtualenv

  desc "Zero-dependency MCP HTTP & gateway header security auditor for CLI and CI"
  homepage "https://github.com/remmapai/remmap-xmcp-header-guard"
  url "https://github.com/remmapai/remmap-xmcp-header-guard/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "9b7d8be4da8876feff74765e11f4ab8e003b959b7d524e1642982ae226fccd75"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-xmcp-header-guard 0.1.0", shell_output("#{bin}/remmap-xmcp-header-guard --version")
    assert_match "--allowed-tools", shell_output("#{bin}/remmap-xmcp-header-guard --help")
  end
end
