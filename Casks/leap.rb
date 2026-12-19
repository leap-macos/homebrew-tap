cask "leap" do
  version "0.6.0"
  sha256 "236b3e011faa0bf8b7c275b11845cd541af6c48ab62eb37619284ea46244900f"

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
