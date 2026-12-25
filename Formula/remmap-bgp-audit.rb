class RemmapBgpAudit < Formula
  include Language::Python::Virtualenv

  desc "Offline BGP and RPKI/ROA security auditor for FRR, BIRD, Cisco, and Junos"
  homepage "https://github.com/remmapai/remmap-bgp-audit"
  url "https://github.com/remmapai/remmap-bgp-audit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "9a7376cdec55efe9259fe6e5308eb5230fb7853e8b6c144558ac1c75b3e8024c"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-bgp-audit 0.1.0", shell_output("#{bin}/remmap-bgp-audit --version")
    assert_match "BGP001", shell_output("#{bin}/remmap-bgp-audit list-rules")
  end
end
