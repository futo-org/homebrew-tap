cask "futo-backups" do
  version "1.27.0"
  sha256 "0165ed3eaa029e46ec52d9007934b8eef8509434b20b953c4b40c0cda89712d6"

  url "https://github.com/futo-org/backups/releases/download/macos-v#{version}/FUTO-Backups-#{version}.zip"
  name "FUTO Backups"
  desc "Encrypted, scheduled backups to FUTO Cloud"
  homepage "https://backups.futo.cloud/"

  livecheck do
    url "https://github.com/futo-org/backups/releases/download/macos-appcast/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :tahoe

  app "FUTO Backups.app"

  uninstall quit: "org.futo.backups.mac"

  zap trash: [
    "~/Library/Application Support/FUTO Backups",
    "~/Library/Caches/FUTO Backups",
    "~/Library/Caches/org.futo.backups.mac",
    "~/Library/HTTPStorages/org.futo.backups.mac",
    "~/Library/HTTPStorages/org.futo.backups.mac.binarycookies",
    "~/Library/Preferences/org.futo.backups.mac.plist",
    "~/Library/Saved Application State/org.futo.backups.mac.savedState",
  ]

  caveats <<~EOS
    #{token} is alpha software.

    Uninstalling, even with --zap, leaves its sign-in and recovery key in the login
    keychain under "org.futo.backups.mac". To remove them, use Settings > Unlink This Mac
    in the app before uninstalling, or delete them in Keychain Access.
  EOS
end
