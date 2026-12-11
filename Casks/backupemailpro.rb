cask "backupemailpro" do
  version "1.0.0"
  sha256 "cda7a2007709e8039ee4296d4f87292551a2508c083738764a7d25a1c37273fb"

  url "https://github.com/ant-io/backup-email-pro-releases/releases/download/v#{version}/BackupEmailPro-#{version}-universal.dmg"
  name "BackupEmailPro"
  desc "Zero-knowledge, post-quantum encrypted email backup and search"
  homepage "https://backupemailpro.com/"

  depends_on macos: ">= :sonoma"

  app "BackupEmailPro.app"

  # Vaults (~/Library/BackupEmailPro, external drives, NAS, S3) and the local index are the
  # user's backups and are never removed.
  zap trash: [
    "~/Library/Caches/com.backupemailpro.app",
    "~/Library/Preferences/com.backupemailpro.app.plist",
    "~/Library/Saved Application State/com.backupemailpro.app.savedState",
  ]
end
