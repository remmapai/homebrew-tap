class RemmapA2aAudit < Formula
  include Language::Python::Virtualenv

  desc "Zero-dependency security auditor for A2A Agent Cards and agent manifests"
  homepage "https://github.com/remmapai/remmap-a2a-audit"
  url "https://github.com/remmapai/remmap-a2a-audit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "66d899b5b827c9e1e912eba9ec99b9d3d73462058ae09136d63b21b7de681f10"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-a2a-audit 0.1.0", shell_output("#{bin}/remmap-a2a-audit --version")
    assert_match "A2A001", shell_output("#{bin}/remmap-a2a-audit list-rules")
  end
end
