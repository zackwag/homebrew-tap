cask "spaceshift" do
  version "0.1.2"
  sha256 "3516d5ebf7f92f2312e10d133ec9691c8b1c6c3fc1dfc0c42915368f68d01fb7"

  url "https://github.com/zackwag/SpaceShift/releases/download/v0.1.2/SpaceShift.zip"
  name "SpaceShift"
  desc "Menu bar app that assigns apps to Spaces"
  homepage "https://github.com/zackwag/SpaceShift"

  depends_on :macos

  app "SpaceShift.app"

  zap trash: "~/Library/Preferences/com.zackwag.SpaceShift.plist"
end
