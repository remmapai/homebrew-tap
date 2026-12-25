class RemmapCiAudit < Formula
  include Language::Python::Virtualenv

  desc "Offline security auditor for GitHub Actions, GitLab CI, and CircleCI"
  homepage "https://github.com/remmapai/remmap-ci-audit"
  url "https://github.com/remmapai/remmap-ci-audit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "32cfedf285211850b3544d2f3c04405b7a9af4640ce19304ab1cf946d56ca010"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-ci-audit 0.1.0", shell_output("#{bin}/remmap-ci-audit --version")
    assert_match "CI001", shell_output("#{bin}/remmap-ci-audit list-rules")
  end
end
