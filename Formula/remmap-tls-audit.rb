class RemmapTlsAudit < Formula
  include Language::Python::Virtualenv

  desc "Zero-dependency TLS, X.509 certificate chain, PKI, mTLS, and server TLS config auditor"
  homepage "https://github.com/remmapai/remmap-tls-audit"
  url "https://github.com/remmapai/remmap-tls-audit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4807a42defc0ddcaabea1a91a8000e127b2421f633711fab7bb67b641b5e1449"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-tls-audit 0.1.0", shell_output("#{bin}/remmap-tls-audit --version")
    assert_match "TLS001", shell_output("#{bin}/remmap-tls-audit list-rules")
  end
end
