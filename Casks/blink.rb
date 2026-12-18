cask "blink" do
  version "0.2.0"
  sha256 "ad06660415ab124eed33397941686905cd366d9296c10011547c8beb159807fe"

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
