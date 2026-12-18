cask "leap" do
  version "0.5.1"
  sha256 "61764633e0c9962074a6f59cb7b158e87e95feea51c9596039ecfe5290d18279"

  url "https://github.com/leap-macos/leap/releases/download/v#{version}/Leap-#{version}.dmg"
  name "Leap"
  desc "Instant switching between Spaces"
  homepage "https://github.com/leap-macos/leap"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Leap.app"

  uninstall quit: "io.github.leap-macos.leap"

  zap trash: "~/Library/Preferences/io.github.leap-macos.leap.plist"
end
