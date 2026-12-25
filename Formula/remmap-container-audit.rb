class RemmapContainerAudit < Formula
  include Language::Python::Virtualenv

  desc "Offline security auditor for Dockerfiles, Compose, and OCI runtime configs"
  homepage "https://github.com/remmapai/remmap-container-audit"
  url "https://github.com/remmapai/remmap-container-audit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "1b378febce289f9f9110e9f7ce4c2aa216f610db2edde547d2a332100a1e22ec"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-container-audit 0.1.0", shell_output("#{bin}/remmap-container-audit --version")
    assert_match "CTR001", shell_output("#{bin}/remmap-container-audit --rules")
  end
end
