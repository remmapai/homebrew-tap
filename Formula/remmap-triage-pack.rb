class RemmapTriagePack < Formula
  include Language::Python::Virtualenv

  desc "Read-only cyber triage checklists and offline snapshot & IOC verifier"
  homepage "https://github.com/remmapai/remmap-triage-pack"
  url "https://github.com/remmapai/remmap-triage-pack/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "23255b655326b35fd1282967dc7b9721b701390302bc62f861329991584e798b"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "remmap-triage-pack 0.1.0", shell_output("#{bin}/remmap-triage-pack --version")
    assert_match "TRI001", shell_output("#{bin}/remmap-triage-pack list-rules")
  end
end
