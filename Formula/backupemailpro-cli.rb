class BackupemailproCli < Formula
  desc "Standalone CLI for BackupEmailPro encrypted email vaults"
  homepage "https://backupemailpro.com/"
  url "https://github.com/ant-io/backup-email-pro-releases/releases/download/v1.0.1/backupemailpro-cli-1.0.1-macos-universal.tar.gz"
  sha256 "42d3d472dd9eea632dac39054546b2d7d791eabfbcb15d6e3a969e8b9bbfc83c"

  depends_on macos: :sonoma

  def install
    bin.install "backupemailpro-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/backupemailpro-cli --version")
  end
end
