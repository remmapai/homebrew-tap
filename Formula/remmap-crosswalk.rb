class RemmapCrosswalk < Formula
  include Language::Python::Virtualenv

  desc "Verified crosswalk and drift detector for AI and agent security frameworks"
  homepage "https://remmap.com/tools"
  url "https://github.com/remmapai/remmap-crosswalk/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "2c758120a55ffdf0570948fdc1c03dec5122e6638895e43712a2bc84cbf80e75"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-crosswalk 0.1.1", shell_output("#{bin}/remmap-crosswalk --version")
    assert_match "Stale MITRE ATLAS Identifiers Detected",
                 shell_output("#{bin}/remmap-crosswalk drift --format markdown")
  end
end
