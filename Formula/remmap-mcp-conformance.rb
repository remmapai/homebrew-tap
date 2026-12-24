class RemmapMcpConformance < Formula
  include Language::Python::Virtualenv

  desc "Zero-dependency MCP server conformance, schema and security-header test suite"
  homepage "https://github.com/remmapai/remmap-mcp-conformance"
  url "https://github.com/remmapai/remmap-mcp-conformance/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "14b8edd748b8f912b653d081992dbdb4cbcffd412ecd0fa57bd6d406a92f1d89"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-mcp-conformance 0.1.0", shell_output("#{bin}/remmap-mcp-conformance --version")
    assert_match "--stdio", shell_output("#{bin}/remmap-mcp-conformance --help")
  end
end
