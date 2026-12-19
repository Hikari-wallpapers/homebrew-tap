cask "hikari" do
  version "3.0.0"
  sha256 "fea4860a1c853373b2e3807c916c79b5a72e8132c643a2133978198e6803d951"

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
