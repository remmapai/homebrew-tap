class RemmapCiAudit < Formula
  include Language::Python::Virtualenv

  desc "Offline security auditor for GitHub Actions, GitLab CI, and CircleCI"
  homepage "https://github.com/remmapai/remmap-ci-audit"
  url "https://github.com/remmapai/remmap-ci-audit/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "9e2fbe362a4a6671cd3566432712da0cceef1fd84da712f6e31826e9c53a1ca7"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-ci-audit 0.1.1", shell_output("#{bin}/remmap-ci-audit --version")
    assert_match "CI001", shell_output("#{bin}/remmap-ci-audit list-rules")
  end
end
