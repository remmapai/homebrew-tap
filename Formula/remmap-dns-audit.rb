class RemmapDnsAudit < Formula
  include Language::Python::Virtualenv

  desc "Offline DNS and DNSSEC security auditor for BIND, Terraform, and JSON"
  homepage "https://github.com/remmapai/remmap-dns-audit"
  url "https://github.com/remmapai/remmap-dns-audit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "67f1263213f4312ca5035012a8beaea31562b5bbe48d95b7663c0b293abafc3e"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-dns-audit 0.1.0", shell_output("#{bin}/remmap-dns-audit --version")
    assert_match "DNS001", shell_output("#{bin}/remmap-dns-audit list-rules")
  end
end
