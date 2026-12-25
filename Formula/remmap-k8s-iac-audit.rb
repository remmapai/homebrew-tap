class RemmapK8sIacAudit < Formula
  include Language::Python::Virtualenv

  desc "Offline security auditor for Kubernetes, Helm, Terraform, and Docker"
  homepage "https://github.com/remmapai/remmap-k8s-iac-audit"
  url "https://github.com/remmapai/remmap-k8s-iac-audit/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "3ca032c11d046f40d67ac7be2777a65a2efb8a5f4e55efbe5b8b9006e390d502"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-k8s-iac-audit 0.2.0", shell_output("#{bin}/remmap-k8s-iac-audit --version")
    assert_match "DCK001", shell_output("#{bin}/remmap-k8s-iac-audit list-rules")
  end
end
