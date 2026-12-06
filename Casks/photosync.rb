cask "photosync" do
  version "0.2.0"
  sha256 "083e4227c41945fb11e1ae75646c92968c3cf3fe135bc1a5bc075397e1af060d"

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

    Before uninstalling, stop the daemon with `photosync uninstall`,
    or uninstall with `brew uninstall --zap photosync`.
  EOS
end
