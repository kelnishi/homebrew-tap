class AMail < Formula
  include Language::Python::Virtualenv

  desc "Local message bus for handing work between AI coding sessions"
  homepage "https://github.com/kelnishi/a-mail"
  # The PyPI package is a-mail-agents. update-a-mail.yml sets url and sha256 from PyPI's JSON.
  url "https://files.pythonhosted.org/packages/9f/fd/c81788fba6e26b17d5a9ae71359744426a0daaf52d30f79d28ddd5313a2e/a_mail_agents-0.13.2.tar.gz"
  sha256 "ea4ae3f3519c82b85877f2fd6e8f14d57dce936bcd8451ae11b942250e3ef69b"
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
