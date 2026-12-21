cask "spaceshift" do
  version "0.1.4"
  sha256 "98310cf1795b434d81cbae9a514e6135045250c8bd6eb744690c9255792004ea"

  url "https://github.com/zackwag/SpaceShift/releases/download/v0.1.4/SpaceShift.zip"
  name "SpaceShift"
  desc "Menu bar app that assigns apps to Spaces"
  homepage "https://github.com/zackwag/SpaceShift"

  depends_on :macos

  app "SpaceShift.app"

  zap trash: "~/Library/Preferences/com.zackwag.SpaceShift.plist"
end
