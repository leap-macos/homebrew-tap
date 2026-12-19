cask "leap" do
  version "0.7.0"
  sha256 "d64cdf6616d9271d4373308117d987df618b4ae1e9aa037170feb3b13a1b73c6"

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
