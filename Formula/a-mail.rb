class AMail < Formula
  include Language::Python::Virtualenv

  desc "Local message bus for handing work between AI coding sessions"
  homepage "https://github.com/kelnishi/a-mail"
  # The PyPI package is a-mail-agents. update-a-mail.yml sets url and sha256 from PyPI's JSON.
  url "https://files.pythonhosted.org/packages/7c/69/1634f23c2af76c55e3b85e36a4928755f4b83c83d61f036814f4c4f90340/a_mail_agents-0.16.2.tar.gz"
  sha256 "3a6674a56d428dacbe7bfff303c4b5b7541eefe2edc639b999e330b0f79c0a5e"
  license "MIT"

  depends_on "python@3.15"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      Wire a-mail into your coding apps (skills, hooks, MCP entries):
        amail setup
      After each upgrade, rerun setup with the same choices:
        amail update
    EOS
  end

  test do
    assert_match "amail #{version}", shell_output("#{bin}/amail --version")
    system bin/"amail", "setup", "--home", testpath/".a-mail", "--dry-run"
  end
end
