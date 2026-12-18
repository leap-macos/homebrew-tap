cask "blink" do
  version "0.3.0"
  sha256 "d6b5723c0edce1718fe167d58da44dbe8bf1446bf10ad101c27c7a8c09ddcfe2"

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
