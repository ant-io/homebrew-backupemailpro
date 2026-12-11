class BackupemailproCli < Formula
  desc "Standalone CLI for BackupEmailPro encrypted email vaults"
  homepage "https://backupemailpro.com/"
  url "https://github.com/ant-io/backup-email-pro-releases/releases/download/v1.0.0/backupemailpro-cli-1.0.0-macos-universal.tar.gz"
  sha256 "b68dc63d42b104c4d737ed8fce9a0d48cb51d9a6e8efed8251190025536c3cb1"

  depends_on macos: :sonoma

  def install
    bin.install "backupemailpro-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/backupemailpro-cli --version")
  end
end
