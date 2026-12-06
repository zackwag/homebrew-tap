cask "photosync" do
  version "0.2.1"
  sha256 "01d884d0d2bc38ab437766fda6cf21a14c20922a279ee04a8267c9cb43c62711"

  url "https://github.com/zackwag/photosync/releases/download/v#{version}/PhotoSync.zip"
  name "PhotoSync"
  desc "Sync an iCloud Photo Album to a Skylight frame"
  homepage "https://github.com/zackwag/photosync"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "PhotoSync.app"
  binary "#{appdir}/PhotoSync.app/Contents/MacOS/photosync"

  # The agent is removed in zap rather than uninstall, because brew
  # runs the old version's uninstall stanza on every upgrade, which
  # would stop the daemon until the next `photosync install`.
  # Left alone, the daemon restarts itself onto the new build.
  zap launchctl: "dev.zackwag.photosync",
      delete:    "~/Library/LaunchAgents/dev.zackwag.photosync.plist",
      trash:     [
        "~/Library/Application Support/PhotoSync",
        "~/Library/Logs/PhotoSync",
      ]

  caveats <<~EOS
    Log in, pick an album and a frame, then run the daemon in the background:
      photosync login
      photosync config
      photosync install

    Syncing to a Skylight Calendar? Turn off its new-photo notifications
    on the device, or every synced photo pops up a notification.

    Before uninstalling, stop the daemon with `photosync uninstall`,
    or uninstall with `brew uninstall --zap photosync`.
  EOS
end
