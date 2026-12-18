cask "leap" do
  version "0.4.0"
  sha256 "35bf6fd6021af41ec25f5ac04411d3ec4552bad660d43723f612fd8c40932ed0"

  url "https://github.com/leap-macos/leap/releases/download/v#{version}/Leap-#{version}.dmg"
  name "Leap"
  desc "Instant switching between Spaces and apps"
  homepage "https://github.com/leap-macos/leap"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Leap.app"

  uninstall quit: "io.github.leap-macos.leap"

  zap trash: "~/Library/Preferences/io.github.leap-macos.leap.plist"
end
