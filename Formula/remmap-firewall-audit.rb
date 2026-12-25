class RemmapFirewallAudit < Formula
  include Language::Python::Virtualenv

  desc "Offline auditor for host firewall rulesets and cloud security groups"
  homepage "https://github.com/remmapai/remmap-firewall-audit"
  url "https://github.com/remmapai/remmap-firewall-audit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "68807c6bdf321430ae9fc8eb553038a80eea5447b056a3345d8382debb8d0345"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-firewall-audit 0.1.0", shell_output("#{bin}/remmap-firewall-audit --version")
    assert_match "FW001", shell_output("#{bin}/remmap-firewall-audit list-rules")
  end
end
