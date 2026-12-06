class AMail < Formula
  include Language::Python::Virtualenv

  desc "Local message bus for handing work between AI coding sessions"
  homepage "https://github.com/kelnishi/a-mail"
  # The PyPI package is a-mail-agents. update-a-mail.yml sets url and sha256 from PyPI's JSON.
  url "https://files.pythonhosted.org/packages/b4/f8/fafc254c7e27323a75f8a624391b755042ef8a504217d03df220ea944b0f/a_mail_agents-0.15.4.tar.gz"
  sha256 "c5d7ecf97529d92bc6214432e75738094a7340c1d789f9c3cb06c6788aa330e4"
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
