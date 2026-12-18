cask "blink" do
  version "0.3.2"
  sha256 "1a08b0a9a8f220c86b32b07d9fa971957de651ee1b6f8a57451d0332e79a2997"

  url "https://github.com/blink-macos/blink/releases/download/v#{version}/Blink-#{version}.dmg"
  name "Blink"
  desc "Instant switching between Spaces and apps"
  homepage "https://github.com/blink-macos/blink"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Blink.app"

  uninstall quit: "io.github.blink-macos.blink"

  zap trash: "~/Library/Preferences/io.github.blink-macos.blink.plist"
end
