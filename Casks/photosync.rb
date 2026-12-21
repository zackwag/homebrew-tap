cask "photosync" do
  version "0.2.6"
  sha256 "e56d59152b7f5c7f48603d3a9018cd7721c6bb0fbe3253f715a54d544b9ca7c2"

  url "https://github.com/zackwag/photosync/releases/download/v#{version}/PhotoSync.zip"
  name "PhotoSync"
  desc "Sync iCloud Photo Albums to Skylight and Aura frames"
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
      photosync login         # Skylight
      photosync login aura    # Aura
      photosync config
      photosync install

    Syncing to a Skylight Calendar? Turn off its new-photo notifications
    on the device, or every synced photo pops up a notification.

    Syncing to an Aura frame? Aura may notify the frame's other members
    about each synced photo.

    Before uninstalling, stop the daemon with `photosync uninstall`,
    or uninstall with `brew uninstall --zap photosync`.
  EOS
end
