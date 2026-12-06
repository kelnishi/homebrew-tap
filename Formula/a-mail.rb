class AMail < Formula
  include Language::Python::Virtualenv

  desc "Local message bus for handing work between AI coding sessions"
  homepage "https://github.com/kelnishi/a-mail"
  # The PyPI package is a-mail-agents. update-a-mail.yml sets url and sha256 from PyPI's JSON.
  url "https://files.pythonhosted.org/packages/aa/40/5010ba44ba0d4f309eaaffc236fb8da3ff4741cbbe932094dbe439e5e9bb/a_mail_agents-0.14.1.tar.gz"
  sha256 "b646856c6daf0172edea5cd7d643444ecd157f0d23bdc5f62e7486e2ddb3b1d1"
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
