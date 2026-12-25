class RemmapSbomValidator < Formula
  include Language::Python::Virtualenv

  desc "Offline CycloneDX and SPDX SBOM quality, NTIA, and CISA 2025 validator"
  homepage "https://github.com/remmapai/remmap-sbom-validator"
  url "https://github.com/remmapai/remmap-sbom-validator/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "193fc1aa1cef5c75c2547f58bedec8da0d4a7cfa4a250ba99c9bf9de2667cfc1"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-sbom-validator 0.1.0", shell_output("#{bin}/remmap-sbom-validator --version")
    assert_match "SBOM001", shell_output("#{bin}/remmap-sbom-validator --rules")
  end
end
