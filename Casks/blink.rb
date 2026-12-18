cask "blink" do
  version "0.3.1"
  sha256 "47fe6c58ecc8b48c1c8985144960a5920a5fa13becc218b10ee10047b2263878"

  url "https://github.com/blink-macos/blink/releases/download/v#{version}/Blink-#{version}.dmg"
  name "Blink"
  desc "Instant Space switching"
  homepage "https://github.com/blink-macos/blink"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Blink.app"

  uninstall quit: "io.github.blink-macos.blink"

  zap trash: "~/Library/Preferences/io.github.blink-macos.blink.plist"
end
