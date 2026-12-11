cask "backupemailpro" do
  version "1.0.1"
  sha256 "1046044edbc19655a5a68b1dc70cd8f12e4817beb9170360e9a196ab31915118"

  url "https://github.com/ant-io/backup-email-pro-releases/releases/download/v#{version}/BackupEmailPro-#{version}-universal.dmg"
  name "BackupEmailPro"
  desc "Zero-knowledge, post-quantum encrypted email backup and search"
  homepage "https://backupemailpro.com/"

  depends_on macos: :sonoma

  app "BackupEmailPro.app"

  # Vaults (~/Library/BackupEmailPro, external drives, NAS, S3) and the local index are the
  # user's backups and are never removed.
  zap trash: [
    "~/Library/Caches/com.backupemailpro.app",
    "~/Library/Preferences/com.backupemailpro.app.plist",
    "~/Library/Saved Application State/com.backupemailpro.app.savedState",
  ]
end
