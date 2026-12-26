class RemmapIamAudit < Formula
  include Language::Python::Virtualenv

  desc "Offline multi-cloud IAM least-privilege auditor for AWS, GCP, and Azure RBAC"
  homepage "https://github.com/remmapai/remmap-iam-audit"
  url "https://github.com/remmapai/remmap-iam-audit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "048a2218fb07d2dc4d9ba38ef5d97e27a26f1ae91a4c6fbca419649a65ff19d3"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-iam-audit 0.1.0", shell_output("#{bin}/remmap-iam-audit --version")
    assert_match "IAM001", shell_output("#{bin}/remmap-iam-audit --list-rules")
  end
end
