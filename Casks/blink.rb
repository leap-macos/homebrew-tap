cask "blink" do
  version "0.1.0"
  sha256 "dec0a507eeb748e1ce143815b9d8eea6fc95f82a1b3dd0f1552caf8447ed11a7"

  url "https://github.com/blink-macos/blink/releases/download/v#{version}/Blink-#{version}.dmg"
  name "Blink"
  desc "Instant Space switching"
  homepage "https://github.com/blink-macos/blink"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Blink.app"

  uninstall quit: "io.github.blink-macos.blink"

  zap trash: "~/Library/Preferences/io.github.blink-macos.blink.plist"
end
