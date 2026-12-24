class RemmapCrosswalk < Formula
  include Language::Python::Virtualenv

  desc "Verified crosswalk and drift detector for AI and agent security frameworks"
  homepage "https://remmap.com/tools"
  url "https://github.com/remmapai/remmap-crosswalk/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "18cae0f164da8afbf959a458a7f62606b55e919c8ef040a3a82344bd89173e68"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-crosswalk 0.2.0", shell_output("#{bin}/remmap-crosswalk --version")
    assert_match "Stale MITRE ATLAS Identifiers Detected",
                 shell_output("#{bin}/remmap-crosswalk drift --format markdown")
  end
end
