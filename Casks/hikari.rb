cask "hikari" do
  version "2.0.0"
  sha256 "9c75cce750525824636854f882eff2e786a77e17e84798a34bc1ea788340454d"

  url "https://github.com/Hikari-wallpapers/hikari-macos/releases/download/v#{version}/Hikari-#{version}.dmg"
  name "Hikari"
  desc "Native macOS live wallpaper engine with Metal shaders, auto-pause, and Sparkle updates"
  homepage "https://github.com/Hikari-wallpapers/hikari-macos"

  depends_on macos: ">= :sonoma"

  app "Hikari.app"

  zap trash: [
    "~/Library/Application Support/Hikari",
    "~/Library/Preferences/local.osman.hikari.plist",
  ]
end
