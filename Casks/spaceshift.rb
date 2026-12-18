cask "spaceshift" do
  version "0.1.0"
  sha256 "ab7f62b1ed122917cb5c593caa96030425554f2c84a0e21e01cff27e2f6799ce"

  url "https://github.com/zackwag/SpaceShift/releases/download/v0.1.0/SpaceShift.zip"
  name "SpaceShift"
  desc "Menu bar app that assigns macOS apps to Spaces"
  homepage "https://github.com/zackwag/SpaceShift"

  depends_on macos: ">= :sequoia"

  app "SpaceShift.app"

  zap trash: "~/Library/Preferences/com.zackwag.SpaceShift.plist"
end
