class RemmapCheck < Formula
  include Language::Python::Virtualenv

  desc "CLI and SDK to audit, fix and verify AI-agent readiness for websites and APIs"
  homepage "https://remmap.com"
  url "https://files.pythonhosted.org/packages/dc/11/28a1b9a341f3f5ba1354b7e2865440bcf95a6e0422847322ebab18667875/remmap_check-0.3.0.tar.gz"
  sha256 "8bbbd4ba9bc6005c5187baa8266553feea9f1738fa23cbf0b4d68b3237683880"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-check 0.3.0", shell_output("#{bin}/remmap-check --version")
    assert_match "audit", shell_output("#{bin}/remmap-check --help")
  end
end
