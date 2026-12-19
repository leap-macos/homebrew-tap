cask "leap" do
  version "0.6.1"
  sha256 "56cf889abf41a8fdb31480a765f8d322cb1d34f3dc1a06043eab72689cca2559"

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
