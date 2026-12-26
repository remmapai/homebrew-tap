class RemmapNetconfigAudit < Formula
  include Language::Python::Virtualenv

  desc "Offline router, switch, OSPF, and BGP config auditor for Cisco, Junos, Arista, and FRR"
  homepage "https://github.com/remmapai/remmap-netconfig-audit"
  url "https://github.com/remmapai/remmap-netconfig-audit/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "43276ec6d283b9278d195077edd59672b831190064416c71846096ead1b0bfd5"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-netconfig-audit 0.1.1", shell_output("#{bin}/remmap-netconfig-audit --version")
    assert_match "NET001", shell_output("#{bin}/remmap-netconfig-audit list-rules")
  end
end
