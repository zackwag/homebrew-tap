cask "spaceshift" do
  version "0.1.3"
  sha256 "d6ba0c1855bbc432fdd7ada9ce233fd1b52d087cec658b72a9d6aee3aa4f80eb"

  url "https://github.com/zackwag/SpaceShift/releases/download/v0.1.3/SpaceShift.zip"
  name "SpaceShift"
  desc "Menu bar app that assigns apps to Spaces"
  homepage "https://github.com/zackwag/SpaceShift"

  depends_on :macos

  app "SpaceShift.app"

  zap trash: "~/Library/Preferences/com.zackwag.SpaceShift.plist"
end
